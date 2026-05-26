*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource    ../../Ressources/Pages/LoanSimulatorPages/LoanSimulatorPage.robot        
Resource    ../../Ressources/Pages/LoanSimulatorPages/LoanSimulatorLocators.robot
Resource    ../../Ressources/AppVariables.robot
Resource    ../../Ressources/AppRessources.robot
Resource    ../../Ressources/GlobalKeywords.robot

Test Teardown    Close All
*** Test Cases ***
Loan Simulator : Display the form and display the result
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click     ${LOC_CLI_SIMULATORS}[EN]
    #MUJRM-2750 : Able to fill the form of the loan simulator
    Wait For Element Then Click    ${SimulateMyLoansSubmenu}[EN]
    Check Loan Simulator elements    ${False}
    Check Loan Simulator View texts    ${LoanSimulatorTxt}[EN]
    ...    ${CreditAmountTxt}[EN]    ${InterestRateTxt}[EN]    ${RepaymentDurationTxt}[EN]
    ...    ${SimulatorTypeTitleTxt}[EN]    ${SimulatorTypeDescriptionTxt}[EN]
    Fill simulation inputs    15,01    ${False}
    Clear Credit And Interest Fields
    Fill Simulation Inputs    10,00    ${True}
    #MUJRM-2753 : Able to get the simulation result
    Wait For Element Then Click    ${InAppNextBtn}
    Check Simulation View elements
    Check Simulation View Texts    ${SimulationResultTxt}[EN]
    ...    ${SimulationIndicationTxt}[EN]    ${RepaymentPerMonthTxt}[EN]    ${CreditAmountTxt}[EN]
    ...    ${RepaymentDurationTxt}[EN]
    Wait For Element Then Click    ${RecalculateBtn}
    Check Loan Simulator elements    ${True}
    Wait For Element Then Click    ${InAppNextBtn}
    Check Simulation View elements
    Wait For Element Then Click    ${DoneBtn}
    Wait Until Page Contains       ${PaymentsTitleTxt}[EN]

Loan Simulator : Display the form and display the result - French Formatting
    Login Without Reset    fr    FR
    Access To Submenu From Bottom Toolbar    ${More}
    Wait For Element Then Click     ${LOC_CLI_SIMULATORS}[FR]
    #MUJRM-2750 : Able to fill the form of the loan simulator
    Wait For Element Then Click    ${SimulateMyLoansSubmenu}[FR]
    Check Loan Simulator elements    ${False}
    Check Loan Simulator View texts    ${LoanSimulatorTxt}[FR]
    ...    ${CreditAmountTxt}[FR]    ${InterestRateTxt}[FR]    ${RepaymentDurationTxt}[FR]
    ...    ${SimulatorTypeTitleTxt}[FR]    ${SimulatorTypeDescriptionTxt}[FR]
    Fill simulation inputs    15,01    ${False}
    Clear Credit And Interest Fields
    Fill Simulation Inputs    10,00    ${True}
    #MUJRM-2753 : Able to get the simulation result
    Wait For Element Then Click    ${InAppNextBtn}
    Check Simulation View elements
    Check Simulation View Texts    ${SimulationResultTxt}[FR]
    ...    ${SimulationIndicationTxt}[FR]    ${RepaymentPerMonthTxt}[FR]    ${CreditAmountTxt}[FR]
    ...    ${RepaymentDurationTxt}[FR]
    Wait For Element Then Click    ${RecalculateBtn}
    Check Loan Simulator elements    ${True}
    Wait For Element Then Click    ${InAppNextBtn}
    Check Simulation View elements
    Wait For Element Then Click    ${DoneBtn}
    Wait Until Page Contains       ${PaymentsTitleTxt}[FR]

