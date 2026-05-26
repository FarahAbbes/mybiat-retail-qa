*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot


*** Test Cases ***
Search Transactions manipulation
    Run Keyword And Continue On Failure    Login    en    US    ${UserProducts1}[username]    ${UserProducts1}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure    Close Balance Error
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${User1_USD_Account}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SearchBtn}
    Run Keyword And Continue On Failure    Search A Transaction    xeee
    Run Keyword And Continue On Failure    No transaction found error    ${NoContactFoundErrorText}[EN]
    Run Keyword And Continue On Failure    Search A Transaction    TVA
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TransactionSearchResult}
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${EndOfList}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Close All


Search Transactions manipulation - French formatting
    Run Keyword And Continue On Failure    Login    fr    FR    ${UserProducts1}[username]    ${UserProducts1}[password]
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure    Close Balance Error
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${User1_USD_Account}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SearchBtn}
    Run Keyword And Continue On Failure    Search A Transaction    xeee
    Run Keyword And Continue On Failure    No transaction found error    ${NoContactFoundErrorText}[FR]
    Run Keyword And Continue On Failure    Search A Transaction    TVA
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TransactionSearchResult}
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${EndOfList}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Close All

*** Keywords ***
Scroll down
    swipe by percent     10     60    90    -60

Scroll Down Until Element Visible
    [Arguments]    ${element}
    ${is_element_visible}=    Run Keyword And Return Status    Page Should Contain Element    ${element}
    Run Keyword If    ${is_element_visible}    Return From Keyword
    Scroll Down
    Sleep    2
    Scroll Down Until Element Visible    ${element}
    
Search a transaction
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SearchField}
    Run Keyword And Continue On Failure    Clear Text    ${SearchField}
    Run Keyword And Continue On Failure    Input Text    ${SearchField}    ${arg1}
    Run Keyword And Continue On Failure    Verify And Close Keyboard
    

No transaction found error
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    15s    