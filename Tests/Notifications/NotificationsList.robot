*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Test Cases ***
No Notifications view
    Run Keyword And Continue On Failure    Login    en    US    ${NoProductsUser3}[username]    ${NoProductsUser3}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NotificationIcon}
    Run Keyword And Continue On Failure    No notifications messages    ${NoNotificationsViewTitle}[EN]
    ...    ${NoNotificationsViewMessage}[EN]
    Close All

No Notifications view - French formatting
    Run Keyword And Continue On Failure    Login    fr    FR    ${NoProductsUser3}[username]
    ...    ${NoProductsUser3}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NotificationIcon}
    Run Keyword And Continue On Failure    No notifications messages    ${NoNotificationsViewTitle}[FR]    
    ...    ${NoNotificationsViewMessage}[FR]
    Close All


Display Notifications List and access to account selection for notification management
    Run Keyword And Continue On Failure    Login    en    US    ${User1}[username]    ${User1}[password]    
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NotificationIcon}
    #MUJRM-2935 : I want to have a list of notifications
    Run Keyword And Continue On Failure    Check Notification Center elements
    #MUJRM-2932 : Able to access to the details of a notification from the notifications list
    Run Keyword And Continue On Failure    Click on the first Read/Unread Notification
    Run Keyword And Continue On Failure    Check Notification details
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BackFromNotificationsListBtn}
    #MUJRM-2939 : Able to manage my notifications preferences
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Check More Menu Elements And Texts    ${MoreMenuTitleTxt}[EN]    
    ...    ${MyServicesSectionTitleTxt}[EN]    ${MyPaymentsTitleTxt}[EN]    ${SimulateMyLoansTitleTxt}[EN]    
    ...    ${SettingsSectionTitleTxt}[EN]    ${NotificationsManagementTitleTxt}[EN]    ${ManageMyBiometricsTitleTxt}[EN]    
    ...    ${FindUsTitleTxt}[EN]    ${ContactUsTitleTxt}[EN]    ${LogoutTitleTxt}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ManageMyNotificationsSubmenu}
    Run Keyword And Continue On Failure    sleep    2
    Run Keyword And Continue On Failure    Check Select account for notification management view    
    ...    ${NotificationManagementTxt}[EN]    ${ChooseAnAccountLabelTxt}[EN]    ${CurrentAccountsTxt}[EN]
    Run Keyword And Continue On Failure    Check Notification Buttons State    ${DisableAllNotifPopUpTitle}[EN]    
    ...    ${DisableAllNotifPopUpMessage}[EN]
    Run Keyword And Continue On Failure    Check Notification Buttons State    ${DisableAllNotifPopUpTitle}[EN]    
    ...    ${DisableAllNotifPopUpMessage}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseBtn}
    Run Keyword And Continue On Failure    Check More Menu Elements And Texts    ${MoreMenuTitleTxt}[EN]    
    ...    ${MyServicesSectionTitleTxt}[EN]    ${MyPaymentsTitleTxt}[EN]    ${SimulateMyLoansTitleTxt}[EN]    
    ...    ${SettingsSectionTitleTxt}[EN]    ${NotificationsManagementTitleTxt}[EN]    ${ManageMyBiometricsTitleTxt}[EN]    
    ...    ${FindUsTitleTxt}[EN]    ${ContactUsTitleTxt}[EN]    ${LogoutTitleTxt}[EN]
    Close All

Display Notifications List and access to account selection for notification management - french formatting
    Run Keyword And Continue On Failure    Login    fr    FR    ${User1}[username]    ${User1}[password]    
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NotificationIcon}
    #MUJRM-2938 : Frensh Formatting of MUJRM-2935
    Run Keyword And Continue On Failure    Check Notification Center elements
    #MUJRM-2933 : Frensh Formatting of MUJRM-2932
    Run Keyword And Continue On Failure    Click on the first Read/Unread Notification
    Run Keyword And Continue On Failure    Check Notification details
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${backBtn}
    #MUJRM-2941 : Frensh Formatting of MUJRM-2939
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BackFromNotificationsListBtn}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Check More Menu Elements And Texts    ${MoreMenuTitleTxt}[FR]    
    ...    ${MyServicesSectionTitleTxt}[FR]    ${MyPaymentsTitleTxt}[FR]    ${SimulateMyLoansTitleTxt}[FR]    
    ...    ${SettingsSectionTitleTxt}[FR]    ${NotificationsManagementTitleTxt}[FR]    ${ManageMyBiometricsTitleTxt}[FR]    
    ...    ${FindUsTitleTxt}[FR]    ${ContactUsTitleTxt}[FR]    ${LogoutTitleTxt}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ManageMyNotificationsSubmenu}
    Run Keyword And Continue On Failure    sleep    2
    Run Keyword And Continue On Failure    Check Select account for notification management view
    ...    ${NotificationManagementTxt}[FR]    ${ChooseAnAccountLabelTxt}[FR]    ${CurrentAccountsTxt}[FR]
    Run Keyword And Continue On Failure    Check Notification Buttons State    ${DisableAllNotifPopUpTitle}[FR]    
    ...    ${DisableAllNotifPopUpMessage}[FR]
    Run Keyword And Continue On Failure    Check Notification Buttons State    ${DisableAllNotifPopUpTitle}[FR]    
    ...    ${DisableAllNotifPopUpMessage}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CloseBtn}
    Run Keyword And Continue On Failure    Check More Menu Elements And Texts    ${MoreMenuTitleTxt}[FR]    
    ...    ${MyServicesSectionTitleTxt}[FR]    ${MyPaymentsTitleTxt}[FR]    ${SimulateMyLoansTitleTxt}[FR]    
    ...    ${SettingsSectionTitleTxt}[FR]    ${NotificationsManagementTitleTxt}[FR]    ${ManageMyBiometricsTitleTxt}[FR]    
    ...    ${FindUsTitleTxt}[FR]    ${ContactUsTitleTxt}[FR]    ${LogoutTitleTxt}[FR]
    Close All



