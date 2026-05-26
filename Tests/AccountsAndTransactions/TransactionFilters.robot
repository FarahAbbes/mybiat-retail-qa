*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot


*** Test Cases ***
Transaction List manipulation
    Run Keyword And Continue On Failure        Login    en    US    ${UserLoanAVAs}[username]    ${UserLoanAVAs}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure        Wait For Element Then Click    ${User1_TND_Account}
    Run Keyword And Continue On Failure        Check Transfers Menu Elements    ${TransactionLabelTitle}[EN]
    Log To Console    Transfers menu checked OK
    Run Keyword And Continue On Failure        Click Element    ${FilterBtn}
    Run Keyword And Continue On Failure        Check Filter Section Elements
    Log To Console    Filter Section Elements checked OK
    Run Keyword And Continue On Failure        Check Filter Section Labels Texts    ${FiltersInterfaceTitle}[EN]
    ...    ${DateRangeElements}[TitleEN]    ${DateRangeElements}[StartEN]    ${DateRangeElements}[EndEN]
    ...    ${AmountRangeElements}[TitleEN]    ${TransactionTypeElements}[TitleEN]    ${TransactionTypeElements}[DebitEN]
    ...    ${TransactionTypeElements}[CreditEN]
    Log To Console    Filter Section labels texts checked OK
    Run Keyword And Continue On Failure        Check Filter Section labels IDs
    Log To Console    Filter Section labels IDs checked OK
    #Transactions Type Radio Button Default states
    Run Keyword And Continue On Failure        Check Transactions Type Radio Buttons State    ${False}    ${False}
    Log To Console    Credit/Debit Buttons are not checked
    #DateFilter
    Run Keyword And Continue On Failure        Input Text    ${StartDateField}    01/06/2020
    Log To Console    Start date filter set
    Run Keyword And Continue On Failure        Click Element    ${EndDateField}
    Run Keyword And Continue On Failure        Wait For Element Then Click    ${NativeBtnOK}
    Log To Console    End date filter set
    #AmountFilter
    Run Keyword And Continue On Failure        Input Text    ${MinAmountField}    -100000
    Run Keyword And Continue On Failure        Input Text    ${MaxAmountField}    -2000
    Log To Console    Amount filter set
    #DebitFilter
    Run Keyword And Continue On Failure        Click Element  ${DebitRadioBtn}
    Run Keyword And Continue On Failure        Check Transactions Type Radio Buttons State    ${True}    ${False}
    Log To Console    Debit filter checked Credit filter not checked
    Run Keyword And Continue On Failure        Apply Filters
    Log To Console    Filters applied
    Run Keyword And Continue On Failure        Check The applied transaction type filter
    ...    ${TransactionTypeElements}[DebitEN]
    #CreditFiltre
    Run Keyword And Continue On Failure        Click Element    ${FilterBtn}
    #AmountFilter
    Run Keyword And Continue On Failure        Input Text    ${MinAmountField}    1
    Run Keyword And Continue On Failure       Input Text    ${MaxAmountField}    1000000
    Log To Console    Amount filter set
    Run Keyword And Continue On Failure        Wait For Element Then Click    ${CreditRadioBtn}
    Run Keyword And Continue On Failure        Check Transactions Type Radio Buttons State    ${False}    ${True}
    Log To Console    Credit filter not checked Credit filter checked
    #ApplyFiters
    Run Keyword And Continue On Failure        Apply Filters
    Log To Console    Filters applied
    Run Keyword And Continue On Failure        Check The applied transaction type filter    ${TransactionTypeElements}[CreditEN]
    Run Keyword And Continue On Failure        Click Element    ${FilterBtn}
    Run Keyword And Continue On Failure        Wait For Element Then Click    ${ResetFilters}
    Log To Console    Filters reset
    sleep  2
    Run Keyword And Continue On Failure        Check Fields Status After Reset    ${StartDateFieldTxt}[EN]
    ...    ${EndDateFieldTxt}[EN]    ${AmountFieldTxt}[Min]    ${AmountFieldTxt}[Max]
    Log To Console    Fields checked after reset filters
    Run Keyword And Continue On Failure        Click Element    ${CloseBtn}
    Log To Console    transaction Filters Section closed
    Run Keyword And Continue On Failure        Page Should Not Contain Element    ${AppliedFilterRemoveBtn}
    Log To Console    No filters applied
#    Close Application
    Run Keyword And Continue On Failure        Close All
    Log To Console    App closed successfully
#

