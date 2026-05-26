*** Settings ***
Documentation    Suite : MUJRM-2527 — Échec authentification PassCode (3 tentatives)
...              Flux : Welcome → Login with PassCode → 3x mauvais PassCode
...                     → Popup 2 restantes → Popup 1 restante → Popup échec → Login email
Library          AppiumLibrary
Resource         ${CURDIR}/../../../../resources/AppVariables.robot
Resource         ${CURDIR}/../../../../resources/GlobalKeywords.robot
Resource         ${CURDIR}/../../../../resources/pages/Mujrm2527Page.robot

Suite Setup      Open RetailApp App
Suite Teardown   Run Keyword And Ignore Error    Close RetailApp App
Test Setup       Naviguer Vers Page Mujrm2527
Test Teardown    Mujrm2527 Test Teardown

*** Test Cases ***

TC01 Vérifier Affichage Écran Accueil
    [Documentation]    L'app s'ouvre sur le Welcome screen avec le bouton
    ...                "Login with PassCode" visible.
    Verifier Ecran Accueil Affiche

TC02 Clic Login With PassCode Et Vérifier Écran PassCode
    [Documentation]    Clic sur "Login with PassCode" → écran PassCode affiché
    ...                avec le pavé numérique.
    Naviguer Vers Ecran PassCode Si Necessaire
    Verifier Ecran PassCode Affiche

TC03 Premier Mauvais PassCode Affiche Popup 2 Tentatives
    [Documentation]    Saisie d'un 1er mauvais PassCode →
    ...                Popup "Please check your PassCode. (Maximum 2 attempts)" affiché.
    Naviguer Vers Ecran PassCode Si Necessaire
    Saisir Mauvais PassCode
    Verifier Popup 2 Tentatives Restantes
    Cliquer OK Popup

TC04 Deuxieme Mauvais PassCode Affiche Popup 1 Tentative
    [Documentation]    Saisie d'un 2ème mauvais PassCode →
    ...                Popup "Please check your PassCode. (Maximum 1 attempt)" affiché.
    ...                RESET préalable : repart de 0 tentative pour être indépendant de TC03.

    Saisir Mauvais PassCode
    Verifier Popup 1 Tentative Restante
    Cliquer OK Popup

TC05 Troisieme Mauvais PassCode Affiche Echec Et Redirige Login Email
    [Documentation]    Saisie d'un 3ème mauvais PassCode →
    ...                Popup "Authentification failed via PassCode /
    ...                To continue, please try to login with your username and password."
    ...                Clic OK → redirigé vers l'écran Login email/password.
    ...                RESET préalable : repart de 0 tentative pour être indépendant de TC04.

    Saisir Mauvais PassCode
    Verifier Popup Echec Authentification
    Cliquer OK Popup
    Verifier Ecran Login Email Affiche