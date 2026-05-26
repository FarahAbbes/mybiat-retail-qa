*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot


*** Test Cases ***

Accounts Manipulation
    Run Keyword And Continue On Failure    Login    en    US    ${user_checkbook1}[username]    ${user_checkbook1}[password]    
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure    Close Balance Error
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${CreditAccountPartTitle}
    #MUJRM-2484 : I want to have the error cases handled in the credit details
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NoDataCreditAccount}
    Run Keyword And Continue On Failure    Loading Failed Screen View    ${LoadingFailedErrorTitle}[EN]    ${LoadingFailedErrorDescription}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Close Balance Error
    #MUJRM-2491 : I want the error cases to be handled in both the investment account statement screen and investment (Only no movements error case)
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${investmentPartTitle}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NoInvestmentAccount}
    Run Keyword And Continue On Failure    No investment account screen view    ${NoInvestmentAccountErrorTitle}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BtnBack}
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Close Balance Error
    #MUJRM-2487 : I want to display my investment account statement
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${InvestmentAccount}
    Run Keyword And Continue On Failure    Check Investment Account Screen View    ${InvestmentDateID}    ${InvestmentAmountID}    
    ...    ${InvestmentInterestID}    ${InvestmentPrincipalAmountID}    ${InvestmentRSAmountID}    ${InvestmentDateValueID}    
    ...    ${InvestmentAmountValueID}    ${InvestmentInterestID}    ${InvestmentPrincipalAmountID}    ${InvestmentRSAmountID}    
    ...    ${InvestmentAmountTxt}[EN]    ${InvestmentInterestTxt}[EN]    ${InvestmentPrincipalAmountTxt}[EN]    ${InvestmentRSAmountTxt}[EN]
    #MUJRM-2490 : I want to display my investment account details
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AccountDetailsBtn}
    Run Keyword And Continue On Failure    Check investment product details view    ${InvestDetailsTitle}[EN]    
    ...    ${InvestProductDetailsTxt}[EN]    ${InvestAmountsDetailsTxt}[EN]    ${InvestInterestDetailTxt}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SearchBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BtnBack}
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Close Balance Error
    #MUJRM-2479 : I want to see the Securities details
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${SecuritiesPartTitle}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SecuritiesAccount}
    Run Keyword And Continue On Failure    Check Securities account screen view    ${SecuritiesDetailsTitleTxt}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${LogoutSubmenu}
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[EN]    
    ...    ${LogoutPopUpMessage}[EN]    ${ConfirmBtn}
    #MUJRM-2478 : I want to see the Projet Avenir details
    Run Keyword And Continue On Failure    Login With Different User    ${user_projetAvenir}[username]    
    ...    ${user_projetAvenir}[password]    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Close Balance Error
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${ProjetAvenirPartTitle}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ProjectAvenirElement}
    Run Keyword And Continue On Failure    Check Projet Avenir Screen View    ${ProjetAvenirScreenTitle}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    #MUJRM-2477 : I want to see the credit details
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${LogoutSubmenu}
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[EN]    
    ...    ${LogoutPopUpMessage}[EN]    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Login With Different User    ${UserLoans}[username]    ${UserLoans}[password]    
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Close Balance Error
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${CreditAccountPartTitle}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CreditAccountWithData}
    Run Keyword And Continue On Failure    Check Credit product details view
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Close All


Accounts Manipulation (French formatting)
    Run Keyword And Continue On Failure    Login    fr    FR    ${user_checkbook1}[username]    ${user_checkbook1}[password]    
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    #MUJRM-2907 : French formatting of : MUJRM-2484
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${CreditAccountPartTitle}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NoDataCreditAccount}
    Run Keyword And Continue On Failure    Loading Failed Screen View    ${LoadingFailedErrorTitle}[FR]    ${LoadingFailedErrorDescription}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    #MUJRM-2627 : French formatting of : MUJRM-2490 & MUJRM-2491
    #MUJRM-2629 : French Formatting of : MUJRM-2487
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${investmentPartTitle}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NoInvestmentAccount}
    Run Keyword And Continue On Failure    No investment account screen view    ${NoInvestmentAccountErrorTitle}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BtnBack}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${InvestmentAccount}
    Run Keyword And Continue On Failure    Check Investment Account Screen View    ${InvestmentDateID}    ${InvestmentAmountID}    
    ...    ${InvestmentInterestID}    ${InvestmentPrincipalAmountID}    ${InvestmentRSAmountID}    ${InvestmentDateValueID}    
    ...    ${InvestmentAmountValueID}    ${InvestmentInterestID}    ${InvestmentPrincipalAmountID}    ${InvestmentRSAmountID}    
    ...    ${InvestmentAmountTxt}[FR]    ${InvestmentInterestTxt}[FR]    ${InvestmentPrincipalAmountTxt}[FR]    ${InvestmentRSAmountTxt}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AccountDetailsBtn}
    Run Keyword And Continue On Failure    Check investment product details view    ${InvestDetailsTitle}[FR]    
    ...    ${InvestProductDetailsTxt}[FR]    ${InvestAmountsDetailsTxt}[FR]    ${InvestInterestDetailTxt}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BtnBack}
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${SecuritiesPartTitle}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SecuritiesAccount}
    Run Keyword And Continue On Failure    Check Securities account screen view    ${SecuritiesDetailsTitleTxt}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${LogoutSubmenu}
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[FR]    
    ...    ${LogoutPopUpMessage}[FR]    ${ConfirmBtn}
    #ProjetAvenir
    Run Keyword And Continue On Failure    Login With Different User    ${user_projetAvenir}[username]    
    ...    ${user_projetAvenir}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${ProjetAvenirPartTitle}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ProjectAvenirElement}
    Run Keyword And Continue On Failure    Check Projet Avenir Screen View    ${ProjetAvenirScreenTitle}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${LogoutSubmenu}
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[FR]    
    ...    ${LogoutPopUpMessage}[FR]    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Login With Different User    ${CreditsUser}[username]    ${CreditsUser}[password]    
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${CreditAccountPartTitle}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CreditAccountWithData}
    Run Keyword And Continue On Failure    Check Credit product details view
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Close All



    
    
    
*** Keywords ***
Scroll down
    swipe by percent     10     35    90    -35

