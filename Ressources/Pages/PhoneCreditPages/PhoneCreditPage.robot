*** Settings ***
Library     AppiumLibrary
Library     String
Library     Collections
Library     OperatingSystem
Resource    ../../AppVariables.robot
Resource    ../../AppRessources.robot
Resource    ../../GlobalKeywords.robot
Resource    PhoneCreditLocators.robot

*** Keywords ***


Check My Payment Submenu Elements
    Wait Until Page Contains Element    ${BillsSubmenuBtn}
    Wait Until Page Contains Element    ${PhoneRechargeSubmenuBtn}


Check My Payment Submenu Texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
    Page Should Contain Text    ${arg1}
    Page Should Contain Text    ${arg2}
    Page Should Contain Text    ${arg3}
    Page Should Contain Text    ${arg4}
    Page Should Contain Text    ${arg5}



Check Phone recharge submenu elements
    [Arguments]    ${arg1}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains Element    ${OrangeSubmenuBtn}
    Wait Until Page Contains Element    ${OrangeSubmenuLogo}
    Wait Until Page Contains Element    ${OrangeSubmenuTitle}

Check Orange submenus texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Wait Until Page Contains    ${arg1}    timeout=10s
    Wait Until Page Contains    ${arg2}    timeout=10s
    Wait Until Page Contains    ${arg3}    timeout=10s
    Wait Until Page Contains    ${arg4}    timeout=10s
    # ✅ Vérifier la présence des boutons par locator, pas par texte
    Wait Until Page Contains Element    ${5TNDRadioBtn}     timeout=10s
    Wait Until Page Contains Element    ${10TNDRadioBtn}    timeout=10s
    Wait Until Page Contains    ${TransferDescriptionTxt}   timeout=10s
Check Orange submenus elements
    Wait Until Page Contains Element    ${PhoneNumberField}
    Wait Until Page Contains Element    ${5TNDRadioBtn}
    Wait Until Page Contains Element    ${10TNDRadioBtn}
    Wait Until Page Contains Element    ${20TNDRadioBtn}
    Wait Until Page Contains Element    ${50TNDRadioBtn}
    Wait Until Page Contains Element    ${TransferDescriptionFieldID}
    Wait Until Page Contains Element    ${ConfirmTransferBtn}

Check Amount Radio Buttons states
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Sleep    2
    Element Attribute Should Match    ${5TNDRadioBtn}     selected    ${arg1}
    Element Attribute Should Match    ${10TNDRadioBtn}    selected    ${arg2}
    Element Attribute Should Match    ${20TNDRadioBtn}    selected    ${arg3}
    Element Attribute Should Match    ${50TNDRadioBtn}    selected    ${arg4}

Check Phone Recharge Reject Screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    ${expected_message}=    Get From Dictionary    ${arg1}    ${arg2}
    ${RejectReason}=    Replace String    ${expected_message}    operator    ${arg3}
    #${RejectReason}=    Replace String    ${arg1}    operator    ${arg3}     ${arg1}=${RejectDescription}[EN]/[FR] : Amelioration
    Wait Until Page Contains    ${arg4}    30s
    Wait Until Page Contains    ${RejectReason}    10s
    Wait Until Page Contains Element     ${ConfirmedClaimOKBtn}


Orange View check
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Check Orange Submenus Elements
    Check Orange submenus texts    ${arg1}    ${arg2}    ${arg3}    ${arg4}

    # ✅ Initial state: nothing selected
    Check Amount Radio Buttons states    ${False}    ${False}    ${False}    ${False}

    # ✅ Click 5 TND → only 5 selected
    Wait For Element Then Click    ${5TNDRadioBtn}
    Check Amount Radio Buttons states    ${True}    ${False}    ${False}    ${False}

    # ✅ Click 10 TND → only 10 selected
    Wait For Element Then Click    ${10TNDRadioBtn}
    Check Amount Radio Buttons states    ${False}    ${True}    ${False}    ${False}

    # ✅ Click 20 TND → only 20 selected
    Wait For Element Then Click    ${20TNDRadioBtn}
    Check Amount Radio Buttons states    ${False}    ${False}    ${True}    ${False}



Choose Phone Recharge Account
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Wait For Element Then Click    ${arg3}


Check Phone Recharge Success Screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    ${expected_message}=    Get From Dictionary    ${arg1}    ${arg2}
    ${SuccessMessage}=    Replace String    ${expected_message}    operator    ${arg3}
    Wait Until Page Contains    ${arg4}    30s
    Wait Until Page Contains    ${SuccessMessage}    10s
    Wait Until Page Contains Element     ${ConfirmedClaimOKBtn}


Download Phone Recharge Receipt PopUp
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Wait Until Page Contains    ${arg1}
    Wait Until Page Contains    ${arg2}
    Wait For Element Then Click    ${arg3}
    ${AllowPermission}=  Run Keyword And Return Status    Wait Until Page Contains Element    ${AllowDownloadTransfer}    10S
    Run Keyword If    ${AllowPermission}    Click Element    ${AllowDownloadTransfer}

Check Phone Recharge Review Screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains Element    ${ChoosenAccountLabel}
    Wait Until Page Contains Element    ${RechargeDetailsLabel}
    Wait Until Page Contains Element    ${ConfirmTransferBtn}
    Wait Until Page Contains Element    ${ConfirmWithSms}
    Wait For Element Then Click    ${arg3}

Enter Custom Recharge Amount
    [Arguments]    ${amount}
    Wait For Element Then Click    ${AmountInputField}
    # Clear
    FOR    ${i}    IN RANGE    10
        Press Keycode    67
    END
    # Input Text fonctionne sur EditText pour tous les cas (chiffres ET décimales)
    Input Text    ${AmountInputField}    ${amount}

Check Amount Validation Error
    [Documentation]    Verifies the error message is shown and the Confirm button is disabled.
    [Arguments]    ${expected_error_msg}
    Wait Until Page Contains    ${expected_error_msg}    timeout=10s
    Element Attribute Should Match    ${ConfirmTransferBtn}    enabled    false


Navigate To Orange Recharge View
    [Documentation]    Shared navigation helper: logs in, navigates to Orange recharge form.
    [Arguments]    ${lang}    ${locale}    ${payments_btn}    ${phone_recharge_title}
    Login Without Reset    ${lang}    ${locale}
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click    ${payments_btn}
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Check Phone recharge submenu elements    ${phone_recharge_title}
    Wait For Element Then Click    ${OrangeSubmenuBtn}
    Wait Until Page Contains Element    ${AmountInputField}

