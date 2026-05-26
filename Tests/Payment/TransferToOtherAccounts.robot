*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
Transfer To other accounts (TND to TND Confirm With Biometrics)
    Login with biometrics    en    US    ${user_checkbook_30}[username]    ${user_checkbook_30}[password]    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}    ${EnrollWithFingerPrintBtn}     ${SetBiometricsNativeTitleTxt}[EN]     ${SetBiometricsMsgTxt}[EN]     ${EnrollWithMyFingerprintButonTxt}[EN]
    Access To Submenu From Bottom Toolbar    ${Transfers}
    #MUJRM-2589 : Able to have a transfer to a beneficiary
    Check Transfers Menu Elements
    Click Element    ${TransferToAnOtherAccountSubmenu}
    sleep  2
    Check Transfer to an other account Submenu Elements
    Check Transfer to an other account Submenu Texts    ${SenderAccountTxt}[EN]    ${BenefNameTitle}[EN]    ${AccountRIBTxt}[EN]    ${InvestmentAmountTxt}[EN]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[EN]
    #MUJRM-2728 : I want to have a list of contacts when I perform a transfer to a beneficiary
    Choose Benef Account    ${BeneficiariesSubmenuTitleTxt}[EN]
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    #MUJRM-2590 : Able to have a review screen once I validate my transfer data
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[TransferEN]    10s
    Wait For Element Then Click    ${ConfirmTransferBtn}
    #MUJRM-2596 : Able to to validate my transfer using biometrics
    Confirm With biometrics    ${ConfirmWithBiometrics}[EN]
    Success/Reject screen texts    ${SuccessScreenTitle}[EN]    ${SuccessScreenMessage}[EN]
    sleep  2
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Wait For Element Then Click    ${CancelBtn}
    Sleep    2
    Close All

Transfer To other accounts (Confirm With SMS OTP)
    Login    en    US    ${user_checkbook_30}[username]    ${user_checkbook_30}[password]    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToAnOtherAccountSubmenu}
    sleep  2
    Check Transfer to an other account Submenu Elements
    Check Transfer to an other account Submenu Texts    ${SenderAccountTxt}[EN]    ${BenefNameTitle}[EN]    ${AccountRIBTxt}[EN]    ${InvestmentAmountTxt}[EN]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[EN]
    Choose Benef Account    ${BeneficiariesSubmenuTitleTxt}[EN]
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
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Transfer Order
    Wait Until Page Contains Element    ${DownloadedFileNativeID}
    Press Keycode    4
    Sleep    2
    Close All

Transfer to other Accounts (TND to EUR)
    Login    en    US    ${user_checkbook_30}[username]    ${user_checkbook_30}[password]    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToAnOtherAccountSubmenu}
    sleep  2
    Check Transfer to an other account Submenu Elements
    Check Transfer to an other account Submenu Texts    ${SenderAccountTxt}[EN]    ${BenefNameTitle}[EN]    ${AccountRIBTxt}[EN]    ${InvestmentAmountTxt}[EN]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[EN]
    Choose Benef Account    ${BeneficiariesSubmenuTitleTxt}[EN]
    Wait For Element Then Click    ${CurrencySelectorID}
    Wait For Element Then Click    ${Selected Currency}
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    TND To Euro not allowed Transfer    ${CurrencyErrorTitle}[EN]    ${CurrencyErrorMessage}[EN]
    Close All

Transfer To other accounts (TND to TND Confirm With Biometrics) - French formatting
    Login with biometrics    fr    FR    ${user_checkbook_30}[username]    ${user_checkbook_30}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}    ${EnrollWithFingerPrintBtn}     ${SetBiometricsNativeTitleTxt}[FR]     ${SetBiometricsMsgTxt}[FR]     ${EnrollWithMyFingerprintButonTxt}[FR]
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    #MUJRM-2592 : Frensh Formatting of : MUJRM-2589 & MUJRM-2590
    Click Element    ${TransferToAnOtherAccountSubmenu}
    sleep  2
    Check Transfer to an other account Submenu Elements
    Check Transfer to an other account Submenu Texts    ${SenderAccountTxt}[FR]    ${BenefNameTitle}[FR]    ${AccountRIBTxt}[FR]    ${InvestmentAmountTxt}[FR]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[FR]
    #MUJRM-2729 : French formatting of : MUJRM-2728
    Choose Benef Account    ${BeneficiariesSubmenuTitleTxt}[FR]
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

Transfer To other accounts (Confirm With SMS OTP) - French formatting
    Login    fr    FR    ${user_checkbook_30}[username]    ${user_checkbook_30}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToAnOtherAccountSubmenu}
    sleep  2
    Check Transfer to an other account Submenu Elements
    Check Transfer to an other account Submenu Texts    ${SenderAccountTxt}[FR]    ${BenefNameTitle}[FR]    ${AccountRIBTxt}[FR]    ${InvestmentAmountTxt}[FR]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[FR]
    Choose Benef Account    ${BeneficiariesSubmenuTitleTxt}[FR]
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
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Transfer Order
    Wait Until Page Contains Element    ${DownloadedFileNativeID}
    Press Keycode    4
    Sleep    2
    Close All

Transfer to other Accounts (TND to EUR) - French formatting
    Login    fr    FR    ${user_checkbook_30}[username]    ${user_checkbook_30}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${TransferToAnOtherAccountSubmenu}
    sleep  2
    Check Transfer to an other account Submenu Elements
    Check Transfer to an other account Submenu Texts    ${SenderAccountTxt}[FR]    ${BenefNameTitle}[FR]    ${AccountRIBTxt}[FR]    ${InvestmentAmountTxt}[FR]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[FR]
    Choose Benef Account    ${BeneficiariesSubmenuTitleTxt}[FR]
    Wait For Element Then Click    ${CurrencySelectorID}
    Wait For Element Then Click    ${Selected Currency}
    Enter amount and description    1.00    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    TND To Euro not allowed Transfer    ${CurrencyErrorTitle}[FR]    ${CurrencyErrorMessage}[FR]
    Close All

*** Keywords ***
Choose Benef Account
    #${BeneficiariesSubmenuTitleTxt}[EN]
    #${BeneficiariesSubmenuTitleTxt}[FR]
    [Arguments]    ${arg1}
    Wait For Element Then Click    ${SelectBenefBtnForTransfers}
    Wait Until Page Contains    ${arg1}
    Wait For Element Then Click    ${SelectedBenef}