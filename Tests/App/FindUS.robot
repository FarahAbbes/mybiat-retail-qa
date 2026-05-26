*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Library    Process
#Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/GlobalKeywords.robot

*** Variables ***
${Maps_Package}    com.google.android.apps.maps
${Maps_Activity}    com.google.android.maps.MapsActivity
&{AllowMapsPermissionTitle}    EN=Allow Maps to access this device’s location?    FR=Autoriser l'appli Maps à accéder à la position de cet appareil ?
${MapsRelocateBtn}    xpath=//android.widget.FrameLayout[@content-desc="Re-center map to your location" or @content-desc="Recentrer le plan sur votre position"]/android.widget.FrameLayout/android.widget.FrameLayout[2]/android.widget.ImageView


*** Test Cases ***
Adopt the journey places - Find US
    Run Keyword And Continue On Failure    Allow Permission in Maps    en    US    ${AllowMapsPermissionTitle}[EN]
    Run Keyword And Continue On Failure    Login    en    US    ${User1}[username]    ${User1}[password]    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${FindUsSubmenu}
    #MUJRM-2760 : Asking to Allow the geolocation (Refuse)
    Run Keyword And Continue On Failure    Deny permission One time from App    ${LocationPermissionPopUpTitle}[EN]    ${DenyPermission}    ${ConfirmDenyPermissionPopUpTitleTxt}[EN]
    Run Keyword And Continue On Failure    Check by default displayed ATMs
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BackToMoreMenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${FindUsSubmenu}
    Run Keyword And Continue On Failure    Asking for activate location    ${ConfirmDenyPermissionPopUpTitleTxt}[EN]
    #MUJRM-2760 : Asking to Allow the geolocation (Allow)
    Run Keyword And Continue On Failure    Allow once permission One time from App    ${SettingsBtnTxt}[EN]
    Run Keyword And Continue On Failure    Check located ATM's
    #MUJRM-2763 : Showing Branches / ATM details
    Run Keyword And Continue On Failure    Show branch details
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DirectionBtnID}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MapsNavigationWelcomeScreenTitleID}
    Run Keyword And Continue On Failure    sleep  2
    Close All


Adopt the journey places - Find US - French Formatting
    #MUJRM-2764 : French formatting
    Run Keyword And Continue On Failure    Allow Permission in Maps    fr    FR    ${AllowMapsPermissionTitle}[FR]
    Run Keyword And Continue On Failure    Login    fr    FR    ${User1}[username]    ${User1}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${FindUsSubmenu}
    Run Keyword And Continue On Failure    Deny permission One time from App    ${LocationPermissionPopUpTitle}[FR]    ${DenyPermission}    ${ConfirmDenyPermissionPopUpTitleTxt}[FR]
    Run Keyword And Continue On Failure    Check by default displayed ATMs
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BackToMoreMenu}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${FindUsSubmenu}
    Run Keyword And Continue On Failure    Asking for activate location    ${ConfirmDenyPermissionPopUpTitleTxt}[FR]
    Run Keyword And Continue On Failure    Allow once permission One time from App    ${SettingsBtnTxt}[FR]
    Run Keyword And Continue On Failure    Check located ATM's
    Run Keyword And Continue On Failure    Show branch details
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${DirectionBtnID}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MapsNavigationWelcomeScreenTitleID}
    Run Keyword And Continue On Failure    sleep  2
    Run Keyword And Continue On Failure    Close All


*** Keywords ***

Check location pop up permission
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${WhileUsingAppPermission}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${OneTimePermission}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${DenyPermission}

Open Maps
	#${arg1}="fr" ou "en"     ${arg2}="FR" ou "US"
	[Arguments]     ${arg1}     ${arg2}
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM_NAME}    language=${arg1}    locale=${arg2}    platformVersion=${PLATFORM_VERSION}    deviceName=${DEVICE_NAME}
    ...       appPackage=${Maps_Package}    appActivity=${Maps_Activity}


Allow Permission in Maps
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Run Keyword And Continue On Failure    Run Process    cmd  /c    adb emu geo fix 10.23756 36.83364
    Run Keyword And Continue On Failure    sleep  4
    Run Keyword And Continue On Failure    Open Maps    ${arg1}    ${arg2}
    Run Keyword And Continue On Failure    sleep  2
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${MapsRelocateBtn}
    Run Keyword And Continue On Failure    Check location pop up permission    ${arg3}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${OneTimePermission}
    Run Keyword And Continue On Failure    sleep  5
    Run Keyword And Continue On Failure    Close Application

Deny permission One time from App
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    #${arg4}
    Run Keyword And Continue On Failure    Check location pop up permission    ${arg1}
    Run Keyword And Continue On Failure    Click Element    ${arg2}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg3}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${CancelBtn}
    ${retryPermission}=    Run Keyword And Return Status    Element Should Be Visible    ${arg1}
    Run Keyword And Continue On Failure    Run Keyword If    ${retryPermission}    Deny permission One time from App    ${arg1}    ${arg2}    ${arg3}
#    Wait Until Page Contains    ${arg4}

Allow once permission One time from App
    [Arguments]    ${arg1}
    ${FromSettings}=    Run Keyword And Return Status    Page Should Contain Text    ${arg1}
    Run Keyword And Continue On Failure    Run Keyword If    ${FromSettings}    Allow permission from settings
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${OneTimePermission}

Allow permission from settings
    [Arguments]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AutorisationFromMyBIATSettings}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${LocationFromMyBIATSettings}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AskEveryTimeRadioBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ExternBackBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ExternBackBtn}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ExternBackBtn}

Check by default displayed ATMs
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${SiegeTunisATM}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AgenceHafsia}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AgenceMedina}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AgenceAvenueDeCarthageTM}

Check located ATM's
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AgenceLAC1}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${AgenceBOUHAIRA}

Asking for activate location
    [Arguments]    ${arg1}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${arg1}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ConfirmBtn}


Show branch details
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${AgenceBOUHAIRA}
    Run Keyword And Continue On Failure    Check Branch View Elements
    Run Keyword And Continue On Failure    Check different hourly details



Check branch view elements
    Wait Until Page Contains Element    ${BranchNameID}
    Wait Until Page Contains Element    ${BranchAddressID}
    Wait Until Page Contains Element    ${DirectionBtnID}

Check different hourly details
    Wait Until Page Contains Element    ${WinterHoursTitleID}
    Wait Until Page Contains Element    ${RamadanHoursTitleID}
    Wait Until Page Contains Element    ${SummerHoursTitleID}
    Wait Until Page Contains Element    ${DayID}
    Wait Until Page Contains Element    ${HoursID}
