*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Library    Process
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
SMS OTP Unhappy Cases
    Run Keyword And Continue On Failure    Land To OTP Screen    en    US    ${NoProductsUser}[username]    
    ...    ${NoProductsUser}[password]
    Run Keyword And Continue On Failure    Check Incorrect OTP Error    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    
    ...    ${NextBtn}    ${IncorrectOTPErrorTitle}[EN]    ${IncorrectOTPErrorMessage}[EN]
    Run Keyword And Continue On Failure    Repeat Incorrect OTP Until Expiration    ${ResendOTPTxt}[EN]    ${NextBtn}
    Run Keyword And Continue On Failure    Check Expired OTP Error    ${ExpiredOTPErrorTitle}[EN]    ${ExpiredOTPErrorMessage}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ResendOTPBtn}
    Run Keyword And Continue On Failure    Input SMS Otp    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Passcode with confirmation
    Run Keyword And Continue On Failure    Skip biometrics
    Run Keyword And Continue On Failure    Saving account Popup
    Run Keyword And Continue On Failure    Setup Complet
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Close All

SMS OTP Unhappy Cases - French formatting
    Run Keyword And Continue On Failure    Land To OTP Screen    fr    FR    ${NoProductsUser}[username]    
    ...    ${NoProductsUser}[password]
    Run Keyword And Continue On Failure    Check Incorrect OTP Error    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    
    ...    ${NextBtn}    ${IncorrectOTPErrorTitle}[FR]    ${IncorrectOTPErrorMessage}[FR]
    Run Keyword And Continue On Failure    Repeat Incorrect OTP Until Expiration    ${ResendOTPTxt}[FR]    ${NextBtn}
    Run Keyword And Continue On Failure    Check Expired OTP Error    ${ExpiredOTPErrorTitle}[FR]    ${ExpiredOTPErrorMessage}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ResendOTPBtn}
    Run Keyword And Continue On Failure    Input SMS Otp    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Passcode with confirmation
    Run Keyword And Continue On Failure    Skip biometrics
    Run Keyword And Continue On Failure    Saving account Popup
    Run Keyword And Continue On Failure    Setup Complet
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Close All


*** Keywords ***
Land To OTP Screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Run Keyword And Continue On Failure    Open Mybiat    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    sleep  2
    Run Keyword And Continue On Failure    Check native notification permission pop-up
    Run Keyword And Continue On Failure    Verify And Close Keyboard
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SignInBtn}
    Run Keyword And Continue On Failure    Connect to the app    ${arg3}    ${arg4}
