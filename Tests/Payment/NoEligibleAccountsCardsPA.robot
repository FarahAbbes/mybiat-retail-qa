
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

Prepaid card load funds submenu and no eligible case
    #MUJRM-2503 : I want to access the transfers menu through the navigation bar
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Submenus Titles    ${PrepaidCarsLoadFundsSubmenuTitleTxt}[EN]
    ...    ${TransferToMyAccountSubmenuTitleTxt}[EN]    ${TransferToAnOtherAccountSubmenuTitleTxt}[EN]
    ...    ${TransferToProjectAvenirSubmenuTitleTxt}[EN]    ${BeneficiariesSubmenuTitleTxt}[EN]
    Check transfers menu elements
    Wait For Element Then Click    ${PrepaidCarsLoadFundsSubmenu}
    sleep  3
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[EN]
    ...    ${CardReceiverTxt}[EN]    ${InvestmentAmountTxt}[EN]
    Check No Cards or accounts error screen    ${ReceiverAccountSelector}
    ...    ${NoEligibleCardsTitle}[EN]    ${NoEligibleCardsMessage}[EN]
    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}


Transfer to my accounts submenu and no eligible case
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Wait For Element Then Click    ${TransferToMyAccountSubmenu}
    sleep  3
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[EN]
    ...    ${MyAccountReceiverTxt}[EN]    ${InvestmentAmountTxt}[EN]
    Check Periodicity elements and texts    ${PeriodicityTxt}[EN]    ${NowTxt}[EN]
    ...    ${ScheduledTxt}[EN]    ${RecurringTxt}[EN]
    Check No Cards or accounts error screen    ${ReceiverAccountSelector}
    ...    ${NoEligibleToAccounts}[EN]    ${NoEligibleToAccountsMessage}[EN]
    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}



Transfer to an other account submenu and no eligible case
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Wait For Element Then Click    ${TransferToAnOtherAccountSubmenu}
    sleep  3
    Check Transfer to an other account Submenu Elements
    Check Transfer to an other account Submenu Texts    ${SenderAccountTxt}[EN]
    ...    ${BenefNameTitle}[EN]    ${TransferDescriptionTxt}     ${InvestmentAmountTxt}[EN]
    Check Periodicity elements and texts    ${PeriodicityTxt}[EN]    ${NowTxt}[EN]
    ...    ${ScheduledTxt}[EN]    ${RecurringTxt}[EN]
    Check No saved beneficiary No PA error screen    ${BenefAccountSelector}    ${BillBenefIcon}    ${NoSavedBenefMessage}[EN]
    Back to transfers submenu        ${CloseAnyBillSubmenu}          ${CloseAnyBillSubmenu}


Transfer to PA submenu and no eligible case
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Wait For Element Then Click    ${TransferToProjectAvenirSubmenu}
    sleep  3
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check No saved beneficiary No PA error screen    ${ReceiverAccountSelector}
    ...    ${NoPAMessage}[EN]
    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}



Prepaid card load funds submenu and no eligible case - French formatting
    #MUJRM-2503 : I want to access the transfers menu through the navigation bar
    Login    fr    FR    ${NoEligiblePayments}[username]    ${NoEligiblePayments}[password]
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}    ${LaterBtn}
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Submenus Titles    ${PrepaidCarsLoadFundsSubmenuTitleTxt}[FR]
    ...    ${TransferToMyAccountSubmenuTitleTxt}[FR]    ${TransferToAnOtherAccountSubmenuTitleTxt}[FR]
    ...    ${TransferToProjectAvenirSubmenuTitleTxt}[FR]    ${BeneficiariesSubmenuTitleTxt}[FR]
    Check transfers menu elements
    Wait For Element Then Click    ${PrepaidCarsLoadFundsSubmenu}
    sleep  3
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[FR]
    ...    ${CardReceiverTxt}[FR]    ${InvestmentAmountTxt}[FR]
    Check No Cards or accounts error screen    ${ReceiverAccountSelector}
    ...    ${NoEligibleCardsTitle}[FR]    ${NoEligibleCardsMessage}[FR]
    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}


Transfer to my accounts submenu and no eligible case - french formatting
    Login Without Reset    fr    FR
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Wait For Element Then Click    ${TransferToMyAccountSubmenu}
    sleep  3
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[FR]
    ...    ${MyAccountReceiverTxt}[FR]    ${InvestmentAmountTxt}[FR]
    Check Periodicity elements and texts    ${PeriodicityTxt}[EN]    ${NowTxt}[EN]
    ...    ${ScheduledTxt}[FR]    ${RecurringTxt}[FR]
    Check No Cards or accounts error screen    ${ReceiverAccountSelector}
    ...    ${NoEligibleToAccounts}[FR]    ${NoEligibleToAccountsMessage}[FR]
    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}



