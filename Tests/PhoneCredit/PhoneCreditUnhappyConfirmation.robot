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
Passcode Confirmation Unhappy Flow Phone Recharge
    Login Without Reset    en    EN
    #Select Workspace    Mr Sofiene DINGUIR
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click    ${PaymentsSubmenuEN}
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Wait For Element Then Click    ${OrangeSubmenuBtn}
    Input phone number (Digit by Digit)    ${OrangePhoneNumber}
    Wait For Element Then Click    ${10TNDRadioBtn}
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Choose Phone Recharge Account    ${ChooseAccountForPhoneRechargeTitle}[EN]
    ...    ${ChooseAccountForPhoneRechargeDescription}[EN]    ${UserProductsCreditAccount}
    Check Phone Recharge Review Screen    ${RechargeDetailsTitle}[EN]
    ...    ${ChoosenAccountTxt}[EN]    ${ConfirmWithSms}
    Check Incorrect OTP Error    ${ValidationWithOTPTitle}[EN]
    ...    ${ValidationWithOTPDescription}[EN]    ${SubmitSMSOTPForTransfer}    ${IncorrectOTPErrorTitle}[EN]
    ...    ${IncorrectOTPErrorMessage}[EN]
    Repeat Incorrect OTP Until Expiration    ${ResendOTPTxt}[EN]    ${SubmitSMSOTPForTransfer}
    Check Expired OTP Error    ${ExpiredOTPErrorTitle}[EN]    ${ExpiredOTPErrorMessage}[EN]




Passcode Confirmation Unhappy Flow Phone Recharge - French formatting
    Login Without Reset    fr    FR
    #Select Workspace    Mr Sofiene DINGUIR
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click    ${PaymentsSubmenuFR}
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Wait For Element Then Click    ${OrangeSubmenuBtn}
    Input phone number (Digit by Digit)    ${OrangePhoneNumber}
    Wait For Element Then Click    ${10TNDRadioBtn}
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Choose Phone Recharge Account    ${ChooseAccountForPhoneRechargeTitle}[FR]
    ...    ${ChooseAccountForPhoneRechargeDescription}[FR]    ${UserProductsCreditAccount}
    Check Phone Recharge Review Screen    ${RechargeDetailsTitle}[FR]
    ...    ${ChoosenAccountTxt}[FR]    ${ConfirmWithSms}
    Check Incorrect OTP Error    ${ValidationWithOTPTitle}[FR]
    ...    ${ValidationWithOTPDescription}[FR]    ${SubmitSMSOTPForTransfer}    ${IncorrectOTPErrorTitle}[FR]
    ...    ${IncorrectOTPErrorMessage}[FR]
    Repeat Incorrect OTP Until Expiration    ${ResendOTPTxt}[FR]    ${SubmitSMSOTPForTransfer}
    Check Expired OTP Error    ${ExpiredOTPErrorTitle}[FR]    ${ExpiredOTPErrorMessage}[FR]