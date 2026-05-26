*** Settings ***
Documentation    Suite : MUJRM-2526 — Forgot PassCode
...              Flux : Welcome screen → Login with PassCode
...                     → Forgot PassCode dialog → Cancel / Confirm
Library          AppiumLibrary
Resource         ../../../../resources/AppVariables.robot
Resource         ../../../../resources/GlobalKeywords.robot
Resource         ../../../../resources/pages/Mujrm2526Page.robot

Suite Setup      Open RetailApp App
Suite Teardown   Run Keyword And Ignore Error    Close RetailApp App
Test Setup       Navigate To Mujrm2526 Page
Test Teardown    Mujrm2526 Test Teardown

*** Test Cases ***

TC01 Verify Welcome Screen Is Displayed
    [Documentation]    L'app s'ouvre sur le Welcome screen avec le titre,
    ...                le sous-titre et le bouton "Login with PassCode" visibles.
    Verify Welcome Screen Is Displayed

TC02 Click Login With PassCode And Verify PassCode Screen
    [Documentation]    Clic sur "Login with PassCode" → écran PassCode Login affiché
    ...                avec le pavé numérique et le lien "Forgot PassCode?".
    Navigate To PassCode Screen If Needed
    Verify PassCode Login Screen Is Displayed

TC03 Click Forgot PassCode And Verify Dialog
    [Documentation]    Depuis l'écran PassCode Login, clic sur "Forgot PassCode?" →
    ...                dialog affiché avec titre, message et boutons Cancel / Confirm.
    Navigate To PassCode Screen If Needed
    Click Forgot PassCode Link
    Verify Forgot PassCode Dialog Is Displayed

TC04 Cancel Closes Dialog And Returns To PassCode Screen
    [Documentation]    Clic "Cancel" dans le dialog → dialog fermé,
    ...                retour sur l'écran PassCode Login.
    Navigate To PassCode Screen If Needed
    Click Forgot PassCode Link
    Click Dialog Cancel
    Verify Dialog Is Closed And PassCode Screen Visible

TC05 Confirm Redirects To Login Screen
    [Documentation]    Clic "Confirm" dans le dialog → utilisateur redirigé
    ...                vers l'écran de connexion email / mot de passe.
    Navigate To PassCode Screen If Needed
    Click Forgot PassCode Link
    Click Dialog Confirm
    Verify Login Screen Is Displayed After Confirm
