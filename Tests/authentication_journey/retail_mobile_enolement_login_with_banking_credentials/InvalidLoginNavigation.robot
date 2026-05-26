# Tests/suites/authentication_journey/retail_mobile_enolement_login_with_banking_credentials/mujrm_2512/InvalidLoginNavigation.robot
*** Settings ***
Documentation    Suite : MUJRM-2512 — I want to see an error message when typing wrong credentials
Library    AppiumLibrary
Resource    ../../../resources/AppVariables.robot
Resource    ../../../resources/GlobalKeywords.robot
Resource    ../../../resources/pages/InvalidLoginPage.robot
Resource    ../../../resources/pages/LoginPage.robot

Suite Setup      Relaunch App To Start Screen
Suite Teardown   Run Keyword And Ignore Error    Close RetailApp App
Test Setup       Navigate To Login Page
Test Teardown    Run Keyword If Test Failed    Run Keyword And Ignore Error    Capture Page Screenshot

*** Test Cases ***
TC01_Login_With_Invalid_Email_And_Valid_Password_Should_Display_Error
    [Documentation]    Vérifie qu'un email invalide avec un mot de passe valide déclenche un message d'erreur.
    Login With Invalid Credentials Should Show Error    ${INVALID_EMAIL}    ${VALID_PASSWORD}

TC02_Login_With_Valid_Email_And_Invalid_Password_Should_Display_Error
    [Documentation]    Vérifie qu'un mot de passe invalide avec un email valide déclenche un message d'erreur.
    Login With Invalid Credentials Should Show Error    ${VALID_EMAIL}    ${WRONG_PASSWORD}

TC03_Login_With_Both_Invalid_Credentials_Should_Display_Error
    [Documentation]    Vérifie que deux identifiants invalides déclenchent le message d'erreur.
    Login With Invalid Credentials Should Show Error    ${INVALID_EMAIL}    ${WRONG_PASSWORD}

TC04_Login_With_Empty_Email_And_Invalid_Password_Should_Disable_Button
    [Documentation]    Vérifie que le bouton est désactivé quand l'email est vide.
    Login With Empty Field Should Disable Button    ${EMPTY}    ${WRONG_PASSWORD}

TC05_Login_With_Invalid_Email_And_Empty_Password_Should_Disable_Button
    [Documentation]    Vérifie que le bouton est désactivé quand le mot de passe est vide.
    Login With Empty Field Should Disable Button    ${INVALID_EMAIL}    ${EMPTY}
TC06_Login_With_Trimmed_Invalid_Email_Should_Display_Error
    [Documentation]    Vérifie qu'un email invalide contenant des espaces autour déclenche le message d'erreur.
    Login With Invalid Credentials Should Show Error    ${INVALID_EMAIL_WITH_SPACES}    ${WRONG_PASSWORD}
TC07 Lock Account After Three Invalid Attempts
    Login With Invalid Credentials Until Lock    ${INVALID_EMAIL}    ${WRONG_PASSWORD}
    Verify Account Locked Message
