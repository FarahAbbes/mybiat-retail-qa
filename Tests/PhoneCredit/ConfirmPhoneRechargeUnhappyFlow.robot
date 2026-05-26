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
Phone Recharge Unhappy flow
    #MUJRM-2842 : Able to select an account in phone recharge
    #MUJRM-2843 : Able to see the review screen
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click    ${PaymentsSubmenuEN}
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Wait For Element Then Click    ${OrangeSubmenuBtn}
    Input phone number (Digit by Digit)    ${IncorrectOrangePhoneNumber}
    Wait For Element Then Click    ${10TNDRadioBtn}
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Choose Phone Recharge Account    ${ChooseAccountForPhoneRechargeTitle}[EN]
    ...    ${ChooseAccountForPhoneRechargeDescription}[EN]    ${UserProductsCreditAccount}
    Check Phone Recharge Review Screen    ${RechargeDetailsTitle}[EN]
    ...    ${ChoosenAccountTxt}[EN]    ${ConfirmWithSms}
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Check Phone Recharge Reject Screen    ${TechnicalRejectDescription}    EN
    ...    ${Operator}[1]    ${FinalScreenStatusTitle}[RejectEN]
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click    ${PaymentsSubmenuEN}
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Wait For Element Then Click    ${OoredooSubmenuBtn}
    Input phone number (Digit by Digit)    ${OrangePhoneNumber}
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Choose Phone Recharge Account    ${ChooseAccountForPhoneRechargeTitle}[EN]
    ...    ${ChooseAccountForPhoneRechargeDescription}[EN]    ${UserProductsDebitAccount}
    Check Phone Recharge Review Screen    ${RechargeDetailsTitle}[EN]
    ...    ${ChoosenAccountTxt}[EN]    ${ConfirmWithSms}
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Check Phone Recharge Reject Screen    ${RejectDescription}    EN
    ...    ${Operator}[2]    ${FinalScreenStatusTitle}[RejectEN]


Phone Recharge Unhappy flow - French formatting
    #MUJRM-2844 : Frensh Formatting of : MUJRM-2842 & MUJRM-2843
    Login Without Reset    fr    FR
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click    ${PaymentsSubmenuFR}
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Wait For Element Then Click    ${OrangeSubmenuBtn}
    Input phone number (Digit by Digit)    ${IncorrectOrangePhoneNumber}
    Wait For Element Then Click    ${20TNDRadioBtn}
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Choose Phone Recharge Account    ${ChooseAccountForPhoneRechargeTitle}[FR]
    ...    ${ChooseAccountForPhoneRechargeDescription}[FR]    ${UserProductsCreditAccount}
    Check Phone Recharge Review Screen    ${RechargeDetailsTitle}[FR]
    ...    ${ChoosenAccountTxt}[FR]    ${ConfirmWithSms}
    Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    #Check Phone Recharge Reject Screen    ${TechnicalRejectDescription}    FR
    #...    ${Operator}[1]    ${FinalScreenStatusTitle}[RejectFR]
    #Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    #Access To Submenu From Bottom Toolbar    ${More}
    #Wait For Element Then Click    ${MyPaymentsSubmenu}
    #Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    #Wait For Element Then Click    ${OoredooSubmenuBtn}
    #Input phone number (Digit by Digit)    ${OrangePhoneNumber}
    #Wait For Element Then Click    ${ConfirmTransferBtn}
    #Choose Phone Recharge Account    ${ChooseAccountForPhoneRechargeTitle}[FR]
    #...    ${ChooseAccountForPhoneRechargeDescription}[FR]    ${UserProductsDebitAccount}
    #Check Phone Recharge Review Screen    ${RechargeDetailsTitle}[FR]
    #...    ${ChoosenAccountTxt}[FR]    ${ConfirmWithSms}
    #Confirm with SMS OTP    ${HardcodedOTP}    ${SubmitSMSOTPForTransfer}
    Check Phone Recharge Reject Screen    ${RejectDescription}    FR
    ...    ${Operator}[1]    ${FinalScreenStatusTitle}[RejectFR]

