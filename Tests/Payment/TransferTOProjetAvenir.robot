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

Transfer to My Accounts (TND to TND Confirm With Biometrics) Reject screen
    Login Without Reset    en    US
    Select Workspace    Mr Sofiene DINGUIR
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    #MUJRM-2576 : I want to have a transfer to Projet Avenir
    Click Element    ${TransferToProjectAvenirSubmenu}
    sleep  2
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check TO PA Transfer Submenu Texts    ${SenderAccountTxt}[EN]    ${InvestmentAmountTxt}[EN]    ${PADescriptionMessage}[EN]
    Select Account    ${SelectedAccountToPAID}    ${AccountSelectionTitleTxt}[EN]
    Select Receiver (Card/Account)    ${AccountSelectionTitleTxt}[EN]    ${SelectedAccountID}
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    #MUJRM-2577 : I want to have a review screen once I validate my transfer data
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[TransferEN]    10s
    Wait For Element Then Click    ${ConfirmTransferBtn}
    #MUJRM-2596 : Able to to validate my transfer using biometrics
    #Confirm With biometrics    ${ConfirmWithBiometrics}[EN]
    #Success/Reject screen texts    ${RejectScreenErrorTitle}[EN]    ${RejectScreenErrorMessage}[EN]
    #sleep  2
    #Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    #Sleep    2


Transfer to My Accounts (TND to TND Confirm With SMS OTP) Reject Screen
    Login Without Reset    en    US
    Select Workspace    Mr Sofiene DINGUIR
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToMyAccountSubmenu}
    sleep  2
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check TO PA Transfer Submenu Texts    ${SenderAccountTxt}[EN]    ${InvestmentAmountTxt}[EN]    ${PADescriptionMessage}[EN]
    Select Account    ${SelectedAccountToPAID}    ${AccountSelectionTitleTxt}[EN]
    Select Receiver (Card/Account)    ${AccountSelectionTitleTxt}[EN]    ${SelectedAccountID}
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[TransferEN]    10s
    #MUJRM-2598 : Able to validate all the transfers using SMS OTP
    Wait For Element Then Click    ${ConfirmWithSms}
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Success/Reject screen texts    ${RejectScreenErrorTitle}[EN]    ${RejectScreenErrorMessage}[EN]
    Sleep    2
    Close All


Transfer to My Accounts (TND to TND Confirm With Biometrics) Reject screen - French formatting
    Login with biometrics    fr    FR    ${user_checkbook_30}[username]    ${user_checkbook_30}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}    ${EnrollWithFingerPrintBtn}     ${SetBiometricsNativeTitleTxt}[FR]     ${SetBiometricsMsgTxt}[FR]     ${EnrollWithMyFingerprintButonTxt}[FR]
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToProjectAvenirSubmenu}
    sleep  2
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check TO PA Transfer Submenu Texts    ${SenderAccountTxt}[FR]    ${InvestmentAmountTxt}[FR]    ${PADescriptionMessage}[FR]
    Select Account    ${SelectedAccountToPAID}    ${AccountSelectionTitleTxt}[FR]
    Select Receiver (Card/Account)    ${AccountSelectionTitleTxt}[FR]    ${SelectedAccountID}
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[TransferFR]    10s
    Wait For Element Then Click    ${ConfirmTransferBtn}
    #MUJRM-2597 : French Formatting of : MUJRM-2596
    Confirm With biometrics    ${ConfirmWithBiometrics}[FR]
    Success/Reject screen texts    ${RejectScreenErrorTitle}[FR]    ${RejectScreenErrorMessage}[FR]
    sleep  2
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Sleep    2
    Close All

Transfer to My Accounts (TND to TND Confirm With SMS OTP) Reject Screen - French formatting
    Login    fr    FR    ${user_checkbook_30}[username]    ${user_checkbook_30}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToMyAccountSubmenu}
    sleep  2
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check TO PA Transfer Submenu Texts    ${SenderAccountTxt}[FR]    ${InvestmentAmountTxt}[FR]    ${PADescriptionMessage}[FR]
    Select Account    ${SelectedAccountToPAID}    ${AccountSelectionTitleTxt}[FR]
    Select Receiver (Card/Account)    ${AccountSelectionTitleTxt}[FR]    ${SelectedAccountID}
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[TransferFR]    10s
    #MUJRM-2599 : Frensh Formatting of : MUJRM-2598
    Wait For Element Then Click    ${ConfirmWithSms}
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Success/Reject screen texts    ${RejectScreenErrorTitle}[EN]    ${RejectScreenErrorMessage}[EN]
    Sleep    2
    Close All