*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
No saved bills
#BillPayment
	Run Keyword And Continue On Failure    Login    en    US    ${NoProductsUser2}[username]   ${NoProductsUser2}[password]
	...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    #MUJRM-2583 : Able to see My payments sub-menu
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    #MUJRM-2584 : Able to see Bill payment sub-menu
    Run Keyword And Continue On Failure    Check My Payment Submenu Elements
    Run Keyword And Continue On Failure    Check My Payment Submenu Texts    ${MyBillsTitle}[EN]    ${BillsSubmenuTitleTxt}[EN]
    ...    ${BillPaymentSubmenuDescriptionTxt}[EN]    ${PhoneRechargeSubmenuTitleTxt}[EN]    ${PhoneRechargeSubmenuDescriptionTxt}[EN]
    Run Keyword And Continue On Failure    Click Element    ${BillsSubmenuBtn}
    #MUJRM-2585 : Able to see the billers
    Run Keyword And Continue On Failure    Check Bill Payments Submenus Texts    ${BillsSubmenuTitleTxt}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STEGButton}
    Run Keyword And Continue On Failure    Check STEG / SONEDE Bill Modal Elements    ${BillRefTitleTxt}[EN]    
    ...    ${BillDescriptionTxt}[STEGEN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillBenefIcon}
    Run Keyword And Continue On Failure    No Saved Bills Screen    ${NoSavedBillsScreenTitle}[EN]
    ...    ${NoSavedBillsErrorTitle}[EN]    ${NoSavedBillsErrorDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SONEDEButton}
    Run Keyword And Continue On Failure    Check STEG / SONEDE Bill Modal Elements    ${BillRefTitleTxt}[EN]    
    ...    ${BillDescriptionTxt}[SONEDEEN]
    Run Keyword And Continue On Failure    Check SONEDE / STA radio Buttons
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillBenefIcon}
    Run Keyword And Continue On Failure    No Saved Bills Screen    ${NoSavedBillsScreenTitle}[EN]
    ...    ${NoSavedBillsErrorTitle}[EN]    ${NoSavedBillsErrorDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Check SONEDE / STA radio Buttons
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CodeClientRadioBtn/PhoneNumber}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillBenefIcon}
    Run Keyword And Continue On Failure    No Saved Bills Screen    ${NoSavedBillsScreenTitle}[EN]
    ...    ${NoSavedBillsErrorTitle}[EN]    ${NoSavedBillsErrorDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STAButton}
    Run Keyword And Continue On Failure    Check STA Bill Modal Elements    ${BillRefTitleTxt}[EN]    ${BillDescriptionTxt}[STAEN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillBenefIcon}
    Run Keyword And Continue On Failure    No Saved Bills Screen    ${MyBillsTitleView}[STAEN]
    ...    ${NoSavedSubscriptionErrorTitle}[EN]    ${NoSavedSubscriptionErrorDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Check SONEDE / STA radio Buttons
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CodeClientRadioBtn/PhoneNumber}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillBenefIcon}
    Run Keyword And Continue On Failure    No Saved Bills Screen    ${MyBillsTitleView}[STAEN]
    ...    ${NoSavedSubscriptionErrorTitle}[EN]    ${NoSavedSubscriptionErrorDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Check Bill Payments Submenus Texts    ${BillsSubmenuTitleTxt}[EN]
    Close All


No saved bills - French formatting
#BillPayment
	Run Keyword And Continue On Failure    Login    fr    FR    ${NoProductsUser2}[username]   ${NoProductsUser2}[password]
	...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    #MUJRM-2583 : Able to see My payments sub-menu
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    #MUJRM-2584 : Able to see Bill payment sub-menu
    Run Keyword And Continue On Failure    Check My Payment Submenu Elements
    Run Keyword And Continue On Failure    Check My Payment Submenu Texts    ${MyBillsTitle}[FR]    ${BillsSubmenuTitleTxt}[FR]
    ...    ${BillPaymentSubmenuDescriptionTxt}[FR]    ${PhoneRechargeSubmenuTitleTxt}[FR]    ${PhoneRechargeSubmenuDescriptionTxt}[FR]
    Run Keyword And Continue On Failure    Click Element    ${BillsSubmenuBtn}
    #MUJRM-2585 : Able to see the billers
    Run Keyword And Continue On Failure    Check Bill Payments Submenus Texts    ${BillsSubmenuTitleTxt}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STEGButton}
    Run Keyword And Continue On Failure    Check STEG / SONEDE Bill Modal Elements    ${BillRefTitleTxt}[FR]    
    ...    ${BillDescriptionTxt}[STEGFR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillBenefIcon}
    Run Keyword And Continue On Failure    No Saved Bills Screen    ${NoSavedBillsScreenTitle}[FR]
    ...    ${NoSavedBillsErrorTitle}[FR]    ${NoSavedBillsErrorDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SONEDEButton}
    Run Keyword And Continue On Failure    Check STEG / SONEDE Bill Modal Elements    ${BillRefTitleTxt}[FR]    
    ...    ${BillDescriptionTxt}[SONEDEFR]
    Run Keyword And Continue On Failure    Check SONEDE / STA radio Buttons
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillBenefIcon}
    Run Keyword And Continue On Failure    No Saved Bills Screen    ${NoSavedBillsScreenTitle}[FR]
    ...    ${NoSavedBillsErrorTitle}[FR]    ${NoSavedBillsErrorDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Check SONEDE / STA radio Buttons
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CodeClientRadioBtn/PhoneNumber}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillBenefIcon}
    Run Keyword And Continue On Failure    No Saved Bills Screen    ${NoSavedBillsScreenTitle}[FR]
    ...    ${NoSavedBillsErrorTitle}[FR]    ${NoSavedBillsErrorDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STAButton}
    Run Keyword And Continue On Failure    Check STA Bill Modal Elements    ${BillRefTitleTxt}[FR]    
    ...    ${BillDescriptionTxt}[STAFR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillBenefIcon}
    Run Keyword And Continue On Failure    No Saved Bills Screen    ${MyBillsTitleView}[STAFR]
    ...    ${NoSavedSubscriptionErrorTitle}[FR]    ${NoSavedSubscriptionErrorDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Check SONEDE / STA radio Buttons
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CodeClientRadioBtn/PhoneNumber}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillBenefIcon}
    Run Keyword And Continue On Failure    No Saved Bills Screen    ${MyBillsTitleView}[STAFR]
    ...    ${NoSavedSubscriptionErrorTitle}[FR]    ${NoSavedSubscriptionErrorDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Check Bill Payments Submenus Texts    ${BillsSubmenuTitleTxt}[FR]
    Close All


*** Keywords ***
Check Bill Payments Submenus Texts
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${STEGTxt}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${SONEDETxt}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${STATxt}    10s


No bill Reference
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}
    Run Keyword And Continue On Failure    Check STEG Bill Modal Elements    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Input Text    ${BillRefField}    ${arg3}
    Run Keyword And Continue On Failure    Press Keycode    4
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${DisplayMyInvoicesBtn}    enabled    ${True}
    Run Keyword And Continue On Failure    Click Element    ${DisplayMyInvoicesBtn}
    Run Keyword And Continue On Failure    Check STEG/SONEDE/STA No bills view    ${arg4}    ${arg5}    ${arg6}
    
    
Check STEG / SONEDE Bill Modal Elements
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${DisplayMyInvoicesBtn}    enabled    ${False}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    20s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    20s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${BillImageIndication}    
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${BillRefField}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${BillBenefField}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DisplayMyInvoicesBtn}
    
Check STA Bill Modal Elements
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${DisplayMyInvoicesBtn}    enabled    ${False}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    20s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    20s
    Run Keyword And Continue On Failure    Check SONEDE / STA Radio Buttons
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${BillRefField}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${BillBenefField}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DisplayMyInvoicesBtn}

Check SONEDE / STA radio Buttons
    #${ContractRadioBtn}    ${CodeClientRadioBtn}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${ContractRadioBtn/SubscriptionRef}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${CodeClientRadioBtn/PhoneNumber}


No saved bills screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    20s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    20s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg3}    20s
    
