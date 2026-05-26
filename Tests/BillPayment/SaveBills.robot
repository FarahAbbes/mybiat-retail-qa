*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
Save My Bills
	Run Keyword And Continue On Failure    Login    en    US    ${UserLoanAVAs}[username]   ${UserLoanAVAs}[password]
	...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    New STEG bill saving    ${SaveRefPopUpTitle}[SuccessEN]
    ...    ${MyBillsTitleView}[STEGEN]    ${NoBillsErrorTitle}[EN]    ${NoBillsErrorDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SONEDEButton}
    Run Keyword And Continue On Failure    New SONEDE/STA reference    ${ContractRadioBtn/SubscriptionRef}
    ...    ${SaveRefPopUpTitle}[SuccessEN]    ${MyBillsTitleView}[SONEDEEN]    ${NoBillsErrorTitle}[EN]
    ...    ${NoBillsErrorDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STAButton}
    Run Keyword And Continue On Failure    New SONEDE/STA reference    ${ContractRadioBtn/SubscriptionRef}
    ...    ${SaveRefPopUpTitle}[SuccessEN]    ${MyBillsTitleView}[STAEN]    ${NoSubscriptionsTitle}[EN]
    ...    ${NoSubscriptionsDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Close All

Save My Bills (Already saved)
	Run Keyword And Continue On Failure    Login Without Reset    en    US
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    Saved STEG reference    192270621    ${SaveRefPopUpTitle}[AlreadySavedEN]
    ...    ${SaveRefPopUpTitle}[AlreadySavedDescriptionEN]    ${MyBillsTitleView}[STEGEN]    ${NoBillsErrorTitle}[EN]
    ...    ${NoBillsErrorDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SONEDEButton}
    Run Keyword And Continue On Failure    Saved SONEDE/STA Reference    ${ContractRadioBtn/SubscriptionRef}
    ...    5978716246043079    ${SaveRefPopUpTitle}[AlreadySavedEN]    ${SaveRefPopUpTitle}[AlreadySavedDescriptionEN]
    ...    ${MyBillsTitleView}[SONEDEEN]    ${NoBillsErrorTitle}[EN]    ${NoBillsErrorDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STAButton}
    Run Keyword And Continue On Failure    Saved SONEDE/STA Reference    ${ContractRadioBtn/SubscriptionRef}    2222332
    ...    ${SaveRefPopUpTitle}[AlreadySavedEN]    ${SaveRefPopUpTitle}[AlreadySavedDescriptionEN]
    ...    ${MyBillsTitleView}[STAEN]    ${NoSubscriptionsTitle}[EN]    ${NoSubscriptionsDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Close All

Save My Bills - French formatting
#	Run Keyword And Continue On Failure    Login    fr    FR    ${UserLoanAVAs}[username]   ${UserLoanAVAs}[password]
#	...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Login Without Reset    fr    FR
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    New STEG bill saving    ${SaveRefPopUpTitle}[SuccessFR]
    ...    ${MyBillsTitleView}[STEGFR]    ${NoBillsErrorTitle}[FR]    ${NoBillsErrorDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SONEDEButton}
    Run Keyword And Continue On Failure    New SONEDE/STA reference    ${CodeClientRadioBtn/PhoneNumber}
    ...    ${SaveRefPopUpTitle}[SuccessFR]    ${MyBillsTitleView}[SONEDEFR]    ${NoBillsErrorTitle}[FR]
    ...    ${NoBillsErrorDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STAButton}
    Run Keyword And Continue On Failure    New SONEDE/STA reference    ${CodeClientRadioBtn/PhoneNumber}
    ...    ${SaveRefPopUpTitle}[SuccessFR]    ${MyBillsTitleView}[STAFR]    ${NoSubscriptionsTitle}[FR]
    ...    ${NoSubscriptionsDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Close All


Save My Bills (Already saved) - French formatting
	Run Keyword And Continue On Failure    Login Without Reset    fr    FR
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    Saved STEG reference    192270621    ${SaveRefPopUpTitle}[AlreadySavedFR]
    ...    ${SaveRefPopUpTitle}[AlreadySavedDescriptionFR]    ${MyBillsTitleView}[STEGFR]    ${NoBillsErrorTitle}[FR]
    ...    ${NoBillsErrorDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SONEDEButton}
    Run Keyword And Continue On Failure    Saved SONEDE/STA Reference    ${CodeClientRadioBtn/PhoneNumber}    04262662
    ...    ${SaveRefPopUpTitle}[AlreadySavedFR]    ${SaveRefPopUpTitle}[AlreadySavedDescriptionFR]
    ...    ${MyBillsTitleView}[SONEDEFR]    ${NoBillsErrorTitle}[FR]    ${NoBillsErrorDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STAButton}
    Run Keyword And Continue On Failure    Saved SONEDE/STA Reference    ${CodeClientRadioBtn/PhoneNumber}    66666666
    ...    ${SaveRefPopUpTitle}[AlreadySavedFR]    ${SaveRefPopUpTitle}[AlreadySavedDescriptionFR]
    ...    ${MyBillsTitleView}[STAFR]    ${NoSubscriptionsTitle}[FR]    ${NoSubscriptionsDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseAnyBillSubmenu}
    Close All

*** Keywords ***

New STEG bill saving
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STEGButton}
    ${RandomSTEGBillNumber}=    Generate Random String    10    [NUMBERS]
    Run Keyword And Continue On Failure    Save a New reference    ${RandomSTEGBillNumber}    NewBill    ${arg1}
    Run Keyword And Continue On Failure    Check STEG/SONEDE/STA No bills view    ${arg2}    ${arg3}    ${arg4}

New SONEDE/STA reference
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
    ${RandomSONEDE/STAReNumber}=    Generate Random String    8    [NUMBERS]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${arg1}
    Run Keyword And Continue On Failure    Save a New reference    ${RandomSONEDE/STAReNumber}    NewBill    ${arg2}
    Run Keyword And Continue On Failure    Check STEG/SONEDE/STA No bills view    ${arg3}    ${arg4}    ${arg5}

Already saved reference pop up
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    15s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    15s

   
Reference Succefully Saved
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    15s


    
Saved STEG reference
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STEGButton}
    Run Keyword And Continue On Failure    Save a reference already saved    ${arg1}    AlreadySavedBill    ${arg2}    ${arg3}
    Run Keyword And Continue On Failure    Check STEG/SONEDE/STA No bills view    ${arg4}    ${arg5}    ${arg6}


Saved SONEDE/STA reference
    #[Arguments]    ${ContractRadioBtn/SubscriptionRef}    ${SaveRefPopUpTitle}[AlreadySavedEN]    
    #...    ${SaveRefPopUpDescription}[AlreadySavedEN]    ${MyBillsTitleView}[STEGEN]    ${NoBillsErrorTitle}[EN]    
    #...    ${NoBillsErrorDescription}[EN]
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}    ${arg7}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${arg1}
    Run Keyword And Continue On Failure    Save a reference already saved    ${arg2}    AlreadySavedReference    
    ...    ${arg3}    ${arg4}
    Run Keyword And Continue On Failure    Check STEG/SONEDE/STA No bills view    ${arg5}    ${arg6}    ${arg7}


