*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
More Menu Items Logout process and Limited access
    #MUJRM-2620 : I want to access to the more menu*
    #MUJRM-2971 : The More MENU IS UPDATED
    Run Keyword And Continue On Failure    Login    en    US    ${user1}[username]
    ...    ${user1}[password]    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Check More Menu Elements And Texts    ${MoreMenuTitleTxt}[EN]
    ...    ${MyServicesSectionTitleTxt}[EN]    ${MyPaymentsTitleTxt}[EN]    ${SimulateMyLoansTitleTxt}[EN]
    ...    ${SettingsSectionTitleTxt}[EN]    ${NotificationsManagementTitleTxt}[EN]    ${ManageMyBiometricsTitleTxt}[EN]
    ...    ${FindUsTitleTxt}[EN]    ${ContactUsTitleTxt}[EN]    ${LogoutTitleTxt}[EN]
    #MUJRM-2621 : I want to log out of the application
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[EN]
    ...    ${LogoutPopUpMessage}[EN]    ${CancelBtn}
    Run Keyword And Continue On Failure    Check More Menu Elements And Texts    ${MoreMenuTitleTxt}[EN]
    ...    ${MyServicesSectionTitleTxt}[EN]    ${MyPaymentsTitleTxt}[EN]    ${SimulateMyLoansTitleTxt}[EN]
    ...    ${SettingsSectionTitleTxt}[EN]    ${NotificationsManagementTitleTxt}[EN]    ${ManageMyBiometricsTitleTxt}[EN]
    ...    ${FindUsTitleTxt}[EN]    ${ContactUsTitleTxt}[EN]    ${LogoutTitleTxt}[EN]
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[EN]
    ...    ${LogoutPopUpMessage}[EN]    ${ConfirmBtn}
    Close All

Limited Access
    #MUJRM-2878 : Informative messages is displayed when I am on a limited access
    Run Keyword And Continue On Failure    Login    en    US    ${user_minimalist}[username]
    ...    ${user_minimalist}[password]    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Limited Access Texts    ${LimitedAccessTitleTxt}[EN]
    ...    ${LimitedAccessMessageTxt}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmBtn}
    Close All

More Menu Items Logout process and Limited access (French formatting)
    #MUJRM-2879 : Frensh Formatting
    #MUJRM-2973 : Frensh Formatting of MUJRM-2971
    Run Keyword And Continue On Failure    Login    fr    FR    ${user1}[username]    ${user1}[password]    
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Check More Menu Elements And Texts    ${MoreMenuTitleTxt}[FR]
    ...    ${MyServicesSectionTitleTxt}[FR]    ${MyPaymentsTitleTxt}[FR]    ${SimulateMyLoansTitleTxt}[FR]    
    ...    ${SettingsSectionTitleTxt}[FR]    ${NotificationsManagementTitleTxt}[FR]    ${ManageMyBiometricsTitleTxt}[FR]    
    ...    ${FindUsTitleTxt}[FR]    ${ContactUsTitleTxt}[FR]    ${LogoutTitleTxt}[FR]
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[FR]    
    ...    ${LogoutPopUpMessage}[FR]    ${CancelBtn}
    Run Keyword And Continue On Failure    Check More Menu Elements And Texts    ${MoreMenuTitleTxt}[FR]    
    ...    ${MyServicesSectionTitleTxt}[FR]    ${MyPaymentsTitleTxt}[FR]    ${SimulateMyLoansTitleTxt}[FR]    
    ...    ${SettingsSectionTitleTxt}[FR]    ${NotificationsManagementTitleTxt}[FR]    ${ManageMyBiometricsTitleTxt}[FR]    
    ...    ${FindUsTitleTxt}[FR]    ${ContactUsTitleTxt}[FR]    ${LogoutTitleTxt}[FR]
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[FR]
    ...    ${LogoutPopUpMessage}[FR]    ${ConfirmBtn}
    Close All
    
Limited Access - French formatting   
    Run Keyword And Continue On Failure    Login    fr    FR    ${user_minimalist}[username]    
    ...    ${user_minimalist}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MyPaymentsSubmenu}
    Run Keyword And Continue On Failure    Limited Access Texts    ${LimitedAccessTitleTxt}[FR]    
    ...    ${LimitedAccessMessageTxt}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmBtn}
    Close All



