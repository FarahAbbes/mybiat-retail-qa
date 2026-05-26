*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource    ../../Ressources/Pages/PhoneCreditPages/PhoneCreditPage.robot
Resource    ../../Ressources/Pages/PhoneCreditPages/PhoneCreditLocators.robot
Resource    ../../Ressources/AppVariables.robot
Resource    ../../Ressources/AppRessources.robot
Resource    ../../Ressources/GlobalKeywords.robot

Test Teardown    Close All
*** Test Cases ***
Access to phone credit menu and check Orange submenus
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click     ${PaymentsSubmenuEN}
    Check My Payment Submenu Elements
    Check My Payment Submenu Texts    ${MyBillsTitle}[EN]
    ...    ${BillsSubmenuTitleTxt}[EN]    ${BillPaymentSubmenuDescriptionTxt}[EN]    ${PhoneRechargeSubmenuTitleTxt}[EN]
    ...    ${PhoneRechargeSubmenuDescriptionTxt}[EN]
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Check Phone recharge submenu elements    ${PhoneRechargeSubmenuTitleTxt}[EN]
    Wait For Element Then Click    ${OrangeSubmenuBtn}
    Orange View check    ${OrangeRechargeTitleTxt}[EN]
    ...    ${OrangeRechargeDescriptionTxt}[EN]    ${OrangeRechargePhoneNumberTxt}[EN]
    ...    ${OrangeRechargeAmountTxt}[EN]
    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Go Back


Access to phone credit menu and check Orange submenus - French formatting
    #MUJRM-2788 : Frensh Formatting of : MUJRM-2786 & MUJRM-2787
    Login Without Reset    fr    FR
    Select Workspace    Mr Sofiene DINGUIR
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click     ${PaymentsSubmenuFR}
    Check My Payment Submenu Elements
    Check My Payment Submenu Texts    ${MyBillsTitle}[FR]
    ...    ${BillsSubmenuTitleTxt}[FR]    ${BillPaymentSubmenuDescriptionTxt}[FR]    ${PhoneRechargeSubmenuTitleTxt}[FR]
    ...    ${PhoneRechargeSubmenuDescriptionTxt}[FR]
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Check Phone recharge submenu elements    ${PhoneRechargeSubmenuTitleTxt}[FR]
    Wait For Element Then Click    ${OrangeSubmenuBtn}
    Orange View check    ${OrangeRechargeTitleTxt}[FR]
    ...    ${OrangeRechargeDescriptionTxt}[FR]    ${OrangeRechargePhoneNumberTxt}[FR]
    ...    ${OrangeRechargeAmountTxt}[FR]
    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Go Back



