*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Library    Process
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
Search for beneficiary
    #MUJRM-2640 : Able to search in my contacts list
    Run Keyword And Continue On Failure    Login    en    US    ${User1}[username]    ${User1}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${Transfers}
    Run Keyword And Continue On Failure    Wait for element then click    ${BeneficiariesSubmenu}
    Run Keyword And Continue On Failure    Wait for element then click    ${FindContactBtnId}
    Run Keyword And Continue On Failure    Search contact    abcd
    Run Keyword And Continue On Failure    No contact found view    ${NoContactFoundErrorText}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ClearSearchFieldBtn}
    Run Keyword And Continue On Failure    Search contact    Test
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ContactFoundBySearch}
    Run Keyword And Continue On Failure    Check Contact view details    ${BenefAccountViewDetailsTitle}[EN]
    ...    ${BenefNameTitle}[EN]    ${BenefAccountNumberTitle}[EN]
    Close All


Contact journey : Display, Edit, Delete and Add contact
    Run Keyword And Continue On Failure    Login Without Reset    en    US
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${Transfers}
    Run Keyword And Continue On Failure    Wait for element then click    ${BeneficiariesSubmenu}
    #MUJRM-2639 : A contacts list is displayed
    Run Keyword And Continue On Failure    Check beneficiaries list view    ${BeneficiariesSubmenuTitleTxt}[EN]
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TestContactNameID}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TestContactAccountNumberID}
    #MJRM-2641 : Able to view my contact details
    Run Keyword And Continue On Failure    Check Contact Name And Account Number    ${TestContactNameID}
    ...    ${TestContactAccountNumberID}    ${TestContact}    ${BenefAccountViewDetailsTitle}[EN]
    ...    ${BenefNameTitle}[EN]    ${BenefAccountNumberTitle}[EN]    ${BenefValues}[Name]    ${BenefValues}[AccountNumber]
    #MUJRM-2646 : Able to edit the details of an existing contact
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${TestContact}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${EditContactBtn}
    Run Keyword And Continue On Failure    New Benef Attributes    ${UpdatedBenefValues}[Name]
    ...    ${UpdatedBenefValues}[AccountNumber]
    Run Keyword And Continue On Failure    Check Contact Name And Account Number    ${NewBenefNameField}
    ...    ${NewBenefAccountNumberField}    ${BenefAccountViewDetailsTitle}[EN]
    ...    ${BenefNameTitle}[EN]    ${BenefAccountNumberTitle}[EN]    ${UpdatedBenefValues}[Name]
    ...    ${UpdatedBenefValues}[AccountNumber]
    #MUJRM-2645 : Able to delete an existing contact
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DeleteContactBtn}
    Run Keyword And Continue On Failure    Cancel / Confirm Delete Benef    ${DeleteBenefConfirmationPopUpTitle}[EN]
    ...    ${DeleteBenefConfirmationPopUpMessage}[EN]    ${CancelBtn}
    Run Keyword And Continue On Failure    Check Contact view details    ${BenefAccountViewDetailsTitle}[EN]
    ...    ${BenefNameTitle}[EN]    ${BenefAccountNumberTitle}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DeleteContactBtn}
    Run Keyword And Continue On Failure    Cancel / Confirm Delete Benef    ${DeleteBenefConfirmationPopUpTitle}[EN]
    ...    ${DeleteBenefConfirmationPopUpMessage}[EN]    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Beneficiary Succefully Deleted    ${BenefSuccessfullyDeleted}[EN]
    ...    ${BeneficiariesSubmenuTitleTxt}[EN]
    #MUJRM-2644 : Able to be create a new contact
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AddContactBtnView}
    Run Keyword And Continue On Failure    New Benef Attributes    ${BenefValues}[Name]    ${BenefValues}[AccountNumber]
    Run Keyword And Continue On Failure    Check Contact Name And Account Number    ${NewBenefNameField}
    ...    ${NewBenefAccountNumberField}    ${BenefAccountViewDetailsTitle}[EN]
    ...    ${BenefNameTitle}[EN]    ${BenefAccountNumberTitle}[EN]    ${BenefValues}[Name]    ${BenefValues}[AccountNumber]
    Run Keyword And Continue On Failure    Click Element    ${BackCloseAnyContactSubmenu}
    Run Keyword And Continue On Failure    Page Should Contain Element    ${TestContact}
    Close All

Search for beneficiary - French formatting
    #MUJRM-2640 : Able to search in my contacts list
    Run Keyword And Continue On Failure    Login Without Reset    fr    FR
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${Transfers}
    Run Keyword And Continue On Failure    Wait for element then click    ${BeneficiariesSubmenu}
    Run Keyword And Continue On Failure    Wait for element then click    ${FindContactBtnId}
    Run Keyword And Continue On Failure    Search contact    abcd
    Run Keyword And Continue On Failure    No contact found view    ${NoContactFoundErrorText}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ClearSearchFieldBtn}
    Run Keyword And Continue On Failure    Search contact    Test
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ContactFoundBySearch}
    Run Keyword And Continue On Failure    Check Contact view details    ${BenefAccountViewDetailsTitle}[FR]
    ...    ${BenefNameTitle}[FR]    ${BenefAccountNumberTitle}[FR]
    Close All

