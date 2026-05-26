*** Settings ***
Documentation    Suite FR : MUJRM-2527 — Échec authentification PassCode (3 tentatives)
...              Interface en FRANÇAIS — MyBIAT app
...              Flux : Accueil → Se connecter via PassCode → 3x mauvais PassCode
...                     → Popup 2 restantes → Popup 1 restante → Popup échec → Login email
Library          AppiumLibrary
Resource         ${CURDIR}/../../../../resources/AppVariables.robot
Resource         ${CURDIR}/../../../../resources/GlobalKeywords.robot
Resource         ${CURDIR}/../../../../resources/pages/Mujrm2527Page.robot

# ── Active la langue française pour tous les Tests de cette suite ────────────
Variables        &{OVERRIDING_VARS}    LANG=FR

Suite Setup      Open RetailApp App
Suite Teardown   Run Keyword And Ignore Error    Close RetailApp App
Test Setup       Naviguer Vers Page Mujrm2527
Test Teardown    Mujrm2527 Test Teardown

*** Variables ***
# Surcharge de la langue déclarée dans le Page Object
${LANG}    FR

*** Test Cases ***

TC01 FR Vérifier Affichage Écran Accueil
    [Documentation]    L'app s'ouvre sur l'écran d'accueil avec le bouton
    ...                "Se connecter via PassCode" visible (FR).
    Verifier Ecran Accueil Affiche

TC02 FR Clic Se Connecter Via PassCode Et Vérifier Écran PassCode
    [Documentation]    Clic sur "Se connecter via PassCode" →
    ...                écran PassCode affiché avec le pavé numérique.
    Naviguer Vers Ecran PassCode Si Necessaire
    Verifier Ecran PassCode Affiche

TC03 FR Premier Mauvais PassCode Affiche Popup 2 Tentatives
    [Documentation]    1er mauvais PassCode →
    ...                Popup "Veuillez vérifier votre PassCode.
    ...                Vous disposez de 2 tentatives restantes" affiché.
    Naviguer Vers Ecran PassCode Si Necessaire
    Saisir Mauvais PassCode
    Verifier Popup 2 Tentatives Restantes
    Cliquer OK Popup

TC04 FR Deuxieme Mauvais PassCode Affiche Popup 1 Tentative
    [Documentation]    2ème mauvais PassCode →
    ...                Popup "Vous disposez d'une seule tentative restante" affiché.
    Saisir Mauvais PassCode
    Verifier Popup 1 Tentative Restante
    Cliquer OK Popup

TC05 FR Troisieme Mauvais PassCode Affiche Echec Et Redirige Login Email
    [Documentation]    3ème mauvais PassCode →
    ...                Popup "Authentification échouée via PassCode /
    ...                Pour continuer, veuillez vous connecter avec votre
    ...                nom d'utilisateur et votre mot de passe."
    ...                Clic OK → redirigé vers l'écran Login email/password.
    Saisir Mauvais PassCode
    Verifier Popup Echec Authentification
    Cliquer OK Popup
    Verifier Ecran Login Email Affiche