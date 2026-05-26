*** Settings ***
Documentation    Suite : MUJRM-2526 — PassCode oublié
...              Flux : Écran Accueil → Se connecter via PassCode
...                     → Dialog PassCode oublié → Annuler / Confirmer
Library          AppiumLibrary
Resource         ${CURDIR}/../../../../resources/AppVariables.robot
Resource         ${CURDIR}/../../../../resources/GlobalKeywords.robot
Resource         ${CURDIR}/../../../../resources/pages/Mujrm2526Page.robot

Suite Setup      Open RetailApp App
Suite Teardown   Run Keyword And Ignore Error    Close RetailApp App
Test Setup       Naviguer Vers Page Mujrm2526
Test Teardown    Mujrm2526 Test Teardown

*** Test Cases ***

TC01 Vérifier Affichage Écran Accueil
    [Documentation]    L'app s'ouvre sur l'écran Accueil avec le titre "Bienvenue à MyBIAT",
    ...                le sous-titre et le bouton "Se connecter via PassCode" visibles.
    Verifier Ecran Accueil Affiche

TC02 Clic Se Connecter Via PassCode Et Vérifier Écran PassCode
    [Documentation]    Clic sur "Se connecter via PassCode" → écran Connexion PassCode affiché
    ...                avec le pavé numérique et le lien "PassCode oublié ?".
    Naviguer Vers Ecran PassCode Si Necessaire
    Verifier Ecran Connexion PassCode Affiche

TC03 Clic PassCode Oublié Et Vérifier Dialog
    [Documentation]    Depuis l'écran Connexion PassCode, clic sur "PassCode oublié ?" →
    ...                dialog affiché avec titre, message et boutons Annuler / Confirmer.
    Naviguer Vers Ecran PassCode Si Necessaire
    Cliquer Lien PassCode Oublie
    Verifier Dialog PassCode Oublie Affiche

TC04 Annuler Ferme Le Dialog Et Retour Écran PassCode
    [Documentation]    Clic "Annuler" dans le dialog → dialog fermé,
    ...                retour sur l'écran Connexion PassCode.
    Naviguer Vers Ecran PassCode Si Necessaire
    Cliquer Lien PassCode Oublie
    Cliquer Annuler Dans Dialog
    Verifier Dialog Ferme Et Ecran PassCode Visible

TC05 Confirmer Redirige Vers Écran Connexion
    [Documentation]    Clic "Confirmer" dans le dialog → utilisateur redirigé
    ...                vers l'écran de connexion email / mot de passe.
    Naviguer Vers Ecran PassCode Si Necessaire
    Cliquer Lien PassCode Oublie
    Cliquer Confirmer Dans Dialog
    Verifier Ecran Connexion Affiche Apres Confirmation
