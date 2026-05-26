*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
Product List Manipulation
    #MUJRM-2492 : I want to know the error cases of the product list (Only no account case)
    Run Keyword And Continue On Failure    Login    en    US    ${NoProductsUser}[username]    ${NoProductsUser}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Check No products view    ${NoProductsErrorTitle}[EN]    ${NoProductsErrorDescription}[EN]
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    sleep  2
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[EN]    
    ...    ${LogoutPopUpMessage}[EN]    ${ConfirmBtn}
    Close All

Product List Manipulation (French formatting)
    #MUJRM-2626 : French formatting of : MUJRM-2492
    Run Keyword And Continue On Failure    Login    fr    FR    ${NoProductsUser}[username]    ${NoProductsUser}[password]    
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Check No products view    ${NoProductsErrorTitle}[FR]    ${NoProductsErrorDescription}[FR]
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    sleep  2
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[FR]    
    ...    ${LogoutPopUpMessage}[FR]    ${ConfirmBtn}
    Close All



*** Keywords ***

Check No products view
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    10s