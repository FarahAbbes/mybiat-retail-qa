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
#MUJRM-2858 : I want to see the final screens
#MUJRM-2859 : I want to download the recharge receipt
#MUJRM-2857 : I want to validate the transfer with biometrics or SMS OTP successfully
Phone Recharge Happy Flow And Receipt Download (Confirm with SMS OTP)
    Login Without Reset    en    US
    Select Workspace    Mr Sofiene DINGUIR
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
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Check Phone Recharge Success Screen    ${SuccessDescription}    EN
    ...    ${Operator}[1]    ${FinalScreenStatusTitle}[SuccessEN]
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Phone Recharge Receipt PopUp    ${DownloadPhoneRechargeReceiptTitle}[EN]
    ...    ${DownloadPhoneRechargeReceiptMessage}[EN]    ${ConfirmBtn}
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
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Check Phone Recharge Success Screen    ${SuccessDescription}    EN
    ...    ${Operator}[1]    ${FinalScreenStatusTitle}[SuccessEN]
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Phone Recharge Receipt PopUp    ${DownloadPhoneRechargeReceiptTitle}[EN]
    ...    ${DownloadPhoneRechargeReceiptMessage}[EN]    ${CancelBtn}
    Wait Until Page Contains Element    ${More}



Phone Recharge Happy Flow And Receipt Download (Confirm with SMS OTP- French formatting)
    Login Without Reset    fr    FR
    Select Workspace    Mr Sofiene DINGUIR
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
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Check Phone Recharge Success Screen    ${SuccessDescription}    FR
    ...    ${Operator}[1]    ${FinalScreenStatusTitle}[SuccessFR]
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Phone Recharge Receipt PopUp    ${DownloadPhoneRechargeReceiptTitle}[FR]
    ...    ${DownloadPhoneRechargeReceiptMessage}[FR]    ${ConfirmBtn}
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
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Check Phone Recharge Success Screen    ${SuccessDescription}    FR
    ...    ${Operator}[1]    ${FinalScreenStatusTitle}[SuccessFR]
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Phone Recharge Receipt PopUp    ${DownloadPhoneRechargeReceiptTitle}[FR]
    ...    ${DownloadPhoneRechargeReceiptMessage}[FR]    ${CancelBtn}
    Wait Until Page Contains Element    ${More}


Phone Recharge Happy Flow And Receipt Download (Confirm With Biometrics)
    Login Without Reset    en    EN
    Select Workspace    Mr Sofiene DINGUIR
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
    ...    ${ChoosenAccountTxt}[EN]    ${ConfirmTransferBtn}
    Confirm With biometrics    ${ConfirmWithBiometrics}[EN]
    Check Phone Recharge Success Screen    ${SuccessDescription}    EN
    ...    ${Operator}[1]    ${FinalScreenStatusTitle}[SuccessEN]
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Phone Recharge Receipt PopUp    ${DownloadPhoneRechargeReceiptTitle}[EN]
    ...    ${DownloadPhoneRechargeReceiptMessage}[EN]    ${ConfirmBtn}
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Phone Recharge Receipt PopUp    ${DownloadPhoneRechargeReceiptTitle}[EN]
    ...    ${DownloadPhoneRechargeReceiptMessage}[EN]    ${ConfirmBtn}
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click    ${PaymentsSubmenuEN}
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Wait For Element Then Click    ${OrangeSubmenuBtn}
    Input phone number (Digit by Digit)    ${OrangePhoneNumber}
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Choose Phone Recharge Account    ${ChooseAccountForPhoneRechargeTitle}[EN]
    ...    ${ChooseAccountForPhoneRechargeDescription}[EN]    ${UserProductsCreditAccount}
    Check Phone Recharge Review Screen    ${RechargeDetailsTitle}[EN]
    ...    ${ChoosenAccountTxt}[EN]    ${ConfirmTransferBtn}
    Confirm With biometrics    ${ConfirmWithBiometrics}[EN]
    Check Phone Recharge Success Screen    ${SuccessDescription}    EN
    ...    ${Operator}[1]    ${FinalScreenStatusTitle}[SuccessEN]
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Phone Recharge Receipt PopUp    ${DownloadPhoneRechargeReceiptTitle}[EN]
    ...    ${DownloadPhoneRechargeReceiptMessage}[EN]    ${CancelBtn}
    Wait Until Page Contains Element    ${More}



Phone Recharge Happy Flow And Receipt Download (Confirm With Biometrics - French formatting)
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
    ...    ${ChoosenAccountTxt}[FR]    ${ConfirmTransferBtn}
    Confirm With biometrics    ${ConfirmWithBiometrics}[FR]
    Check Phone Recharge Success Screen    ${SuccessDescription}    FR
    ...    ${Operator}[1]    ${FinalScreenStatusTitle}[SuccessFR]
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Phone Recharge Receipt PopUp    ${DownloadPhoneRechargeReceiptTitle}[FR]
    ...    ${DownloadPhoneRechargeReceiptMessage}[FR]    ${ConfirmBtn}
    #Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    #Download Phone Recharge Receipt PopUp    ${DownloadPhoneRechargeReceiptTitle}[FR]
    #...    ${DownloadPhoneRechargeReceiptMessage}[FR]    ${ConfirmBtn}
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click    ${PaymentsSubmenuFR}
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Wait For Element Then Click    ${OrangeSubmenuBtn}
    Input phone number (Digit by Digit)    ${OrangePhoneNumber}
    Wait For Element Then Click        ${10TNDRadioBtn}
    Wait For Element Then Click        ${ConfirmTransferBtn}
    Choose Phone Recharge Account      ${ChooseAccountForPhoneRechargeTitle}[FR]
    ...    ${ChooseAccountForPhoneRechargeDescription}[FR]    ${UserProductsCreditAccount}
    Check Phone Recharge Review Screen    ${RechargeDetailsTitle}[FR]
    ...    ${ChoosenAccountTxt}[FR]    ${ConfirmTransferBtn}
    Confirm With biometrics    ${ConfirmWithBiometrics}[FR]
    Check Phone Recharge Success Screen    ${SuccessDescription}    FR
    ...    ${Operator}[1]    ${FinalScreenStatusTitle}[SuccessFR]
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Download Phone Recharge Receipt PopUp    ${DownloadPhoneRechargeReceiptTitle}[FR]
    ...    ${DownloadPhoneRechargeReceiptMessage}[FR]    ${CancelBtn}
    Wait Until Page Contains Element    ${More}