Transaction List manipulation (French formatting)
    Run Keyword And Continue On Failure        Login    fr    FR    ${UserLoanAVAs}[username]    ${UserLoanAVAs}[password]
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure        Wait For Element Then Click    ${User1_TND_Account}
    Check Transfers Menu Elements    ${TransactionLabelTitle}[FR]
    Log To Console    Transfers menu checked OK
    Run Keyword And Continue On Failure        Click Element    ${FilterBtn}
    Run Keyword And Continue On Failure        Check Filter Section Elements
    Log To Console    Filter Section Elements checked OK
    Run Keyword And Continue On Failure        Check Filter Section Labels Texts    ${FiltersInterfaceTitle}[FR]
    ...    ${DateRangeElements}[TitleFR]    ${DateRangeElements}[StartFR]    ${DateRangeElements}[EndFR]
    ...    ${AmountRangeElements}[TitleFR]    ${TransactionTypeElements}[TitleFR]    ${TransactionTypeElements}[DebitFR]
    ...    ${TransactionTypeElements}[CreditFR]
    Log To Console    Filter Section labels texts checked OK
    Run Keyword And Continue On Failure        Check Filter Section labels IDs
    Log To Console    Filter Section labels IDs checked OK
    #Transactions Type Radio Button Default states
    Run Keyword And Continue On Failure        Check Transactions Type Radio Buttons State    ${False}    ${False}
    Log To Console    Credit/Debit Buttons are not checked
    #DateFilter
    Run Keyword And Continue On Failure        Input Text    ${StartDateField}    01/06/2020
    Log To Console    Start date filter set
    Run Keyword And Continue On Failure        Click Element    ${EndDateField}
    Run Keyword And Continue On Failure        Wait For Element Then Click    ${NativeBtnOK}
    Log To Console    End date filter set
    #AmountFilter
    Run Keyword And Continue On Failure        Input Text    ${MinAmountField}    -100000
    Run Keyword And Continue On Failure        Input Text    ${MaxAmountField}    -2000
    Log To Console    Amount filter set
    #DebitFilter
    Run Keyword And Continue On Failure        Click Element  ${DebitRadioBtn}
    Run Keyword And Continue On Failure        Check Transactions Type Radio Buttons State    ${True}    ${False}
    Log To Console    Debit filter checked Credit filter not checked
    Run Keyword And Continue On Failure        Apply Filters
    Log To Console    Filters applied
    Run Keyword And Continue On Failure        Check The applied transaction type filter
    ...    ${TransactionTypeElements}[DebitFR]
    #CreditFiltre
    Run Keyword And Continue On Failure        Click Element    ${FilterBtn}
    #AmountFilter
    Run Keyword And Continue On Failure        Input Text    ${MinAmountField}    1
    Run Keyword And Continue On Failure        Input Text    ${MaxAmountField}    1000000
    Log To Console    Amount filter set
    Run Keyword And Continue On Failure        Wait For Element Then Click    ${CreditRadioBtn}
    Run Keyword And Continue On Failure        Check Transactions Type Radio Buttons State    ${False}    ${True}
    Log To Console    Credit filter not checked Credit filter checked
    #ApplyFiters
    Run Keyword And Continue On Failure        Apply Filters
    Log To Console    Filters applied
    Run Keyword And Continue On Failure        Check The applied transaction type filter    ${TransactionTypeElements}[CreditFR]
    Run Keyword And Continue On Failure        Click Element    ${FilterBtn}
    Run Keyword And Continue On Failure        Wait For Element Then Click    ${ResetFilters}
    Log To Console    Filters reset
    sleep  2
    Run Keyword And Continue On Failure        Check Fields Status After Reset    ${StartDateFieldTxt}[FR]
    ...    ${EndDateFieldTxt}[FR]    ${AmountFieldTxt}[Min]    ${AmountFieldTxt}[Max]
    Log To Console    Fields checked after reset filters
    Run Keyword And Continue On Failure        Click Element    ${CloseBtn}
    Log To Console    transaction Filters Section closed
    Run Keyword And Continue On Failure        Page Should Not Contain Element    ${AppliedFilterRemoveBtn}
    Log To Console    No filters applied
#    Close Application
    Run Keyword And Continue On Failure        Close All
    Log To Console    App closed successfully

*** Keywords ***
Check Transfers Menu Elements
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TransactionsLogo}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TransactionsAccountName}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TransactionsAccountNumber}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TransactionsAccountSold}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AccountDetailsBtn}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${FilterBtn}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DownloadBtn}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${SearchBtn}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TransactionLabelTitleID}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    
Check Filter Section Elements
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${CloseBtn}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${StartDateField}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${EndDateField}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${MinAmountField}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${MaxAmountField}    10s
    Run Keyword And Continue On Failure       Wait Until Page Contains Element    ${DebitRadioBtn}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${CreditRadioBtn}    10s
    
Check Filter Section Labels Texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}    ${arg7}    ${arg8}
    Run Keyword And Continue On Failure        Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains    ${arg2}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains    ${arg3}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains    ${arg4}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains    ${arg5}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains    ${AmountRangeElements}[Min]    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains    ${AmountRangeElements}[Max]    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains    ${arg6}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains    ${arg7}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains    ${arg8}    10s

Check Filter Section labels IDs
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${DateRangeTitleID}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${StartDateTitleID}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${EndDateTitleID}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${AmountRangeTitleID}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${MinAmountTitleID}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${MaxAmountTitleID}    10s
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${TransactionTypeTitleID}    10s
    
Check Transactions Type Radio Buttons state
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure        Element Attribute Should Match    ${DebitRadioBtn}    checked    ${arg1}
    Run Keyword And Continue On Failure        Element Attribute Should Match    ${CreditRadioBtn}    checked    ${arg2}

Apply Filters
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${ApplyFilterBtn}    10s
    Run Keyword And Continue On Failure        Click Element    ${ApplyFilterBtn}
    
Check The applied transaction type filter
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure        Wait Until Page Contains Element    ${AppliedTransactionTypeFilter}    10s
    Run Keyword And Continue On Failure        Element Attribute Should Match    ${AppliedTransactionTypeFilter}    text    ${arg1}
    
    
Check Fields Status After Reset
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4} 
    Run Keyword And Continue On Failure        Element Attribute Should Match    ${StartDateField}    text    ${arg1}
    Run Keyword And Continue On Failure        Element Attribute Should Match    ${EndDateField}    text    ${arg2}
    Run Keyword And Continue On Failure        Element Attribute Should Match    ${MinAmountField}    text    ${arg3}
    Run Keyword And Continue On Failure        Element Attribute Should Match    ${MaxAmountField}    text    ${arg4}
    Run Keyword And Continue On Failure        Check Transactions Type Radio Buttons State    ${False}    ${False}
