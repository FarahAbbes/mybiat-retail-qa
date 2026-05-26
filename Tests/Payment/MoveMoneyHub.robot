*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource    ../../Ressources/Pages/PaymentPages/PaymentPage.robot
Resource    ../../Ressources/Pages/PaymentPages/PaymentLocators.robot
Resource    ../../Ressources/AppVariables.robot
Resource    ../../Ressources/AppRessources.robot
Resource    ../../Ressources/GlobalKeywords.robot

Test Teardown    Close All


*** Test Cases ***

Access to transfer menu with standard / minimalist User and check elements and behaviours
    #MUJRM-2504 : I want to have an error case when I have limited access
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Limited Access Texts    ${LimitedAccessTitleTxt}[EN]    ${LimitedAccessMessageTxt}[EN]
    #Click Element    ${More}
    #Wait Until Page Contains Element    ${LogoutSubmenu}
    #Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[EN]    ${LogoutPopUpMessage}[EN]    ${ConfirmBtn}



Access to transfer menu with standard / minimalist User and check elements and behaviours - French formatting
    #MUJRM-2698 : French formatting
    Login Without Reset    fr    FR
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Limited Access Texts    ${LimitedAccessTitleTxt}[FR]    ${LimitedAccessMessageTxt}[FR]
    #Click Element    ${More}
    #Wait Until Page Contains Element    ${LogoutSubmenu}
    #Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[FR]    ${LogoutPopUpMessage}[FR]    ${ConfirmBtn}



