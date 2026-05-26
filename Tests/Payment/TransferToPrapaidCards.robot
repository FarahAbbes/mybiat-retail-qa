*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource    ../../Ressources/Pages/PaymentPages/PaymentPage.robot
Resource    ../../Ressources/Pages/PaymentPages/PaymentLocators.robot
Resource    ../../Ressources/AppVariables.robot
Resource    ../../Ressources/AppRessources.robot
Resource    ../../Ressources/GlobalKeywords.robot

Test Teardown    Close All
*** Test Cases ***

Transfer to prepaid card
    Login Without Reset    en    US
    Select Workspace    Mr Sofiene DINGUIR
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${PrepaidCarsLoadFundsSubmenu}
    sleep  4
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[EN]    ${CardReceiverTxt}[EN]    ${InvestmentAmountTxt}[EN]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[EN]
    Select Receiver (Card/Account)    ${CardSelectionTitleTxt}[EN]    ${SelectedCardID}
    Enter amount and description    0.0100    test
    Wait Until Page Contains    ${AmountErrorMessage}[EN]
    Element Attribute Should Match    ${ConfirmTransferBtn}    enabled    ${False}
    Enter amount and description    20.000    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[EN]
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Success/Reject screen texts    ${RejectScreenErrorTitle}[EN]    ${RejectScreenErrorMessage}[EN]
    sleep  5
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Wait For Element Then Click    ${CloseAnyBillSubmenu}








Transfer to prepaid card - French formatting
   Login Without Reset    en    US
   Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Menu Elements
    Click Element    ${PrepaidCarsLoadFundsSubmenu}
    sleep  2
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[FR]    ${CardReceiverTxt}[FR]    ${InvestmentAmountTxt}[FR]
    Select Account    ${SenderAccountSelector}    ${AccountSelectionTitleTxt}[FR]
    Select Receiver (Card/Account)    ${CardSelectionTitleTxt}[FR]    ${SelectedCardID}
    Enter amount and description    1.000    test
    Element Attribute Should Match    ${ConfirmTransferBtn}    enabled    ${True}
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Wait Until Page Contains    ${AmountErrorMessage}[FR]
    Wait For Element Then Click    ${ConfirmBtn}
    Enter amount and description    20.000    test
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Wait Until Page Contains    ${TransferPaymentReviewScreenTitle}[FR]
    Wait For Element Then Click    ${ConfirmTransferBtn}
    Success/Reject screen texts    ${RejectScreenErrorTitle}[FR]    ${RejectScreenErrorMessage}[FR]
    sleep  5
    Wait For Element Then Click    ${ConfirmedClaimOKBtn}
    Wait For Element Then Click    ${CloseAnyBillSubmenu}