*** Keywords ***

Check Notification Buttons State
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AllowNotificationsSwitcher}
    ${AllowAllNotif} =    Get Element Attribute    ${AllowNotificationsSwitcher}    checked
    Run Keyword If    '${AllowAllNotif}' == 'true'    Handle Allow All Notifications Disabled    ${arg1}    ${arg2}
    Run Keyword If    '${AllowAllNotif}' == 'false'    Handle Allow All Notifications Enabled

Handle Allow All Notifications Disabled
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Check Debit/Credit Notifications and Amount label visibility when all notification enabled    
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AllowNotificationsSwitcher}
    Run Keyword And Continue On Failure    Disable All notifications pop up    ${arg1}    ${arg2}    ${CancelBtn}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${AllowNotificationsSwitcher}    checked    ${True}    
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AllowNotificationsSwitcher}
    Run Keyword And Continue On Failure    Disable All notifications pop up    ${arg1}    ${arg2}    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AllowNotificationsSwitcher}    10s
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${AllowNotificationsSwitcher}    checked    ${False}
    Run Keyword And Continue On Failure    Check Debit/Credit Notifications and Amount label visibility when all notification disabled

Handle Allow All Notifications Enabled
    Run Keyword And Continue On Failure    Check Debit/Credit Notifications and Amount label visibility when all notification disabled
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AllowNotificationsSwitcher}
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Check Debit/Credit Notifications status    ${True}    ${True}
    Run Keyword And Continue On Failure    Disable All Notifications when disabling Debit/Credit Notifications
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AllowNotificationsSwitcher}
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Check Debit/Credit Notifications status    ${True}    ${True}


Disable All Notifications when disabling Debit/Credit Notifications
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AllowDebitNotificationsSwitcher}
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Check Debit/Credit Notifications status    ${False}    ${True}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AllowDebitNotificationsSwitcher}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AllowCreditNotificationsSwitcher}
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Check Debit/Credit Notifications status    ${True}    ${False}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AllowDebitNotificationsSwitcher}
    Run Keyword And Continue On Failure    Sleep    2
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${AllowNotificationsSwitcher}    Checked    ${False}
    Run Keyword And Continue On Failure    Check Debit/Credit Notifications and Amount label visibility when all notification disabled
    


        
Check Debit/Credit Notifications status
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${AllowDebitNotificationsSwitcher}    checked    ${arg1}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${AllowCreditNotificationsSwitcher}    checked    ${arg2}

Disable All notifications pop up
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    10s
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${arg3}

Check Debit/Credit Notifications and Amount label visibility when all notification disabled
    Run Keyword And Continue On Failure    Wait Until Page Does Not Contain Element    ${AllowCreditNotificationsSwitcher}    10s        
    Run Keyword And Continue On Failure    Wait Until Page Does Not Contain Element    ${AllowDebitNotificationsSwitcher}    10s    
    Run Keyword And Continue On Failure    Wait Until Page Does Not Contain Element    ${SetNotificationsAmountLabel}    10s
        
Check Debit/Credit Notifications and Amount label visibility when all notification enabled
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AllowCreditNotificationsSwitcher}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AllowDebitNotificationsSwitcher}    10s                                                                                                10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${SetNotificationsAmountLabel}        10s

Check Notification Center elements
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${NotificationsCenterTitleTxt}    10s
#    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MarkNotificationsReadBtn}    10s
#    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NotificationsSettingsBtn}    10s
    
    
Click on the first Read/Unread Notification
    ${NotificationUnread}=    Run Keyword And Return Status    Wait Until Page Contains Element    ${1stNotificationMarkedAsUnread}
    Run Keyword If    ${NotificationUnread}    Click Element    ${1stNotificationMarkedAsUnread}
    ...    ELSE    Click Element    ${1stNotificationMarkedAsRead}


Check Notification details
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NotificationDetailsIcon}    10s     
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NotificationDetailsTitle}    10s        
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NotificationDetailsDescription}    10s
    
    
Check Select account for notification management view
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg3}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NotificationsAccountSelection}    10s
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NotificationsFirstAccount}
    
    
No notifications messages
    [Arguments]    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg2}    10s