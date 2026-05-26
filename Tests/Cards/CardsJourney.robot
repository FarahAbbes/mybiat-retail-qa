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
No cards error screen
    #MUJRM-2713 : I want to have a specific message when I do not have any card
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${Cards}
    Check No cards message    ${NoCardsErrorTitle}[EN]    ${NoCardsErrorMessage}[EN]
    Close All
Display card and different status
    [Teardown]    Close All
    Login Without Reset    en    US
    Access To Submenu From Bottom Toolbar    ${Products}
    Wait For Element Then Click    ${Cards}[EN]

    # MUJRM-2712 : Display cards
    Check Card View

    # MUJRM-2838 : Card benefits
    Swipe Until Cards Benefits Displayed
    ...    ${CardBenefitsLayoutTitleTxt}[EN]
    ...    ${CardBenefitsLayoutDescriptionTxt}[EN]
    Wait For Element Then Click    ${ArrowBack}

    # MUJRM-2836 : Expired card
    Swipe Until Expired Card Displayed
    ...    ${ExpiredTxt}[EN]
    ...    ${ExpiredErrorTitle}[EN]
    ...    ${ExpiredErrorTxt}[EN]

    # MUJRM-2835 : Scroll to end
    Swipe Until End Of Content

    # MUJRM-2801 : Lock/Unlock (must be on an active card)
    Toggle Button And Verify Messages
    ...    ${LockUnlockCardTitle}[ENUnlocked]    ${TapToLockUnlockCardTitle}[ENToLock]
    ...    ${LockUnlockCardTitle}[ENLocked]      ${TapToLockUnlockCardTitle}[ENToUnlock]
    Toggle Button And Verify Messages
    ...    ${LockUnlockCardTitle}[ENUnlocked]    ${TapToLockUnlockCardTitle}[ENToLock]
    ...    ${LockUnlockCardTitle}[ENLocked]      ${TapToLockUnlockCardTitle}[ENToUnlock]

No cards error screen - French formatting
    #MUJRM-2714 : Frensh Formatting of : MUJRM-2713
    Login Without Reset    fr    FR
    Access To Submenu From Bottom Toolbar    ${Products}
    Wait For Element Then Click    ${Cards}[FR]
    Check No cards message    ${NoCardsErrorTitle}[FR]    ${NoCardsErrorMessage}[FR]
    Close All

Display card and different status- frensh formatting

    Login Without Reset    fr    FR
    Access To Submenu From Bottom Toolbar    ${Products}
    Wait For Element Then Click    ${Cards}[FR]

    # MUJRM-2712 : Afficher les cartes
    Check Card View

    # MUJRM-2838 : Avantages de la carte
    Swipe Until Cards Benefits Displayed
    ...    ${CardBenefitsLayoutTitleTxt}[FR]
    ...    ${CardBenefitsLayoutDescriptionTxt}[FR]
    Wait For Element Then Click    ${ArrowBack}

    # MUJRM-2836 : Carte expirée
    Swipe Until Expired Card Displayed
    ...    ${ExpiredTxt}[FR]
    ...    ${ExpiredErrorTitle}[FR]
    ...    ${ExpiredErrorTxt}[FR]

    # MUJRM-2835 : Scroll jusqu'à la fin
    Swipe Until End Of Content

    # MUJRM-2801 : Bloquer/Débloquer (doit être sur une carte active)
    Toggle Button And Verify Messages
    ...    ${LockUnlockCardTitle}[FRUnlocked]    ${TapToLockUnlockCardTitle}[FRToLock]
    ...    ${LockUnlockCardTitle}[FRLocked]      ${TapToLockUnlockCardTitle}[FRToUnlock]
    Toggle Button And Verify Messages
    ...    ${LockUnlockCardTitle}[FRUnlocked]    ${TapToLockUnlockCardTitle}[FRToLock]
    ...    ${LockUnlockCardTitle}[FRLocked]      ${TapToLockUnlockCardTitle}[FRToUnlock]

