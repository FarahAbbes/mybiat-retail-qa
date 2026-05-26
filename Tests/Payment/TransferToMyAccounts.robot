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

Transfer to My Accounts (TND to TND Confirm With Biometrics)
    Login Without Reset    en    US
    Select Workspace    Mr Sofiene DINGUIR
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToMyAccountSubmenu}
    sleep  2
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[EN]    
    ...    ${MyAccountReceiverTxt}[EN]    ${InvestmentAmountTxt}[EN]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[EN]
    Select Receiver (Card/Account)    ${AccountSelectionTitleTxt}[EN]    ${SelectedAccountID}
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[TransferEN]    10s
    Wait For Element Then Click    ${ConfirmTransferBtn}
    #MUJRM-2596 : Able to to validate my transfer using biometrics
    Confirm With biometrics    ${ConfirmWithBiometrics}[EN]
    Success/Reject screen texts    ${SuccessScreenTitle}[EN]    ${SuccessScreenMessage}[EN]
    sleep  2
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Wait For Element Then Click    ${CancelBtn}


Transfer to My Accounts (TND to TND Confirm With SMS OTP)
    Login Without Reset    en    US
    Select Workspace    Mr Sofiene DINGUIR

    #MUJRM-2593 : I want to have a transfer between my own accounts form
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToMyAccountSubmenu}
    sleep  2
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[EN]    
    ...    ${MyAccountReceiverTxt}[EN]    ${InvestmentAmountTxt}[EN]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[EN]
    Select Receiver (Card/Account)    ${AccountSelectionTitleTxt}[EN]    ${SelectedAccountID}
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[TransferEN]    10s
    #MUJRM-2598 : Able to validate all the transfers using SMS OTP
    Wait For Element Then Click    ${ConfirmWithSms}
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Success/Reject screen texts    ${SuccessScreenTitle}[EN]    ${SuccessScreenMessage}[EN]
    sleep  2
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Transfer Order
    Wait Until Page Contains Element    ${DownloadedFileLayoutOPPO}
#    Wait Until Page Contains Element    ${DownloadedFileNativeID}    #Simulator
    Press Keycode    4


Transfer to My Accounts (TND to TND Confirm With Biometrics) - French formatting
    Login with biometrics    fr    FR    ${UserProducts1}[username]    
    ...    ${UserProducts1}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}    
    ...    ${EnrollWithFingerPrintBtn}     ${SetBiometricsNativeTitleTxt}[FR]     ${SetBiometricsMsgTxt}[FR]     
    ...    ${EnrollWithMyFingerprintButonTxt}[FR]
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToMyAccountSubmenu}
    sleep  2
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[FR]    
    ...    ${MyAccountReceiverTxt}[FR]    ${InvestmentAmountTxt}[FR]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[FR]
    Select Receiver (Card/Account)    ${AccountSelectionTitleTxt}[FR]    ${SelectedAccountID}
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[TransferFR]    10s
    Wait For Element Then Click    ${ConfirmTransferBtn}
    #MUJRM-2597 : French Formatting of : MUJRM-2596
    Confirm With biometrics    ${ConfirmWithBiometrics}[FR]
    Success/Reject screen texts    ${SuccessScreenTitle}[FR]    ${SuccessScreenMessage}[FR]
    sleep  2
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Wait For Element Then Click    ${CancelBtn}
    Sleep    2
    Close All

Transfer to My Accounts (TND to TND Confirm With SMS OTP) - French formatting
    Login    fr    FR    ${UserProducts1}[username]    ${UserProducts1}[password]    
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToMyAccountSubmenu}
    sleep  2
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[FR]    
    ...    ${MyAccountReceiverTxt}[FR]    ${InvestmentAmountTxt}[FR]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[FR]
    Select Receiver (Card/Account)    ${AccountSelectionTitleTxt}[FR]    ${SelectedAccountID}
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[TransferFR]    10s
    #MUJRM-2599 : Frensh Formatting of : MUJRM-2598
    Wait For Element Then Click    ${ConfirmWithSms}
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Success/Reject screen texts    ${SuccessScreenTitle}[FR]    ${SuccessScreenMessage}[FR]
    sleep  2
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Transfer Order
    Wait Until Page Contains Element    ${DownloadedFileLayoutOPPO}
#    Wait Until Page Contains Element    ${DownloadedFileNativeID} #Simulator
    Press Keycode    4
    Sleep    2
    Close All
