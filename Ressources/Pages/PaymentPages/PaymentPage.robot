*** Settings ***
Library     AppiumLibrary
Library     String
Library     Collections
Library     OperatingSystem
Resource    ../../AppVariables.robot
Resource    ../../AppRessources.robot
Resource    ../../GlobalKeywords.robot
Resource    PaymentLocators.robot

*** Keywords ***



Check Transfers Submenus Titles
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains    ${arg3}    10s
    Wait Until Page Contains    ${arg4}    10s
    Wait Until Page Contains    ${arg5}    10s

Check transfers menu elements
    Wait Until Page Contains Element    ${PrepaidCarsLoadFundsSubmenu}
    Wait Until Page Contains Element    ${TransferToMyAccountSubmenu}
    Wait Until Page Contains Element    ${TransferToAnOtherAccountSubmenu}
    Wait Until Page Contains Element    ${TransferToProjectAvenirSubmenu}
    Wait Until Page Contains Element    ${BeneficiariesSubmenu}

Check Prepaid Cards/To My Accounts/To PA Transfer Submenu Elements
    Wait Until Page Contains Element    ${SenderTitleID}    10s
    Wait Until Page Contains Element    ${ReceiverTitleID}
    Wait Until Page Contains Element    ${AmountToSendTitleID}
    Wait Until Page Contains Element    ${TransferDescriptionTitleID}
    Wait Until Page Contains Element    ${SenderAccountSelector}
    Wait Until Page Contains Element    ${ReceiverAccountSelector}
    Wait Until Page Contains Element    ${AmountToSendFieldID}
    Wait Until Page Contains Element    ${CurrencySelectorID}
    Wait Until Page Contains Element    ${TransferDescriptionFieldID}
    Element Attribute Should Match    ${ConfirmTransferBtn}    enabled    ${False}

Check Prepaid Cards/To My Accounts Transfer Submenu Texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Wait Until Page Contains    ${arg1}
    Wait Until Page Contains    ${arg2}
    Wait Until Page Contains    ${arg3}
    Wait Until Page Contains    ${TransferDescriptionTxt}

Check Transfer To An Other Account Submenu Elements
    Wait Until Page Contains Element    ${SenderTitleID}    10s
    Wait Until Page Contains Element    ${ReceiverTitleID}
    Wait Until Page Contains Element    ${BenefRibField}
    Wait Until Page Contains Element    ${AmountToSendTitleID}
    Wait Until Page Contains Element    ${TransferDescriptionTitleID}
    Wait Until Page Contains Element    ${BenefAccountSelector}
    Wait Until Page Contains Element    ${SenderAccountSelector}
    #Wait Until Page Contains Element    ${ReceiverBenefFieldID}
    #Wait Until Page Contains Element    ${ReceiverRIBField}
    Wait Until Page Contains Element    ${AmountToSendFieldID}
    Wait Until Page Contains Element    ${CurrencySelectorID}
    Wait Until Page Contains Element    ${TransferDescriptionFieldID}
    Element Attribute Should Match    ${ConfirmTransferBtn}    enabled    ${False}

Check Transfer To An Other Account Submenu Texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Wait Until Page Contains    ${arg1}
    Wait Until Page Contains    ${arg2}
    Wait Until Page Contains    ${arg3}
    Wait Until Page Contains    ${arg4}
    Wait Until Page Contains    ${TransferDescriptionTxt}

Check Periodicity Elements And Texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Wait Until Page Contains Element    ${NowBtn}
    Wait Until Page Contains Element    ${ScheduledBtn}
    Wait Until Page Contains Element    ${RecurringBtn}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains    ${arg3}    10s
    Wait Until Page Contains    ${arg4}    10s


Check No Cards or accounts error screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Wait For Element Then Click    ${arg1}
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains    ${arg3}    10s

Back to transfers submenu
    [Arguments]    ${arg1}    ${arg2}
    Wait For Element Then Click    ${arg1}
    Wait For Element Then Click    ${arg2}

Check No saved beneficiary No PA error screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Wait For Element Then Click    ${arg1}
    Wait Until Page Contains Element    ${arg2}    10s    # ← vérifie l'icône par ID ✅
    Wait Until Page Contains    ${arg3}    10s

Select Account
    #${SenderAccountSelector}/${SelectedAccountToPAID}    ${AccountSelectionTitleTxt}[EN]
    #${SenderAccountSelector}/${SelectedAccountToPAID}    ${AccountSelectionTitleTxt}[FR]
    [Arguments]    ${arg1}    ${arg2}
    Wait For Element Then Click    ${arg1}
    Wait Until Page Contains    ${arg2}
    Wait For Element Then Click    ${SelectedAccountID}


Select Receiver (Card/Account)
    [Arguments]    ${arg1}    ${arg2}
    #${CardSelectionTitleTxt}[EN]/${AccountSelectionTitleTxt}[EN]    ${SelectedCardID}/${ToMyAccountSelectedAccountID}
    #${CardSelectionTitleTxt}[FR]/${AccountSelectionTitleTxt}[EN]

    Wait For Element Then Click    ${ReceiverAccountSelector}
    Wait Until Page Contains    ${arg1}
    Wait For Element Then Click    ${arg2}

Enter amount and description
    [Arguments]    ${arg1}    ${arg2}
    Wait For Element Then Click    ${AmountToSendFieldID}
    Input Text    ${AmountToSendFieldID}    ${arg1}
    Wait For Element Then Click    ${TransferDescriptionFieldID}
    Input Text    ${TransferDescriptionFieldID}    ${arg2}