Transfer to an other account submenu and no eligible case - French formatting
    #MUJRM-2503 : Je veux accéder au menu virements via la barre de navigation
    Login Without Reset    fr    FR
    Select Workspace    RAMZI CHTOUROU
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Check Transfers Submenus Titles    ${PrepaidCarsLoadFundsSubmenuTitleTxt}[FR]
    ...    ${TransferToMyAccountSubmenuTitleTxt}[FR]    ${TransferToAnOtherAccountSubmenuTitleTxt}[FR]
    ...    ${TransferToProjectAvenirSubmenuTitleTxt}[FR]    ${BeneficiariesSubmenuTitleTxt}[FR]
    Check transfers menu elements
    Wait For Element Then Click    ${PrepaidCarsLoadFundsSubmenu}
    sleep  3
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check Prepaid Cards/To My Accounts Transfer Submenu Texts    ${SenderAccountTxt}[FR]
    ...    ${CardReceiverTxt}[FR]    ${InvestmentAmountTxt}[FR]
    Check No Cards or accounts error screen    ${ReceiverAccountSelector}
    ...    ${NoEligibleCardsTitle}[FR]    ${NoEligibleCardsMessage}[FR]
    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}



Transfer to PA submenu and no eligible case - French formatting
    Login Without Reset    fr    FR
    Access To Submenu From Bottom Toolbar    ${Transfers}
    Wait For Element Then Click    ${TransferToProjectAvenirSubmenu}
    sleep  3
    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Check No saved beneficiary No PA error screen    ${ReceiverAccountSelector}
    ...    ${NoPAMessage}[FR]
    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}


#*** Test Cases ***
#
#No Eligible Cards Accounts or PA for transfer operations
#    #MUJRM-2503 : I want to access the transfers menu through the navigation bar
#    Login    en    US    ${NoEligiblePayments}[username]    ${NoEligiblePayments}[password]    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
#    Access To Submenu From Bottom Toolbar    ${Transfers}
#    Check Transfers Submenus Titles    ${PrepaidCarsLoadFundsSubmenuTitleTxt}[EN]    ${TransferToMyAccountSubmenuTitleTxt}[EN]    ${TransferToAnOtherAccountSubmenuTitleTxt}[EN]    ${TransferToProjectAvenirSubmenuTitleTxt}[EN]    ${BeneficiariesSubmenuTitleTxt}[EN]
#    Check transfers menu elements
#    Click Element    ${PrepaidCarsLoadFundsSubmenu}
#    sleep  3
#    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
#    Check No Cards or accounts error screen    ${ReceiverAccountSelector}    ${NoEligibleCardsTitle}[EN]    ${NoEligibleCardsMessage}[EN]
#    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}
#    Wait For Element Then Click    ${TransferToMyAccountSubmenu}
#    sleep  3
#    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
#    Check No Cards or accounts error screen    ${ReceiverAccountSelector}    ${NoEligibleToAccounts}[EN]    ${NoEligibleToAccountsMessage}[EN]
#    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}
#    Wait For Element Then Click    ${TransferToAnOtherAccountSubmenu}
#    sleep  3
#    Check Transfer to an other account Submenu Elements
#    Check No saved beneficiary No PA error screen    ${SelectBenefBtnForTransfers}    ${NoSavedBenefMessage}[EN]
#    Back to transfers submenu    ${CloseAnyBillSubmenu}    ${CloseAnyBillSubmenu}
#    Wait For Element Then Click    ${TransferToProjectAvenirSubmenu}
#    sleep  3
#    Check No saved beneficiary No PA error screen    ${ReceiverAccountSelector}    ${NoPAMessage}[EN]
#    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}
#    Close All
#    
#No Eligible Cards Accounts or PA for transfer operations French formatting
#    Login    fr    FR    ${NoEligiblePayments}[username]    ${NoEligiblePayments}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
#    Access To Submenu From Bottom Toolbar    ${Transfers}
#    Check Transfers Submenus Titles    ${PrepaidCarsLoadFundsSubmenuTitleTxt}[FR]    ${TransferToMyAccountSubmenuTitleTxt}[FR]    ${TransferToAnOtherAccountSubmenuTitleTxt}[FR]    ${TransferToProjectAvenirSubmenuTitleTxt}[FR]    ${BeneficiariesSubmenuTitleTxt}[FR]
#    Check transfers menu elements
#    Click Element    ${PrepaidCarsLoadFundsSubmenu}
#    sleep  3
#    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
#    Check No Cards or accounts error screen    ${ReceiverAccountSelector}    ${NoEligibleCardsTitle}[FR]    ${NoEligibleCardsMessage}[FR]
#    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}
#    Wait For Element Then Click    ${TransferToMyAccountSubmenu}
#    sleep  3
#    Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
#    Check No Cards or accounts error screen    ${ReceiverAccountSelector}    ${NoEligibleToAccounts}[FR]    ${NoEligibleToAccountsMessage}[FR]
#    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}
#    Wait For Element Then Click    ${TransferToAnOtherAccountSubmenu}
#    sleep  3
#    Check Transfer to an other account Submenu Elements
#    Check No saved beneficiary No PA error screen    ${SelectBenefBtnForTransfers}    ${NoSavedBenefMessage}[FR]
#    Back to transfers submenu    ${CloseAnyBillSubmenu}    ${CloseAnyBillSubmenu}
#    Wait For Element Then Click    ${TransferToProjectAvenirSubmenu}
#    sleep  3
#    Check No saved beneficiary No PA error screen    ${ReceiverAccountSelector}    ${NoPAMessage}[FR]
#    Back to transfers submenu    ${CloseBtn}    ${CloseAnyBillSubmenu}
#    Close All
#
