*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
Display account details check no transactions screen and RIB/IBAN screen and be able to share or download it
    Run Keyword And Continue On Failure    Login    en    US    ${UserProducts3}[username]    ${UserProducts3}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    #MUJRM-2474 : I want to see the transactions list - Unhappy flow (Only no transactions error case)
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${EditRIB/IBAN1stAccount}
    Run Keyword And Continue On Failure    No Transactions Screen View    ${NoTransactionsViewTitle}[EN]
    ...    ${NoTransactionsViewDescription}[EN]
    Close All

RIB/IBAN Details
    Run Keyword And Continue On Failure    Login    en    US    ${UserLoanAVAs}[username]    ${UserLoanAVAs}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    #MUJRM-2535 : I want to have a screen that contains my account's RIB / IBAN data
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${User1_TND_Account}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AccountDetailsBtn}
    Run Keyword And Continue On Failure    Check RIB/IBAN Section Titles    ${EditRIB_PageTitle}[EN]
    ...    ${AccountIdentityTitle}[EN]    ${OtherInformationsSectionTitle}[EN]
    Run Keyword And Continue On Failure    Scroll Up
    Run Keyword And Continue On Failure    Check RIB/IBAN Section Labels       ${AccountIdentityTxt}[EN]
    ...    ${RIB_LabelTitle}[EN]   ${IBAN_LabelTitle}[EN]    ${AccountOpeningDateLabel}[EN]
    #MUJRM-2536 : I want to be able to share or download my RIB/IBAN document
    Run Keyword And Continue On Failure    Click Element    ${DownloadBtn}
#    Run Keyword And Continue On Failure    Wait Until Page Contains    ${ShareNativeTitle}[EN]
#    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DownloadedFileNativeID} #Simulator
#    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DownloadedFileLayoutOPPO}    10s
    Run Keyword And Continue On Failure    Press Keycode    4
    Close All


Display account details check no transactions screen and RIB/IBAN screen and be able to share or download it (French formatting)
    #MUJRM-2635 : French formatting of MUJRM-2474
    Run Keyword And Continue On Failure    Login    fr    FR    ${UserProducts3}[username]    ${UserProducts3}[password]
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${EditRIB/IBAN1stAccount}
    Run Keyword And Continue On Failure    No Transactions Screen View    ${NoTransactionsViewTitle}[FR]
    ...    ${NoTransactionsViewDescription}[FR]
    Close All

RIB/IBAN Details - French formatting
    Run Keyword And Continue On Failure    Login    fr    FR    ${UserLoanAVAs}[username]    ${UserLoanAVAs}[password]
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    #MUJRM-2623 : French formatting of : MUJRM-2535 & MUJRM-2536
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${EditRIB/IBAN2ndAccount}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AccountDetailsBtn}
    Run Keyword And Continue On Failure    Check RIB/IBAN Section Titles    ${EditRIB_PageTitle}[FR]
    ...    ${AccountIdentityTitle}[FR]    ${OtherInformationsSectionTitle}[FR]
    Run Keyword And Continue On Failure    Scroll Up
    Run Keyword And Continue On Failure    Check RIB/IBAN Section Labels       ${AccountIdentityTxt}[FR]
    ...    ${RIB_LabelTitle}[FR]   ${IBAN_LabelTitle}[FR]    ${AccountOpeningDateLabel}[FR]
    Run Keyword And Continue On Failure    Click Element    ${DownloadBtn}
#    Run Keyword And Continue On Failure    Wait Until Page Contains    ${ShareNativeTitle}[FR]
#    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DownloadedFileNativeID}
#    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DownloadedFileLayoutOPPO}    10s
    Run Keyword And Continue On Failure    Press Keycode    4
    Close All

*** Keywords ***
Check RIB/IBAN Section Titles
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    20s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    20s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${RIB/IBAN_SectionTitle}    20s
    Run Keyword And Continue On Failure    Scroll Down if not Visible    ${arg3}

Check RIB/IBAN Section Labels
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    20s
    Run Keyword And Continue On Failure    Scroll Down if not Visible    ${arg2}
    Run Keyword And Continue On Failure    Scroll Down if not Visible    ${arg3}
    Run Keyword And Continue On Failure    Scroll Down if not Visible    ${arg4}

No transactions screen view
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    20s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    20s


Scroll Down if not Visible
    [Arguments]    ${element}
    ${is_element_visible}=    Run Keyword And Return Status    Page Should Contain Element    ${element}
    Run Keyword If    ${is_element_visible}    Return From Keyword
    Scroll Down
    Sleep    2