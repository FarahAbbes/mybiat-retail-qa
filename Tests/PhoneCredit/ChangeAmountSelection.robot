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

#MUJRM-3301 : I want to be able to manually enter the recharge amount or select one of predefined options
TC_PHONE_CREDIT_AMOUNT_VALIDATION EN - All amount error cases and valid input
    [Documentation]    Tests all amount validation scenarios in one session:
    ...                below min, above max, decimal with ".", decimal with ",", valid 15 TND.
    [Tags]    error    amount_validation
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click    ${PaymentsSubmenuEN}
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Wait For Element Then Click    ${OrangeSubmenuBtn}

    # --- Saisie numéro de téléphone ---
    Input phone number (Digit by Digit)    ${OrangePhoneNumber}

    # --- 1. Below minimum ---
    Enter Custom Recharge Amount    3
    Check Amount Validation Error    ${ErrorMinAmountTxt}[EN]

    # --- 2. Above maximum ---
    Enter Custom Recharge Amount    250
    Check Amount Validation Error    ${ErrorMaxAmountTxt}[EN]

    # --- 3. Decimal with point ---
    Enter Custom Recharge Amount    2.5
    Check Amount Validation Error    ${ErrorDecimalAmountTxt}[EN]

    # --- 4. Decimal with comma ---
    Enter Custom Recharge Amount    2,5
    Check Amount Validation Error    ${ErrorDecimalAmountTxt}[EN]

    # --- 5. Valid amount 15 TND → no error, button enabled ---
    Enter Custom Recharge Amount    15
    Page Should Not Contain Text    ${ErrorMinAmountTxt}[EN]
    Page Should Not Contain Text    ${ErrorMaxAmountTxt}[EN]
    Page Should Not Contain Text    ${ErrorDecimalAmountTxt}[EN]
    Element Attribute Should Match    ${ConfirmTransferBtn}    enabled    true


#MUJRM-3302 : Frensh Formatting
TC_PHONE_CREDIT_AMOUNT_VALIDATION - All amount error cases and valid input_ Frensh formatting
    [Documentation]    Tests all amount validation scenarios in one session:
    ...                below min, above max, decimal with ".", decimal with ",", valid 15 TND.
    [Tags]    error    amount_validation
    Login Without Reset    fr    FR
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click    ${PaymentsSubmenuFR}
    Wait For Element Then Click    ${PhoneRechargeSubmenuBtn}
    Wait For Element Then Click    ${OrangeSubmenuBtn}

    # --- Saisie numéro de téléphone ---
    Input phone number (Digit by Digit)    ${OrangePhoneNumber}

    # --- 1. Below minimum ---
    Enter Custom Recharge Amount    3
    Check Amount Validation Error    ${ErrorMinAmountTxt}[FR]

    # --- 2. Above maximum ---
    Enter Custom Recharge Amount    250
    Check Amount Validation Error    ${ErrorMaxAmountTxt}[FR]

    # --- 3. Decimal with point ---
    Enter Custom Recharge Amount    2.5
    Check Amount Validation Error    ${ErrorDecimalAmountTxt}[FR]

    # --- 4. Decimal with comma ---
    Enter Custom Recharge Amount    2,5
    Check Amount Validation Error    ${ErrorDecimalAmountTxt}[FR]

    # --- 5. Valid amount 15 TND → no error, button enabled ---
    Enter Custom Recharge Amount    15
    Page Should Not Contain Text    ${ErrorMinAmountTxt}[FR]
    Page Should Not Contain Text    ${ErrorMaxAmountTxt}[FR]
    Page Should Not Contain Text    ${ErrorDecimalAmountTxt}[FR]
    Element Attribute Should Match    ${ConfirmTransferBtn}    enabled    true
