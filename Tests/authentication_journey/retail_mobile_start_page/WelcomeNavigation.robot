*** Settings ***
Documentation    Suite : MUJRM-2510 - I want to see the first screen after downloading MyBIAT app
Library          AppiumLibrary
Resource         ../../../resources/AppVariables.robot
Resource         ../../../resources/GlobalKeywords.robot
Resource         ../../../resources/pages/WelcomePage.robot

Suite Setup      Open RetailApp App
Suite Teardown   Run Keyword And Ignore Error    Close RetailApp App
Test Setup       Navigate To Mujrm2510 Page
Test Teardown    Run Keyword And Ignore Error    Capture Page Screenshot

*** Test Cases ***

TC-01 Check Native Notification Permission Pop-up
    [Documentation]    pm clear -> relaunch -> popup garantie.
    ...                Verifie Allow et Don't allow visibles sans interagir.
    [Tags]      native    permission
    [Setup]     Clear App Data And Relaunch
    Check Native Notification Permission Pop-up

TC-02 Accept Native Notification Permission Pop-up
    [Documentation]    pm clear -> relaunch -> popup garantie.
    ...                Clique Allow et verifie que la popup disparait du DOM.
    [Tags]      native    permission    allow
    [Setup]     Clear App Data And Relaunch
    Accept Native Notification Permission Pop-up
    Page Should Not Contain Element    ${LOC_PERMISSION_ALLOW_BUTTON}
    Page Should Not Contain Element    ${LOC_PERMISSION_DENY_AND_DONT_ASK}

TC-03 Deny Native Notification Permission Pop-up
    [Documentation]    pm clear -> relaunch -> popup garantie.
    ...                Clique Don't allow et verifie que la popup disparait du DOM.
    [Tags]      native    permission    deny
    [Setup]     Clear App Data And Relaunch
    Deny Native Notification Permission Pop-up
    Page Should Not Contain Element    ${LOC_PERMISSION_ALLOW_BUTTON}
    Page Should Not Contain Element    ${LOC_PERMISSION_DENY_AND_DONT_ASK}
TC-04 Verify first screen is displayed after fresh installation
    Verify First Screen Is Displayed

TC-05 Verify branding elements are fixed on the first screen
    Verify Toolbar Branding Is Fixed

TC-06 Verify subscribe and login buttons are available
    Verify Subscribe And Login Actions Are Available

TC-07 Verify carousel auto swipe behavior
    Verify Carousel Auto Swipe

TC-08 Verify carousel manual swipe behavior
    Verify Carousel Manual Swipe

TC-09 Open subscribe entry point from first screen
    Open Subscribe Entry Point

TC-10 Open login entry point from first screen
    Open Login Entry Point