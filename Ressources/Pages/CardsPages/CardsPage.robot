*** Settings ***
Library     AppiumLibrary
Library     String
Library     Collections
Library     OperatingSystem
Resource    ../../AppVariables.robot
Resource    ../../AppRessources.robot
Resource    ../../GlobalKeywords.robot
Resource    CardsLocators.robot

*** Keywords ***

# ==============================================================================
# CHECK NO CARDS
# ==============================================================================

Check No Cards Message
    [Arguments]    ${arg1}    ${arg2}
    Try To Load Page View
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s


# ==============================================================================
# SWIPE KEYWORDS
# ==============================================================================

Swipe Card
    # Swipe horizontal pour naviguer entre les cartes du carousel
    Swipe    start_x=650    start_y=570    end_x=100    end_y=570

Swipe To Next Card
    # Swipe horizontal dans le carousel (entre les cartes)
    Swipe    start_x=900    start_y=570    end_x=180    end_y=570

Swipe Until End Of Content
    ${PreviousCardNumber}=    Get Element Attribute    ${CardAccountNumber}    text
    FOR    ${i}    IN RANGE    1    10
        Swipe Card
        Sleep    1
        ${CurrentCardNumber}=    Get Element Attribute    ${CardAccountNumber}    text
        Run Keyword If    '${CurrentCardNumber}' == '${PreviousCardNumber}'    Exit For Loop
        ${PreviousCardNumber}=    Set Variable    ${CurrentCardNumber}
    END
    Log To Console    Swipe done ${i} times

Check Deactivated Card Message
    [Arguments]    ${arg1}
    Wait Until Page Contains    ${arg1}    10s

Swipe Until Deactivated Card Displayed
    [Arguments]    ${label}
    FOR    ${i}    IN RANGE    1    15
        Sleep    2
        ${visible}=    Run Keyword And Return Status    Page Should Contain Text    ${label}
        IF    ${visible}
            Check Deactivated Card Message    ${label}
            RETURN
        END
        Swipe Card
    END
    Fail    Deactivated card not found after ${i} swipes
# ==============================================================================
# CHECK CARD VIEW — MUJRM-2712
# ==============================================================================

Check Card View
    Try To Load Page View
    # --- Carousel ---
    Wait Until Page Contains Element    ${CardLayout}
    Wait Until Page Contains Element    ${CardView}
    Wait Until Page Contains Element    ${CardBackgroundImageID}
    # --- Card face ---
    Wait Until Page Contains Element    ${CardPanID}
    Wait Until Page Contains Element    ${CardHolderNameID}
    Wait Until Page Contains Element    ${CardExpiryTitleID}
    Wait Until Page Contains Element    ${CardExpiryTextID}
    # --- Quick actions ---
    Wait Until Page Contains Element    ${CardTransactionsBtnID}
    Wait Until Page Contains Element    ${CardDetailsBtnID}
    # --- Section détails (visible sans scroll) ---
    Wait Until Page Contains Element    ${CardDetailsLayout}
    Wait Until Page Contains Element    ${CardTypeID}
    Wait Until Page Contains Element    ${CardBalanceTitleID}
    Wait Until Page Contains Element    ${CardBalanceID}
    Wait Until Page Contains Element    ${RelatedAccountLabelID}
    Wait Until Page Contains Element    ${RelatedAccountNumberID}
    # --- Lock / Unlock ---
    Wait Until Page Contains Element    ${LockCardLayout}
    Wait Until Page Contains Element    ${CardStatusTextID}
    Wait Until Page Contains Element    ${cardLockerSwitch}
    # --- Scroll vers le bas pour révéler les éléments below the fold ---
    Swipe    start_x=540    start_y=1500    end_x=540    end_y=700
    Sleep    1
    # --- Features (nécessitent un scroll) ---
    Wait Until Page Contains Element    ${SpendingLimitsLayout}
    Wait Until Page Contains Element    ${TravelCertificateLayout}
    Wait Until Page Contains Element    ${CardBenefitsLayout}


