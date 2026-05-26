*** Settings ***
Documentation    Suite de tests : MUJRM-2523 — Configuration biométrique
...              [FIX v4]
...              - TC-002 : ajout de "Tap Fingerprint Button" avant la vérification du dialogue
...              - TC-004 : keyword "Verify Biometric Enrollment Dialog Elements" maintenant défini
...              - TC-005 : "Simulate Invalid Fingerprint" pour déclencher le message d'erreur
...              - TC-006 : "Simulate Invalid Fingerprint" + "Tap Retry Biometrics" (keyword ajouté)
Library          AppiumLibrary
Resource         ../../../../resources/AppVariables.robot
Resource         ../../../../resources/GlobalKeywords.robot
Resource         ../../../../resources/pages/Mujrm2523Page.robot

Suite Teardown   Run Keyword And Ignore Error    Close Application
Test Setup       Navigate To Biometrics Page
Test Teardown    Run Keyword If Test Failed    Capture Page Screenshot

*** Test Cases ***

TC-001 Flux nominal jusqu'à l'écran biométrique
    [Documentation]    Vérifie que le flux complet (login → passcode → biometrics)
    ...                aboutit à l'écran "Set my biometrics" avec ses trois éléments visibles.
    [Tags]             smoke
    Verify Biometrics Screen Is Displayed

TC-002 Enrolling biometrics should display authentication dialog elements
    [Documentation]    Vérifie qu'un clic sur le bouton "Enroll my Biometrics" affiche
    ...                le dialogue système biométrique (fond grisé + bouton Cancel).
    ...                FIX : ajout de "Tap Fingerprint Button" — le setup se termine sur
    ...                l'écran biométrique, pas sur le dialogue ouvert.
    [Tags]             biometrics    smoke
    Tap Fingerprint Button
    Verify Biometric Enrollment Dialog Is Visible

TC-003 Cancel biometric enrollment dialog should hide dialog elements
    [Documentation]    Vérifie que l'annulation du dialogue biométrique ferme le dialogue
    ...                et ramène à l'écran "Set my biometrics".
    [Tags]             biometrics    regression
    Tap Fingerprint Button
    Cancel Biometric Enrollment Dialog
    Page Should Not Show Element    ${LOC_BACKGROUND}        ${MEDIUM_TIMEOUT}
    Page Should Not Show Element    ${LOC_BUTTON_NEGATIVE}   ${MEDIUM_TIMEOUT}

TC-004 Biometric enrollment dialog should contain expected elements after opening
    [Documentation]    Vérifie la présence explicite des éléments attendus après ouverture
    ...                du dialogue (fond overlay + bouton Cancel système).
    [Tags]             biometrics    regression
    Tap Fingerprint Button
    Verify Biometric Enrollment Dialog Elements

TC-005 Affichage du message d'erreur sur biométrie incorrecte
    [Documentation]    Quand le dialogue biométrique est ouvert et qu'une empreinte
    ...                non reconnue est simulée (fingerId=99), l'app doit afficher
    ...                son message d'erreur (biometricErrorMessage).
    [Tags]             regression
    Tap Fingerprint Button
    Simulate Invalid Fingerprint
    Verify Biometric Error Message Is Displayed

TC-006 Retry après échec biométrique
    [Documentation]    L'utilisateur peut retenter après un échec biométrique :
    ...                  1. Dialogue ouvert → empreinte invalide → message d'erreur
    ...                  2. Tap Retry → retour à l'écran biométrique
    [Tags]             regression
    Tap Fingerprint Button
    Simulate Invalid Fingerprint
    Verify Biometric Error Message Is Displayed
    Tap Retry Biometrics
    Verify Biometrics Screen Is Displayed

TC-007 Pop-up biométrie non configurée — bouton Settings
    [Documentation]    Si la biométrie n'est pas configurée sur le device,
    ...                un tap sur "Enroll my Biometrics" affiche la pop-up
    ...                → clic Settings redirige vers les paramètres système.
    ...                PRÉREQUIS : exécuter sur un émulateur SANS empreinte enrôlée.
    [Tags]             regression
    Tap Fingerprint Button
    Verify Biometrics Not Configured Popup Is Displayed
    Tap Settings From Popup

TC-008 Pop-up biométrie non configurée — bouton Cancel
    [Documentation]    Si la biométrie n'est pas configurée sur le device,
    ...                un tap sur "Enroll my Biometrics" affiche la pop-up
    ...                → clic Cancel ferme la pop-up sans quitter l'écran.
    ...                PRÉREQUIS : exécuter sur un émulateur SANS empreinte enrôlée.
    [Tags]             regression
    Tap Fingerprint Button
    Verify Biometrics Not Configured Popup Is Displayed
    Dismiss Biometrics Popup
    Verify Biometrics Screen Is Displayed
