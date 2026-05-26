*** Settings ***
Documentation    Suite : MUJRM-2511 — I want to add my banking credentials when choosing to login for the first time
Library          AppiumLibrary
Resource         ../../../resources/AppVariables.robot
Resource         ../../../resources/GlobalKeywords.robot
Resource         ../../../resources/pages/LoginPage.robot
Suite Setup      Relaunch App To Start Screen
Suite Teardown   Run Keyword And Ignore Error    Close RetailApp App
Test Setup       Navigate To Login Page
Test Teardown    Run Keyword If Test Failed    Run Keyword And Ignore Error    Capture Page Screenshot

*** Test Cases ***

TC01 Open Login Screen From Start Page
    [Documentation]    Arrive sur l'écran de login.
    Navigate To Login Page


TC02 Display Login Screen Main Elements
    [Documentation]    Vérifie la présence des éléments principaux de l'écran de connexion.
    Verify Login Screen Is Displayed

TC04 Enter Banking Credentials On Login Screen
    [Documentation]    Vérifie que l'utilisateur peut saisir ses identifiants bancaires sur l'écran de connexion.
    Input Banking Credentials    ${VALID_EMAIL}    ${VALID_PASSWORD}
    ${username_value}=    Get Text    ${LOC_INPUT_USERNAMETIL}
    Should Contain    ${username_value}    ${VALID_EMAIL}

TC05 Toggle Password Visibility
    [Documentation]    Vérifie que le bouton afficher/masquer le mot de passe est interactif.
    Input Banking Credentials    ${VALID_EMAIL}    ${VALID_PASSWORD}
    Toggle Password Visibility
    Wait Until Element Is Visible    ${LOC_INPUT_PASSWORDTIL}    ${LONG_TIMEOUT}

TC06 Open Forgot Password Journey
    [Documentation]    Vérifie que le lien mot de passe oublié ouvre un nouvel écran.
    Open Forgot Password Journey

TC07 Open Subscribe Journey
    [Documentation]    Vérifie que le second CTA redirige vers le parcours d'inscription.
    Open Subscribe Journey

TC08 Submit Login With Empty Fields
    [Documentation]    Vérifie que la validation est bloquée lorsque les champs sont vides.
    Submit Login
    Verify Login Action Is Blocked