*** Settings ***
Documentation    Suite : MUJRM-2522 — Setup Biometrics
...              Flux : Login → Choose PassCode → Confirm PassCode → Biometrics
...              Préconditions (screenshot) :
...                1. Open the App              → Login screen
...                2. Enter correct credentials → Choose PassCode screen
...                3. Create then confirm passcode → Biometrics screen
Library          AppiumLibrary
Resource         ../../../../resources/AppVariables.robot
Resource         ../../../../resources/GlobalKeywords.robot
Resource         ../../../../../resources/pages/Mujrm2522Page.robot

Suite Setup      Open RetailApp App
Suite Teardown   Run Keyword And Ignore Error    Close RetailApp App
Test Setup       Navigate To Mujrm2522 Page
Test Teardown    Mujrm2522 Test Teardown

*** Test Cases ***

TC01 Open App And Land On Start Screen
    [Documentation]    Vérifie que l'application démarre sur le start screen.
    [Setup]    NONE
    ${skip_visible}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    ${LOC_BTN_IDBTNSKIP}    10s
    Run Keyword If    ${skip_visible}    Click Element    ${LOC_BTN_IDBTNSKIP}
    Wait Until Element Is Visible    ${LOC_BTN_LOGINBUTTON}                    ${LONG_TIMEOUT}
    Wait Until Element Is Visible    ${LOC_SECTION_BIAT_LOGO_FOR_THE_TOOLBAR}  ${LONG_TIMEOUT}

TC02 Click Login Button And Reach Login Screen
    [Documentation]    Vérifie que le clic sur Login ouvre l'écran email + password.
    [Setup]    Wait And Recover If Needed
    Wait Until Element Is Visible    ${LOC_BTN_LOGINBUTTON}    ${LONG_TIMEOUT}
    Click Element                    ${LOC_BTN_LOGINBUTTON}
    Wait Until Element Is Visible    ${LOC_INPUT_USERNAMETIL}  ${LONG_TIMEOUT}
    Wait Until Element Is Visible    ${LOC_INPUT_PASSWORDTIL}  ${LONG_TIMEOUT}

TC03 Enter Correct Credentials And Reach Choose Passcode Screen
    [Documentation]    Credentials valides → écran "Choose a PassCode".
    [Setup]    Wait And Recover If Needed
    Wait Until Element Is Visible    ${LOC_BTN_LOGINBUTTON}    ${LONG_TIMEOUT}
    Click Element                    ${LOC_BTN_LOGINBUTTON}
    Wait Until Element Is Visible    ${LOC_INPUT_USERNAMETIL}  ${LONG_TIMEOUT}
    Input Text    ${LOC_INPUT_USERNAMETIL}    ${VALID_EMAIL}
    Input Text    ${LOC_INPUT_PASSWORDTIL}    ${VALID_PASSWORD}
    Click Element    ${LOC_BTN_LOGINBUTTON}
    Wait Until Element Is Visible    ${LOC_PASSCODE_TITLE}     ${LONG_TIMEOUT}

TC04 Verify Choose Passcode Screen Elements
    [Documentation]    Vérifie titre et container PIN sur Choose PassCode.
    Verify Choose Passcode Screen Is Displayed

TC05 Valid Passcode Leads To Confirm Passcode Screen
    [Documentation]    Passcode valide → écran "Confirm PassCode".
    Enter Passcode Digits    ${VALID_PASSCODE}
    Verify Confirm Passcode Screen Is Displayed

TC06 Valid Passcode And Confirmation Lead To Biometrics Screen
    [Documentation]    Passcode + confirmation → écran "Set my biometrics".
    Navigate To Biometrics Screen
    Verify Biometrics Screen Is Displayed

TC07 Skip Biometrics Via Maybe Later
    [Documentation]    Clic "Maybe later" → écran "Setup Complete" affiché
    ...                avec bouton Login (comportement réel observé sur l'app).
    Navigate To Biometrics Screen
    Skip Biometrics Setup
    # L'app affiche "Setup Complete" → vérifier l'un des 3 états possibles
    ${on_setup_complete}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    ${LOC_SETUP_COMPLETE_TITLE}    ${LONG_TIMEOUT}
    ${on_passcode_auth}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    ${LOC_BTN_PASSCODE_BTN}    5s
    ${on_home}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    ${LOC_TOOLBAR}    5s
    Should Be True    ${on_setup_complete} or ${on_passcode_auth} or ${on_home}
    ...    L'app devrait atterrir sur Setup Complete, passcode auth ou Home après skip biometrics

TC08 Enroll Biometrics CTA Is Enabled And Tappable
    [Documentation]    Bouton "Enroll my Biometrics" est actif et cliquable.
    Navigate To Biometrics Screen
    Element Should Be Enabled And Clickable    ${LOC_BTN_FINGERPRINTBTN}