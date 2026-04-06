
<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" class="${properties.kcHtmlClass!}">

<head>
    <meta charset="utf-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta name="robots" content="noindex, nofollow">
    <meta name="viewport" content="width=device-width,initial-scale=1">

    <#if properties.meta?has_content>
        <#list properties.meta?split(' ') as meta>
            <meta name="${meta?split('==')[0]}" content="${meta?split('==')[1]}"/>
        </#list>
    </#if>
    <title><#nested "title"></title>
    <link rel="shortcut icon" href="${url.resourcesPath}/img/favicon.ico" />
    <#if properties.styles?has_content>
        <#list properties.styles?split(' ') as style>
            <link href="${url.resourcesPath}/${style}" rel="stylesheet" />
        </#list>
    </#if>
    <#if properties.scripts?has_content>
        <#list properties.scripts?split(' ') as script>
            <script src="${url.resourcesPath}/${script}" type="text/javascript"></script>
        </#list>
    </#if>
    <#if scripts??>
        <#list scripts as script>
            <script src="${script}" type="text/javascript"></script>
        </#list>
    </#if>
    <script type="text/javascript">
        (function() {
            var themeCookieKey = "app-theme";
            var themeStorageKey = "kc-theme-mode";
            var theme = "light";
            function getCookie(name) {
                var cookieParts = document.cookie ? document.cookie.split(";") : [];
                for (var i = 0; i < cookieParts.length; i++) {
                    var cookie = cookieParts[i].trim();
                    if (cookie.indexOf(name + "=") === 0) {
                        return decodeURIComponent(cookie.substring(name.length + 1));
                    }
                }
                return null;
            }
            try {
                var cookieTheme = getCookie(themeCookieKey);
                if (cookieTheme === "dark" || cookieTheme === "light") {
                    theme = cookieTheme;
                } else {
                    var storedTheme = window.localStorage.getItem(themeStorageKey);
                    if (storedTheme === "dark" || storedTheme === "light") {
                        theme = storedTheme;
                    }
                }
            } catch (error) {
                theme = "light";
            }
            document.documentElement.setAttribute("data-theme", theme);
        })();
    </script>
</head>

<body class="${properties.kcBodyClass!} template" data-theme="light">
    <div id="kc-logo"><a href="${properties.kcLogoLink!'#'}"><div id="kc-logo-wrapper"></div></a></div>

    <div id="kc-container" class="${properties.kcContainerClass!}">
        <div id="kc-container-wrapper" class="${properties.kcContainerWrapperClass!}">
            <div class="login-shell">
                <div id="kc-header" class="${properties.kcHeaderClass!}">
                    <div id="kc-header-wrapper" class="${properties.kcHeaderWrapperClass!}">
                        <img class="theme-logo theme-logo-light" src="${url.resourcesPath}/img/logo_dorado.png" alt="Login Header"/>
                        <img class="theme-logo theme-logo-dark" src="${url.resourcesPath}/img/logo.png" alt="Login Header"/>
                    </div>
                </div>

                <div id="kc-content" class="mdc-card ${properties.kcContentClass!}">
                    <div id="kc-content-wrapper" class="${properties.kcContentWrapperClass!}">
                        <div class="theme-toggle-row">
                            <button
                                id="theme-toggle-button"
                                class="mdc-button theme-toggle-button"
                                type="button"
                                aria-pressed="false"
                                aria-label="Cambiar a modo oscuro"
                            >
                                <span class="material-icons theme-toggle-icon" aria-hidden="true">dark_mode</span>
                            </button>
                        </div>
                        <#if displayMessage && message?has_content>
                            <div class="${properties.kcFeedbackAreaClass!}">
                                <div class="alert alert-${message.type}">
                                    <#if message.type = 'success'><span class="${properties.kcFeedbackSuccessIcon!}"></span></#if>
                                    <#if message.type = 'warning'><span class="${properties.kcFeedbackWarningIcon!}"></span></#if>
                                    <#if message.type = 'error'><span class="${properties.kcFeedbackErrorIcon!}"></span></#if>
                                    <#if message.type = 'info'><span class="${properties.kcFeedbackInfoIcon!}"></span></#if>
                                    <span class="kc-feedback-text">${message.summary}</span>
                                </div>
                            </div>
                        </#if>

                        <div id="title-form-material">
                            ACCEDE A TU CUENTA
                        </div>

                        <div id="kc-form" class="${properties.kcFormAreaClass!}">
                            <div id="kc-form-wrapper" class="${properties.kcFormAreaWrapperClass!}">
                                <#nested "form">
                            </div>
                        </div>

                        <#if displayInfo>
                            <div id="kc-info" class="${properties.kcInfoAreaClass!}">
                                <div id="kc-info-wrapper" class="${properties.kcInfoAreaWrapperClass!}">
                                    <#nested "info">
                                </div>
                            </div>
                        </#if>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        document.addEventListener("DOMContentLoaded", function() {
            var activeTheme = document.documentElement.getAttribute("data-theme") || "light";
            document.body.setAttribute("data-theme", activeTheme);
            const form = document.getElementById("kc-form-login");
            if (form) {
                form.querySelectorAll('input[type="text"], input[type="password"]').forEach(input => {
                    input.value = '';
                });
                form.reset();
            }
        });
    </script>
</body>
</html>
</#macro>
