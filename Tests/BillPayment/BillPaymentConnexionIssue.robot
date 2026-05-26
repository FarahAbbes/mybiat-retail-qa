*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
Internet Down Issue
	Run Keyword And Continue On Failure    Login    en    US    ${User1}[username]   ${User1}[password]
	...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${STEGButton}
    Run Keyword And Continue On Failure    Set Network Connection Status    0
    Run Keyword And Continue On Failure    Input reference attributes    1234567891    Karim
    Run Keyword And Continue On Failure    Hide Keyboard
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DisplayMyInvoicesBtn}
    Run Keyword And Continue On Failure    Internet Down Popup    ${CnxPopUpTitle}[EN]    ${CnxPopUpMessage}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Set Network Connection Status    6
    Run Keyword And Continue On Failure    sleep    2
    Close All

Internet Down Issue (French formatting)
	Run Keyword And Continue On Failure    Login    fr    FR    ${User1}[username]   ${User1}[password]
	...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BillsSubmenuBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SONEDEButton}
    Run Keyword And Continue On Failure    Set Network Connection Status    0
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CodeClientRadioBtn/PhoneNumber}
    Run Keyword And Continue On Failure    Input reference attributes    1234567891    Karim
    Run Keyword And Continue On Failure    Hide Keyboard
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DisplayMyInvoicesBtn}
    Run Keyword And Continue On Failure    Internet Down Popup    ${CnxPopUpTitle}[FR]    ${CnxPopUpMessage}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Set Network Connection Status    6
    Run Keyword And Continue On Failure    sleep    2
    Close All
