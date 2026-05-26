*** Settings ***
Documentation    Suite : MUJRM-2521 — Login to MyBIAT using Passcode
...              User  : TRANSFERS_USER_FULL_ACCESS (value02562@value.com.tn)
...              Flow  : Welcome → Login with PassCode → Enter PIN → Home screen
...
...              Note importante :
...                Le compteur de tentatives échouées est PERSISTANT
...                (SharedPreferences ou serveur). adb force-stop ne le reset pas.
...                → Les 3 tentatives sont regroupées dans un seul test (TC04).
...
...              Architecture session :
...                • Suite Setup    : 1 session Appium (noReset=True)
...                • Test Setup     : force-stop + Start Activity → Welcome screen
...                • Test Teardown  : force-stop
...                • Suite Teardown : Close Application
Library          AppiumLibrary
Resource        ../../../resources/AppVariables.robot
Resource       ../../../resources/GlobalKeywords.robot
Resource       ../../../resources/pages/AuthenticationPages/PasscodeLoginPage.robot
Resource       ../../../resources/testData/AuthenticationData.robot
Suite Setup      Open Appium Session For Passcode Login
Suite Teardown   Run Keyword And Ignore Error    Close Application
Test Setup       Reset App To Welcome Screen
Test Teardown    Kill App After Test

*** Test Cases ***

TC01 Open App And Display Welcome Screen
    [Documentation]    Vérifie que l'app démarre sur le Welcome screen :
    ...                • Titre "Welcome to MyBIAT"
    ...                • Sous-titre "Please use your biometric credentials to log in"
    ...                • Bouton "Login with PassCode" visible
    [Tags]    smoke    passcode    welcome
    Verify Welcome Screen Is Displayed

TC02 Click Login With PassCode And Display PIN Screen
    [Documentation]    Vérifie que le clic sur "Login with PassCode" affiche
    ...                l'écran de saisie PIN avec :
    ...                • Titre "Welcome to MyBIAT"
    ...                • Sous-titre "Please login to your account using your PassCode"
    ...                • PIN container (6 cases)
    ...                • Lien "Forgot PassCode?"
    [Tags]    smoke    passcode    screen
    Navigate To Passcode Screen
    Verify Passcode Screen Is Displayed

TC03 Login With Valid Passcode Redirects To Home Screen
    [Documentation]    Flow complet — TRANSFERS_USER_FULL_ACCESS :
    ...                1. Clic "Login with PassCode"
    ...                2. Vérification écran PIN
    ...                3. Saisie passcode valide via keycodes
    ...                4. Soumission via bouton ✓
    ...                5. Vérification Home screen (Dashboard / Accounts list / Transfers)
    ...                NB : un login réussi ici reset le compteur de tentatives côté serveur,
    ...                     ce qui garantit un état propre pour TC04.
    [Tags]    smoke    passcode    happy-path
    Navigate To Passcode Screen
    Verify Passcode Screen Is Displayed
    Enter Passcode      ${VALID_PASSCODE}
    Submit Passcode
    Verify User Is On Home Screen

TC04 Three Failed Attempts Show Progressive Dialogs And Redirect To Credentials
    [Documentation]    Flow complet de lockout après 3 tentatives échouées.
    ...                Les 3 tentatives DOIVENT être dans le même test car le
    ...                compteur d'échecs est persistant (non reset par adb force-stop).
    ...
    ...                1re tentative → Dialog "Please check your PassCode." + "(Maximum 2 attempts)"
    ...                2e tentative  → Dialog "Please check your PassCode." + "(Maximum 1 attempt)"
    ...                3e tentative  → Dialog "Authentification failed via PassCode"
    ...                                + redirection automatique vers écran credentials
    [Tags]    passcode    unhappy-path    lockout
    Navigate To Passcode Screen
    Verify Passcode Screen Is Displayed
    # --- 1re tentative échouée → "2 attempts" ---
    Submit Wrong Passcode    1
    Verify Dialog After First Failed Attempt
    Dismiss Error Dialog
    Wait Until Element Is Visible    ${LOC_PASSCODE_PIN_CONTAINER}    ${MEDIUM_TIMEOUT}
    # --- 2e tentative échouée → "1 attempt" ---
    Submit Wrong Passcode    2
    Verify Dialog After Second Failed Attempt
    Dismiss Error Dialog
    Wait Until Element Is Visible    ${LOC_PASSCODE_PIN_CONTAINER}    ${MEDIUM_TIMEOUT}
    # --- 3e tentative échouée → redirection ---
    Submit Wrong Passcode    3
    Verify Dialog After Third Failed Attempt
    Dismiss Error Dialog
    Verify Credentials Screen Is Displayed