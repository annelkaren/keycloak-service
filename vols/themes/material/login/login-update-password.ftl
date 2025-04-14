<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=true; section>
    
    <#if section = "title">
        ${msg("updatePasswordTitle")?no_esc}
    <#elseif section = "header">
        <div class="title">
            ${msg("updatePasswordTitle")?no_esc}
        </div>
    <#elseif section = "form">
        <#if realm.password>
            <form id="kc-form-update-password" class="form ${properties.kcFormClass!}" action="${url.loginAction}" method="post">
                <!-- Nueva contraseña -->
                <div class="password-container ${properties.kcFormGroupClass!}">
                    <div class="${properties.kcInputWrapperClass!}">
                        <div id="form-password-new" class="mdc-text-field mdc-text-field--outlined mdc-text-field--with-leading-icon ${properties.kcLabelClass!}">
                            <i class="material-icons mdc-text-field__icon" tabindex="-1" role="button">lock</i>
                            <input required id="password-new" class="mdc-text-field__input ${properties.kcInputClass!}" name="password-new" type="password" autocomplete="off">
                            <div class="${properties.kcLabelWrapperClass!}">
                                <label for="password-new" class="mdc-floating-label ${properties.kcLabelClass!}">${msg("passwordNew")}</label>
                            </div>
                            <div class="mdc-notched-outline">
                                <svg>
                                    <path class="mdc-notched-outline__path"/>
                                </svg>
                            </div>
                            <div class="mdc-notched-outline__idle"></div>
                        </div>
                    </div>
                </div>
                <!-- Confirmar nueva contraseña -->
                <div class="password-container ${properties.kcFormGroupClass!}">
                    <div class="${properties.kcInputWrapperClass!}">
                        <div id="form-password-confirm" class="mdc-text-field mdc-text-field--outlined mdc-text-field--with-leading-icon ${properties.kcLabelClass!}">
                            <i class="material-icons mdc-text-field__icon" tabindex="-1" role="button">lock</i>
                            <input required id="password-confirm" class="mdc-text-field__input ${properties.kcInputClass!}" name="password-confirm" type="password" autocomplete="off">
                            <div class="${properties.kcLabelWrapperClass!}">
                                <label for="password-confirm" class="mdc-floating-label ${properties.kcLabelClass!}">${msg("passwordConfirm")}</label>
                            </div>
                            <div class="mdc-notched-outline">
                                <svg>
                                    <path class="mdc-notched-outline__path"/>
                                </svg>
                            </div>
                            <div class="mdc-notched-outline__idle"></div>
                        </div>
                    </div>
                </div>

                <!-- Botones -->
                <div class="form-buttons ${properties.kcFormButtonsClass!} mt-2">
                    <div class="col-xs-6 mt-2">
                        <button 
                            class="mdc-button mdc-button--raised ${properties.kcButtonClass!} ${properties.kcButtonPrimaryClass!} ${properties.kcButtonLargeClass!}" 
                            name="updatePassword" 
                            type="submit"
                        >
                            ${msg("doSubmit")}
                        </button>
                    </div>
                </div>
            </form>
        </#if>
    <#elseif section = "info" >
        <#if realm.password && social.providers??>
            <div id="kc-social-providers">
                <ul>
                    <#list social.providers as p>
                        <li><a href="${p.loginUrl}" id="zocial-${p.alias}" class="zocial ${p.providerId}"> <span class="text">${p.displayName}</span></a></li>
                    </#list>
                </ul>
            </div>
        </#if>
    </#if>
</@layout.registrationLayout>