Contact journey : Display, Edit, Delete and Add contact - French formatting
    Run Keyword And Continue On Failure    Login Without Reset    fr    FR
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${Transfers}
    Run Keyword And Continue On Failure    Wait for element then click    ${BeneficiariesSubmenu}
    #MUJRM-2639 : A contacts list is displayed
    Run Keyword And Continue On Failure    Check beneficiaries list view    ${BeneficiariesSubmenuTitleTxt}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TestContactNameID}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${TestContactAccountNumberID}
    #MJRM-2641 : Able to view my contact details
    Run Keyword And Continue On Failure    Check Contact Name And Account Number    ${TestContactNameID}
    ...    ${TestContactAccountNumberID}    ${TestContact}    ${BenefAccountViewDetailsTitle}[EN]
    ...    ${BenefNameTitle}[EN]    ${BenefAccountNumberTitle}[EN]    ${BenefValues}[Name]    ${BenefValues}[AccountNumber]
    #MUJRM-2646 : Able to edit the details of an existing contact
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${TestContact}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${EditContactBtn}
    Run Keyword And Continue On Failure    New Benef Attributes    ${UpdatedBenefValues}[Name]
    ...    ${UpdatedBenefValues}[AccountNumber]
    Run Keyword And Continue On Failure    Check Contact Name And Account Number    ${NewBenefNameField}
    ...    ${NewBenefAccountNumberField}    ${BenefAccountViewDetailsTitle}[FR]
    ...    ${BenefNameTitle}[FR]    ${BenefAccountNumberTitle}[FR]    ${UpdatedBenefValues}[Name]
    ...    ${UpdatedBenefValues}[AccountNumber]
    #MUJRM-2645 : Able to delete an existing contact
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DeleteContactBtn}
    Run Keyword And Continue On Failure    Cancel / Confirm Delete Benef    ${DeleteBenefConfirmationPopUpTitle}[FR]
    ...    ${DeleteBenefConfirmationPopUpMessage}[FR]    ${CancelBtn}
    Run Keyword And Continue On Failure    Check Contact view details    ${BenefAccountViewDetailsTitle}[FR]
    ...    ${BenefNameTitle}[FR]    ${BenefAccountNumberTitle}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DeleteContactBtn}
    Run Keyword And Continue On Failure    Cancel / Confirm Delete Benef    ${DeleteBenefConfirmationPopUpTitle}[FR]
    ...    ${DeleteBenefConfirmationPopUpMessage}[FR]    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Beneficiary Succefully Deleted    ${BenefSuccessfullyDeleted}[FR]
    ...    ${BeneficiariesSubmenuTitleTxt}[FR]
    #MUJRM-2644 : Able to be create a new contact
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AddContactBtnView}
    Run Keyword And Continue On Failure    New Benef Attributes    ${BenefValues}[Name]    ${BenefValues}[AccountNumber]
    Run Keyword And Continue On Failure    Check Contact Name And Account Number    ${NewBenefNameField}
    ...    ${NewBenefAccountNumberField}    ${BenefAccountViewDetailsTitle}[FR]
    ...    ${BenefNameTitle}[FR]    ${BenefAccountNumberTitle}[FR]    ${BenefValues}[Name]    ${BenefValues}[AccountNumber]
    Run Keyword And Continue On Failure    Click Element    ${BackCloseAnyContactSubmenu}
    Run Keyword And Continue On Failure    Page Should Contain Element    ${TestContact}
    Close All

*** Keywords ***

Check beneficiaries list view
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${FindContactBtnId}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AddContactBtnView}


Check Contact name and Account number
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}    ${arg7}
    ${BenefName}=  Get Element Attribute    ${arg1}    text
    ${BenefAccountNumber}=  Get Element Attribute    ${arg2}    text
#    Run Keyword And Continue On Failure    Press Keycode    4
    Run Keyword And Continue On Failure    Hide Keyboard
#    Run Keyword And Continue On Failure    Wait For Element Then Click    ${arg3}
    Run Keyword And Continue On Failure    sleep  2
    Run Keyword And Continue On Failure    Check Contact view details    ${arg3}    ${arg4}    ${arg5}
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${BenefName}    ${arg6}
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${BenefAccountNumber}    ${arg7}
    
Check Contact view details
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${EditContactBtn}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DeleteContactBtn}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${ContactViewTitleID}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg3}    10s

   
No contact found view
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NoContactFoundErrorIcon}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NoContactFoundErrorTitleID}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${NoContactFoundErrorTitleID}    Text    ${arg1}
    

Search contact
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${SearchContactField}
    Run Keyword And Continue On Failure    Input Text    ${SearchContactField}    ${arg1}

New Benef attributes
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NewBenefNameField}
    Run Keyword And Continue On Failure    Input Text    ${NewBenefNameField}    ${arg1}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NewBenefAccountNumberField}
    Run Keyword And Continue On Failure    Clear Text    ${NewBenefAccountNumberField}
    Run Keyword And Continue On Failure    Input Text    ${NewBenefAccountNumberField}    ${arg2}

New Benef Account Number
    [Arguments]    ${arg1}    
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NewBenefAccountNumberField}
    Run Keyword And Continue On Failure    Clear Text    ${NewBenefAccountNumberField}
    Run Keyword And Continue On Failure    Input Text    ${NewBenefAccountNumberField}    ${arg1}

Cancel / Confirm Delete Benef
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    10s
    Run Keyword And Continue On Failure    Click Element    ${arg3}
    
Beneficiary succefully Deleted
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Check beneficiaries list view    ${arg2}
    Run Keyword And Continue On Failure    Page Should Not Contain Element    ${TestContact}

