window.onload = function() {
    var themeCookieKey = 'app-theme';
    var themeStorageKey = 'kc-theme-mode';
    var themeRoot = document.documentElement;
    var themeBody = document.body;
    var themeToggleButton = document.getElementById('theme-toggle-button');
    var themeToggleLabel = themeToggleButton ? themeToggleButton.querySelector('.theme-toggle-label') : null;
    var themeToggleIcon = themeToggleButton ? themeToggleButton.querySelector('.theme-toggle-icon') : null;

    function getCookie(name) {
        var cookieParts = document.cookie ? document.cookie.split(';') : [];
        for (var i = 0; i < cookieParts.length; i++) {
            var cookie = cookieParts[i].trim();
            if (cookie.indexOf(name + '=') === 0) {
                return decodeURIComponent(cookie.substring(name.length + 1));
            }
        }
        return null;
    }

    function persistThemeCookie(theme) {
        var maxAge = 60 * 60 * 24 * 365;
        document.cookie = themeCookieKey + '=' + encodeURIComponent(theme) + '; Path=/; Max-Age=' + maxAge + '; SameSite=Lax';
    }

    function getStoredTheme() {
        try {
            var cookieTheme = getCookie(themeCookieKey);
            if (cookieTheme === 'dark' || cookieTheme === 'light') {
                return cookieTheme;
            }
            var storedTheme = window.localStorage.getItem(themeStorageKey);
            if (storedTheme === 'dark' || storedTheme === 'light') {
                return storedTheme;
            }
        } catch (error) {
            return 'light';
        }
        return 'light';
    }

    function persistTheme(theme) {
        persistThemeCookie(theme);
        try {
            window.localStorage.setItem(themeStorageKey, theme);
        } catch (error) {
            return;
        }
    }

    function applyTheme(theme) {
        themeRoot.setAttribute('data-theme', theme);
        if (themeBody) {
            themeBody.setAttribute('data-theme', theme);
        }

        if (!themeToggleButton) {
            return;
        }

        var isDark = theme === 'dark';
        themeToggleButton.setAttribute('aria-pressed', isDark ? 'true' : 'false');
        themeToggleButton.setAttribute('aria-label', isDark ? 'Cambiar a modo claro' : 'Cambiar a modo oscuro');

        if (themeToggleLabel) {
            themeToggleLabel.textContent = isDark ? 'Modo claro' : 'Modo oscuro';
        }

        if (themeToggleIcon) {
            themeToggleIcon.textContent = isDark ? 'light_mode' : 'dark_mode';
        }
    }

    applyTheme(getStoredTheme());

    if (themeToggleButton) {
        themeToggleButton.addEventListener('click', function() {
            var nextTheme = themeRoot.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
            applyTheme(nextTheme);
            persistTheme(nextTheme);
        });
    }

    // add ripple effect to all material buttons on the page
    document.querySelectorAll('.mdc-button').forEach(function(e) {
        mdc.ripple.MDCRipple.attachTo(e);
    });

    // initialize all text fields
    document.querySelectorAll('.mdc-text-field').forEach(function(e) {
        new mdc.textField.MDCTextField(e);
    });

    // initialize all icons
    document.querySelectorAll('.mdc-text-field__icon').forEach(function(e) {
        new mdc.textField.MDCTextFieldIcon(e);
    });

    // initialize the language select box
    var languageSelect = document.querySelector('.language-picker .mdc-select');
    if (languageSelect) {
        var select = new mdc.select.MDCSelect(languageSelect);
        select.listen('change', function() {
            var dropdown = document.querySelector('#language-picker-dropdown');
            if (dropdown) {
                window.location.href = dropdown.value;
            }
        });
    }
};