# ==============================================================================
# CARD BENEFITS — MUJRM-2838
# ==============================================================================
Swipe Until Cards Benefits Displayed
    [Arguments]    ${arg1}    ${arg2}
    FOR    ${i}    IN RANGE    1    10
        Sleep    1
        # Scroll bas pour révéler CardBenefitsLayout (below the fold)
        Swipe    start_x=540    start_y=1500    end_x=540    end_y=700
        Sleep    1
        ${element_visible}=    Run Keyword And Return Status
        ...    Wait Until Page Contains Element    ${CardBenefitsLayout}    3s
        Run Keyword If    ${element_visible}    Check Cards Benefits    ${arg1}    ${arg2}
        Run Keyword If    ${element_visible}    Exit For Loop
        # Pas trouvé → scroll haut + swipe vers carte suivante
        Swipe    start_x=540    start_y=700    end_x=540    end_y=1500
        Sleep    1
        Swipe To Next Card
        Sleep    2
    END
    Run Keyword If    not ${element_visible}
    ...    Log To Console    WARNING: No card with benefits found after ${i} swipes

Check Cards Benefits
    [Arguments]    ${arg1}    ${arg2}
    # Vérifier les textes du bouton sur la page Cards
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    # Cliquer sur le bouton → navigation vers la page Card Benefits
    Wait For Element Then Click    ${CardBenefitsLayout}
    # Page Card Benefits — vérifier la structure
    Wait Until Page Contains Element    ${BenefitsPageTitle}       10s
    Wait Until Page Contains Element    ${BenefitsRecyclerView}    10s
    Wait Until Page Contains Element    ${BenefitTitleID}          10s
    # Expand un benefit (accordion)
    Wait For Element Then Click    ${BenefitTitleID}
    Wait Until Page Contains Element    ${BenefitDescriptionID}    10s
    # Collapse
    Click Element    ${BenefitTitleID}


# ==============================================================================
# EXPIRED CARD — MUJRM-2836 / MUJRM-2835
# ==============================================================================

Check Expired Cards Error Details
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s

Swipe Until Expired Card Displayed
    [Arguments]    ${expired_label}    ${error_title}    ${error_text}
    FOR    ${i}    IN RANGE    1    15
        Sleep    2
        ${visible}=    Run Keyword And Return Status    Page Should Contain Text    ${expired_label}
        IF    ${visible}
            Check Expired Cards Error Details    ${error_title}    ${error_text}
            RETURN
        END
        Swipe Card
    END
    Fail    Expired card not found after ${i} swipes

# ==============================================================================
# LOCK / UNLOCK CARD — MUJRM-2801
# ==============================================================================

Toggle Button And Verify Messages
    [Documentation]    Check the button state and run the appropriate keyword
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    ${button_enabled}=    Get Element Attribute    ${cardLockerSwitch}    checked
    Run Keyword If    '${button_enabled}' == 'false'
    ...    Handle Initially Disabled Button    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Run Keyword If    '${button_enabled}' == 'true'
    ...    Handle Initially Enabled Button    ${arg1}    ${arg2}    ${arg3}    ${arg4}

Handle Initially Disabled Button
    [Documentation]    If locker button is deactivated, check messages then activate the button
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Log To Console    Button is initially deactivated.
    Verify Disabled State    ${arg1}    ${arg2}
    Wait For Element Then Click    ${cardLockerSwitch}
    Verify Enabled State    ${arg3}    ${arg4}

Handle Initially Enabled Button
    [Documentation]    If locker button is activated, check messages then deactivate the button
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Log To Console    Button is initially activated.
    Verify Enabled State    ${arg3}    ${arg4}
    Wait For Element Then Click    ${cardLockerSwitch}
    Verify Disabled State    ${arg1}    ${arg2}

Verify Disabled State
    [Documentation]    Check messages when button is disabled (unlocked)
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    ${button_disabled}=    Get Element Attribute    ${cardLockerSwitch}    checked
    Should Be Equal    ${button_disabled}    false

Verify Enabled State
    [Documentation]    Check messages when button is enabled (locked)
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    ${button_enabled}=    Get Element Attribute    ${cardLockerSwitch}    checked
    Should Be Equal    ${button_enabled}    true


Check Transactions View
    Wait Until Page Contains Element    ${TransactionsLogo}
    Wait Until Page Contains Element    ${TransactionsAccountName}
    Wait Until Page Contains Element    ${TransactionsAccountNumber}
    Wait Until Page Contains Element    ${AccountDetailsBtn}
