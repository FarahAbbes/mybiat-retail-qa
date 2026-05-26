*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***

Land on "No Context" screen when connected with specified user
    #MUJRM-2530 : I want to land on the "No context found " screen when I access the Mobile app without an assigned user
    Login with no context user    en    US    ${NoContextUser}[username]    ${NoContextUser}[password]    
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Check "No context" screen elements    ${NoContextTitleTxt}[EN]    ${NoContextMsgTxt}[EN]
    Confirm/Cancel Logout    ${LogoutBtn}    ${LogoutPopUpTitle}[EN]    ${LogoutPopUpMessage}[EN]    ${CancelBtn}
    Check "No context" screen elements    ${NoContextTitleTxt}[EN]    ${NoContextMsgTxt}[EN]
    Confirm/Cancel Logout    ${LogoutBtn}    ${LogoutPopUpTitle}[EN]    ${LogoutPopUpMessage}[EN]    ${ConfirmBtn}
    Login with PassCode
    Check "No context" screen elements    ${NoContextTitleTxt}[EN]    ${NoContextMsgTxt}[EN]
    Confirm/Cancel Logout    ${LogoutBtn}    ${LogoutPopUpTitle}[EN]    ${LogoutPopUpMessage}[EN]    ${ConfirmBtn}
    Click Element    ${PasscodeBtn}
    Wait For Element Then Click    ${ForgotPasscodeBtn}
    Wait For Element Then Click    ${ConfirmBtn}
    Check welcome screen elements
    Close All


Land on "No Context" screen when connected with specified user - French formatting
    #MUJRM-2777 : French formatting - I want to land on the "No context found " screen when I access the Mobile app without an assigned user
    Login with no context user    fr    FR    ${NoContextUser}[username]    ${NoContextUser}[password]    
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Check "No context" screen elements    ${NoContextTitleTxt}[FR]    ${NoContextMsgTxt}[FR]
    Confirm/Cancel Logout    ${LogoutBtn}    ${LogoutPopUpTitle}[FR]    ${LogoutPopUpMessage}[FR]    ${CancelBtn}
    Check "No context" screen elements    ${NoContextTitleTxt}[FR]    ${NoContextMsgTxt}[FR]
    Confirm/Cancel Logout    ${LogoutBtn}    ${LogoutPopUpTitle}[FR]    ${LogoutPopUpMessage}[FR]    ${ConfirmBtn}
    Login with PassCode
    Check "No context" screen elements    ${NoContextTitleTxt}[FR]    ${NoContextMsgTxt}[FR]
    Confirm/Cancel Logout    ${LogoutBtn}    ${LogoutPopUpTitle}[FR]    ${LogoutPopUpMessage}[FR]    ${ConfirmBtn}
    Click Element    ${PasscodeBtn}
    Wait For Element Then Click    ${ForgotPasscodeBtn}
    Wait For Element Then Click    ${ConfirmBtn}
    Check welcome screen elements
    Close All


    
*** Keywords ***

Check "No context" screen elements
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}
    Wait Until Page Contains    ${arg2}
    Wait Until Page Contains Element    ${LogoutBtn}
    
Check welcome screen elements
    Wait Until Page Contains Element    ${UsernameField}
    Wait Until Page Contains Element    ${PwdField}
    Wait Until Page Contains Element    ${ShowHidePwdBtn}
    Wait Until Page Contains Element    ${ForgetPwdBtn}
    Wait Until Page Contains Element    ${LoginBtn}
    Element Attribute Should Match    ${LoginBtn}    enabled    ${False}
    Element Attribute Should Match    ${PwdField}    password    ${True}