*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
STEG Final Screen
	Run Keyword And Continue On Failure    Login    en    US    ${UserProducts}[username]   ${UserProducts}[password]    
	...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    New STEG Bill to pay    ${STEGBillToPay}    Karim
    Run Keyword And Continue On Failure    Check Bill View    ${MyBillsTitleView}[STEGEN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillNumberID}
    Run Keyword And Continue On Failure    Check Bill Review Screen    ${BillReviewScreenTitle}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PayBillButton}
    Run Keyword And Continue On Failure    Check Selection Account View For Bill Payment    ${SelectAccountTitleView}[EN]    
    ...    ${SelectAccountDescriptionView}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DebitAccountForBills}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmWithSms}
    Run Keyword And Continue On Failure    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Run Keyword And Continue On Failure    Check Bill Payment Reject Screen    ${BillRejectionDescription}    EN    
    ...    ${Company}[1]    ${BillRejectionTitle}[EN]
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Close All
    
    
SONEDE Final Screen
	Run Keyword And Continue On Failure    Login Without Reset    en    US
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    New SONEDE/STA Bill to pay    ${SONEDEButton}    ${CodeClientRadioBtn/PhoneNumber}    
    ...    ${SONEDEClientCodeToPay}    Karim
    Run Keyword And Continue On Failure    Check Bill View    ${MyBillsTitleView}[SONEDEEN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillNumberID}
    Run Keyword And Continue On Failure    Check Bill Review Screen    ${BillReviewScreenTitle}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PayBillButton}
    Run Keyword And Continue On Failure    Check Selection Account View For Bill Payment    ${SelectAccountTitleView}[EN]    
    ...    ${SelectAccountDescriptionView}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DebitAccountForBills}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmWithSms}
    Run Keyword And Continue On Failure    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Run Keyword And Continue On Failure    Check Bill Payment Reject Screen    ${BillRejectionDescription}    EN    
    ...    ${Company}[2]    ${BillRejectionTitle}[EN]
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Close All

STEG Final Screen (French formatting with biometrics)
    Run Keyword And Continue On Failure    Login with biometrics    fr    FR    ${User1}[username]    ${User1}[password]    
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}    ${EnrollWithFingerPrintBtn}     
    ...    ${SetBiometricsNativeTitleTxt}[FR]     ${SetBiometricsMsgTxt}[FR]     ${EnrollWithMyFingerprintButonTxt}[FR]
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    New STEG Bill to pay    ${STEGBillToPay}    Karim
    Run Keyword And Continue On Failure    Check Bill View    ${MyBillsTitleView}[STEGFR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillNumberID}
    Run Keyword And Continue On Failure    Check Bill Review Screen    ${BillReviewScreenTitle}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PayBillButton}
    Run Keyword And Continue On Failure    Check Selection Account View For Bill Payment    ${SelectAccountTitleView}[FR]    
    ...    ${SelectAccountDescriptionView}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DebitAccountForBills}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmTransferBtn}
    Run Keyword And Continue On Failure    Confirm With biometrics    ${ConfirmWithBiometrics}[FR]
    Run Keyword And Continue On Failure    Check Bill Payment Reject Screen    ${BillRejectionDescription}    FR    
    ...    ${Company}[1]    ${BillRejectionTitle}[FR]
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Close All

SONEDE Final Screen (French formatting with biometrics)
#    Run Keyword And Continue On Failure    Login with biometrics    fr    FR    ${User1}[username]    ${User1}[password]    
#    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}    ${EnrollWithFingerPrintBtn}     
#    ...    ${SetBiometricsNativeTitleTxt}[FR]     ${SetBiometricsMsgTxt}[FR]     ${EnrollWithMyFingerprintButonTxt}[FR]
    Run Keyword And Continue On Failure    Login without reset using biometrics    fr    FR
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    New SONEDE/STA Bill to pay    ${SONEDEButton}    ${ContractRadioBtn/SubscriptionRef}    
    ...    ${SONEDEContractNumberToPay}    Karim
    Run Keyword And Continue On Failure    Check Bill View    ${MyBillsTitleView}[SONEDEFR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillNumberID}
    Run Keyword And Continue On Failure    Check Bill Review Screen    ${BillReviewScreenTitle}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PayBillButton}
    Run Keyword And Continue On Failure    Check Selection Account View For Bill Payment    ${SelectAccountTitleView}[FR]    
    ...    ${SelectAccountDescriptionView}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DebitAccountForBills}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmTransferBtn}
    Run Keyword And Continue On Failure    Confirm With biometrics    ${ConfirmWithBiometrics}[FR]
    Run Keyword And Continue On Failure    Check Bill Payment Reject Screen    ${BillRejectionDescription}    FR    
    ...    ${Company}[2]    ${BillRejectionTitle}[FR]
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Close All

*** Keywords ***
New STEG Bill to pay
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STEGButton}
    Run Keyword And Continue On Failure    Input reference attributes    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Hide Keyboard
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DisplayMyInvoicesBtn}


New SONEDE/STA Bill to pay
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${arg1}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${arg2}
    Run Keyword And Continue On Failure    Input reference attributes    ${arg3}    ${arg4}
    Run Keyword And Continue On Failure    Hide Keyboard
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DisplayMyInvoicesBtn}
    
Check Bill View
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${BillNumberID}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${BillNameID}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${BillDateID}    10s

Check Bill Review Screen
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DetailsTitleID}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DetailsContentID}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${PayBillButton}    10s

Check Selection Account View For Bill Payment
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AccountSelectionContainerID}    10s

Check Bill Payment Reject Screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    ${expected_message}=    Get From Dictionary    ${arg1}    ${arg2}
    ${RejectMessage}=    Replace String    ${expected_message}    company    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg4}    30s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${RejectMessage}    10s



*** Variables ***
${STEGBillToPay}    984029475
${SONEDEClientCodeToPay}    4901M6821046
${SONEDEContractNumberToPay}    99130128
${STAReferenceToRecharge}    095741636703
${STAPhoneNumberToRecharge}    20709227