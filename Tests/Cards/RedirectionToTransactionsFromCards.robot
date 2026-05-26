*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource    ../../Ressources/Pages/CardsPages/CardsPage.robot
Resource    ../../Ressources/Pages/CardsPages/CardsLocators.robot
Resource    ../../Ressources/AppVariables.robot
Resource    ../../Ressources/AppRessources.robot
Resource    ../../Ressources/GlobalKeywords.robot

Test Teardown    Close All
*** Test Cases ***
Display Transactions List From Cards
    [Teardown]    Close All
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${Products}
    Wait For Element Then Click    ${Cards}[EN]
    Check Card View
    Wait For Element Then Click    ${CardDetailsLayout}
    Check Transactions View
