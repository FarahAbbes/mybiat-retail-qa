*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
STEG Success Final Screen
	Run Keyword And Continue On Failure    Login    en    US    ${UserProducts}[username]   ${UserProducts}[password]    
	...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    New STEG Bill to pay    ${SuccessSTEGBillToPay}    Karim
    Run Keyword And Continue On Failure    Check Bill View    ${MyBillsTitleView}[STEGEN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillNumberID}
    Run Keyword And Continue On Failure    Check Bill Review Screen    ${BillReviewScreenTitle}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PayBillButton}
    Run Keyword And Continue On Failure    Check Selection Account View For Bill Payment    ${SelectAccountTitleView}[EN]    
    ...    ${SelectAccountDescriptionView}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CreditAccountForBills}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmWithSms}
    Run Keyword And Continue On Failure    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Run Keyword And Continue On Failure    Check Bill Payment Success Screen    ${BillSuccessDescription}    EN    
    ...    ${Company}[1]    ${BillSuccessTitle}[EN]
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Close All



SONEDE Success Final Screen (French formatting - Contract number - Biometrics)
	Run Keyword And Continue On Failure    Login    fr    FR    ${UserProducts}[username]   ${UserProducts}[password]    
	...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    New SONEDE/STA Bill to pay    ${SONEDEButton}    ${ContractRadioBtn/SubscriptionRef}    
    ...    ${SuccessSONEDEContractNumberToPay}    Karim
    Run Keyword And Continue On Failure    Check Bill View    ${MyBillsTitleView}[SONEDEFR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillNumberID}
    Run Keyword And Continue On Failure    Check Bill Review Screen    ${BillReviewScreenTitle}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PayBillButton}
    Run Keyword And Continue On Failure    Check Selection Account View For Bill Payment    ${SelectAccountTitleView}[FR]    
    ...    ${SelectAccountDescriptionView}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CreditAccountForBills}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmTransferBtn}
    Run Keyword And Continue On Failure    Confirm With biometrics    ${ConfirmWithBiometrics}[FR]
    Run Keyword And Continue On Failure    Check Bill Payment Success Screen    ${BillSuccessDescription}    FR    
    ...    ${Company}[2]    ${BillSuccessTitle}[FR]
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Close All



STA Success Final Screen (French formatting - subscription ref)
	Run Keyword And Continue On Failure    Login    fr    FR    ${UserProducts}[username]   ${UserProducts}[password]    
	...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    New SONEDE/STA Bill to pay    ${STAButton}    ${CodeClientRadioBtn/PhoneNumber}    
    ...    ${SuccessSTAPhoneNumberToRecharge}    Karim
    Run Keyword And Continue On Failure    Check Bill View    ${MyBillsTitleView}[STAFR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillNumberID}
    Run Keyword And Continue On Failure    Check STA amount selection screen    ${SelectAmountViewTitle}[FR]    
    ...    ${SelectAmountViewDescription}[FR]    ${RechargeAmountTxt}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${InAppNextBtn}
    Run Keyword And Continue On Failure    Check Selection Account View For Bill Payment    ${SelectAccountTitleView}[STAFR]    
    ...    ${SelectAccountDescriptionView}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CreditAccountForBills}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmWithSms}
    Run Keyword And Continue On Failure    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Run Keyword And Continue On Failure    Check STA Recharge Success Screen    ${STARechargeSuccessScreenTitle}[FR]    
    ...    ${STARechargeSuccessScreenDescription}[FR]    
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

Check STA amount selection screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg3}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AmountWarningMessageID}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AmountDetailsAreaID}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DisplayedAmountID}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MinAmountToRechargeID}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MaxAmountToRechargeID}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${InAppNextBtn}    10s

Check Selection Account View For Bill Payment
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AccountSelectionContainerID}    10s

Check Bill Payment Success Screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    ${expected_message}=    Get From Dictionary    ${arg1}    ${arg2}
    ${SuccessMessage}=    Replace String    ${expected_message}    company    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg4}    30s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${SuccessMessage}    10s

Check STA Recharge Success Screen
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    30s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    10s


*** Variables ***
${SuccessSTEGBillToPay}    785800470
${SuccessSONEDEContractNumberToPay}    37298954
${SuccessSTAPhoneNumberToRecharge}    70951507