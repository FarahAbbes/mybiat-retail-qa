# Tests/suites/authentication_journey/retail_mobile_confirm_passcode/mujrm_2519/PasscodeConfirmNavigation.robot

*** Settings ***
Documentation    Suite : MUJRM-2519 — I want to confirm the passcode
Library          AppiumLibrary

Resource         ../../../resources/AppVariables.robot
Resource         ../../../resources/GlobalKeywords.robot
Resource         ../../../resources/pages/PasscodeConfirmPage.robot

Suite Teardown    Run Keyword And Ignore Error    Close Application
Test Setup        Navigate To Passcode Page
Test Teardown     Run Keyword And Ignore Error    Close Application


*** Test Cases ***

TC01 Open App And Land On Passcode Screen
    [Documentation]    Verify the app opens and lands on the Choose a PassCode screen.
    ...                Checks: title, subtitle and PIN container are visible.
    Verify Choose Passcode Screen Is Displayed

TC02 Choose Passcode And Land On Confirm Passcode Screen
    [Documentation]    Verify that entering a valid passcode and submitting
    ...                redirects to the Confirm PassCode screen.
    Enter And Submit First Passcode    ${VALID_PASSCODE}
    Verify Confirm Passcode Screen Is Displayed

TC03 Verify Confirm Passcode Screen Content
    [Documentation]    Verify the Confirm PassCode screen displays the correct
    ...                title, subtitle and PIN container.
    Enter And Submit First Passcode    ${VALID_PASSCODE}
    Verify Confirm Passcode Screen Is Displayed

TC04 Create Passcode And Display Confirm Passcode Screen
    [Documentation]    Verify the Confirm PassCode screen is displayed
    ...                after entering a valid passcode (title, subtitle, PIN field).
    Enter And Submit First Passcode    ${VALID_PASSCODE}
    Verify Confirm Passcode Screen Is Displayed

TC05 Confirm Passcode With Mismatched Code Displays Error
    [Documentation]    //Error — Verify an error dialog appears when the
    ...                confirmation passcode does not match the chosen passcode.
    Enter And Submit First Passcode    ${VALID_PASSCODE}
    Enter Confirm Passcode             ${MISMATCHED_PASSCODE}
    Submit Confirm Passcode
    Verify Error Message Is Displayed

TC06 Confirm Passcode With Correct Code Redirects To Next Screen
    [Documentation]    //Success — Verify that a matching confirmation passcode
    ...                redirects the user to the post-enrollment screen.
    Enter And Submit First Passcode    ${VALID_PASSCODE}
    Enter Confirm Passcode             ${VALID_PASSCODE}
    Submit Confirm Passcode
    Verify User Is Redirected To Next Screen
