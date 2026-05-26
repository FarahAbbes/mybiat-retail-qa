*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
Check Timeout Error
    Run Keyword And Continue On Failure    Login    en    US    ${User1}[username]    ${User1}[password]    
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Inactivity Error    ${InactivityErrorMessage}[EN]
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${PasscodeBtn}
    Close All
    
Check Timeout Error - French formatting
    Run Keyword And Continue On Failure    Login    fr    FR    ${User1}[username]    ${User1}[password]    
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Inactivity Error    ${InactivityErrorMessage}[FR]
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${PasscodeBtn}
    Close All


*** Keywords ***

Inactivity Error
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    300s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NativeBtnOK}    300s