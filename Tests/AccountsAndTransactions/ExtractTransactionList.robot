*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot


*** Test Cases ***
Extract Transaction List
    Run Keyword And Continue On Failure    Login    en    US    ${UserLoanAVAs}[username]    ${UserLoanAVAs}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure    Close Balance Error
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${User1_TND_Account}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DownloadBtn}
    Run Keyword And Continue On Failure    Check extract transaction list bottom sheet elements and texts    
    ...    ${DownloadExtractTitle}[EN]    ${FullExtractTitle}[EN]    ${FullExtractDescription}[EN]    ${CustomExtractTitle}[EN]    
    ...    ${CustomExtractDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ExtractDownloadBtn}
    Close All


Extract Transaction List - French formatting
    Run Keyword And Continue On Failure    Login    fr    FR    ${UserLoanAVAs}[username]    ${UserLoanAVAs}[password]
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure    Close Balance Error
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${User1_TND_Account}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DownloadBtn}
    Run Keyword And Continue On Failure    Check extract transaction list bottom sheet elements and texts    
    ...    ${DownloadExtractTitle}[FR]    ${FullExtractTitle}[FR]    ${FullExtractDescription}[FR]    
    ...    ${CustomExtractTitle}[FR]    ${CustomExtractDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ExtractDownloadBtn}
    Close All

*** Keywords ***
Check extract transaction list bottom sheet elements and texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    15s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    15s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg3}    15s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg4}    15s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg5}    15s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${FullExtractRadioBtn}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${CustomizedExtractRadioBtn}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${ResetBtnFromBottomSheet}
    
        