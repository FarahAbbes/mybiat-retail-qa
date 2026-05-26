*** Settings ***
Library     AppiumLibrary
Library     String
Library     Collections
Library     OperatingSystem
Resource    ../../AppVariables.robot
Resource    ../../AppRessources.robot
Resource    ../../GlobalKeywords.robot
Resource    LoanSimulatorLocators.robot

*** Keywords ***
Check Loan Simulator elements
    [Arguments]    ${arg1}
    Wait Until Page Contains Element    ${LoanSimulatorID}
    Wait Until Page Contains Element    ${CreditAmountID}
    Wait Until Page Contains Element    ${InterestRateID}
    Wait Until Page Contains Element    ${RepaymentDurationID}
    Wait Until Page Contains Element    ${SimulatorType}
    Wait Until Page Contains Element    ${CreditAmountFieldID}
    Wait Until Page Contains Element    ${InterestRateFieldID}
    Wait Until Page Contains Element    ${RepaymentDurationLayoutID}
    Wait Until Page Contains Element    ${LoanSimulatorSeekBar}
    Element Attribute Should Match    ${InAppNextBtn}    enabled     ${arg1}

Check Loan Simulator View texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains    ${arg3}    10s
    Wait Until Page Contains    ${arg4}    10s
    Wait Until Page Contains    ${arg5}    10s
    Wait Until Page Contains    ${arg6}    10s


Fill simulation inputs
    [Arguments]    ${arg1}    ${arg2}
    Wait For Element Then Click    ${CreditAmountFieldID}
    Input Text    ${CreditAmountFieldID}    1234567
    Wait For Element Then Click    ${InterestRateFieldID}
    Input Text    ${InterestRateFieldID}    ${arg1}
    Element Attribute Should Match    ${InAppNextBtn}    enabled     ${arg2}

Clear credit and interest fields
    Clear Text    ${CreditAmountFieldID}
    Clear Text    ${InterestRateFieldID}

Check Simulation View elements
    Wait Until Page Contains Element    ${SimulationResultTitleID}
    Wait Until Page Contains Element    ${SimulationResultDescriptionID}
    Wait Until Page Contains Element    ${SimulationResultDetailsLayout}
    Wait Until Page Contains Element    ${RecalculateBtn}
    Wait Until Page Contains Element    ${DoneBtn}

Check Simulation View texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains    ${arg3}    10s
    Wait Until Page Contains    ${arg4}    10s
    Wait Until Page Contains    ${arg5}    10s