Scroll Down Until Element Visible
    [Arguments]    ${element}
    ${is_element_visible}=    Run Keyword And Return Status    Page Should Contain Element    ${element}
    Run Keyword If    ${is_element_visible}    Return From Keyword
    Scroll Down
    Sleep    2
    Scroll Down Until Element Visible    ${element}


#Scroll Down Until Element Visible
#    [Arguments]    ${element}
#    FOR    ${i}    IN RANGE    1    10
#        ${is_element_visible}=    Run Keyword And Return Status    Page Should Contain Element    ${element}
#        Run Keyword If    ${is_element_visible}    Exit For Loop
#        Scroll Down
#    END

No investment account screen view
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}
    
    
Check Investment Account Screen View
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}    ${arg7}    ${arg8}    ${arg9}    ${arg10}    ${arg11}    ${arg12}    ${arg13}    ${arg14}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${InvestmentAccountDetails}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AccountDetailsBtn}
    Run Keyword And Continue On Failure    Check Investment Account Screen View elements/Values IDs    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}    ${arg7}    ${arg8}    ${arg9}    ${arg10}
    Run Keyword And Continue On Failure    Check Investment Account Screen View elements Texts    ${arg11}    ${arg12}    ${arg13}    ${arg14}

    
Check Investment Account Screen View elements/Values IDs
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}    ${arg7}    ${arg8}    ${arg9}    ${arg10}
    #${InvestmentDateID}    ${InvestmentAmountID}    ${InvestmentInterestID}    ${InvestmentPrincipalAmountID}    ${InvestmentRSAmountID}    ${InvestmentDateValueID}    ${InvestmentAmountValueID}    ${InvestmentInterestID}    ${InvestmentPrincipalAmountID}    ${InvestmentRSAmountID}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${arg4}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${arg5}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${arg6}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${arg7}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${arg8}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${arg9}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${arg10}

Check Investment Account Screen View elements Texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    #${InvestmentAmountTxt}[EN]    ${InvestmentInterestTxt}[EN]    ${InvestmentPrincipalAmountTxt}[EN]    ${InvestmentRSAmountTxt}[EN]
    #${InvestmentAmountTxt}[FR]    ${InvestmentInterestTxt}[FR]    ${InvestmentPrincipalAmountTxt}[FR]    ${InvestmentRSAmountTxt}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${InvestmentDateTxt}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg4}


Check Projet Avenir Screen View
    [Arguments]    ${arg1}
    #${ProjetAvenirScreenTitle}[EN]
    #${ProjetAvenirScreenTitle}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${ProjetAvenirAmountsSectionID}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${ProjetAvenirDatesSectionID}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${ProjetAvenirRedemptionSectionID}
    
    
Check investment product details view
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    #${InvestDetailsTitle}[EN]    ${InvestProductDetailsTxt}[EN]    ${InvestAmountsDetailsTxt}[EN]    ${InvestInterestDetailTxt}[EN]
    #${InvestDetailsTitle}[FR]    ${InvestProductDetailsTxt}[FR]    ${InvestAmountsDetailsTxt}[FR]    ${InvestInterestDetailTxt}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg4}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${InvestmentDateTxt}

Check Credit product details view
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${CreditDetailsSection}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NextDueDateSection}
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${InterestSection}
    Run Keyword And Continue On Failure    Scroll Down Until Element Visible    ${OutstandingAmountSection}



Check Securities account screen view
    [Arguments]    ${arg1}
    #${SecuritiesDetailsTitleTxt}[EN]
    #${SecuritiesDetailsTitleTxt}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${SecurityDetailsSectionTitle}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${SecurityDetailsSection}
