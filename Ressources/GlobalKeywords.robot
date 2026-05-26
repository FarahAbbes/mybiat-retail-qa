*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
Library    Process
Resource  ../Ressources/AppVariables.robot
Resource  ../Ressources/AppRessources.robot

*** Keywords ***

Open mybiat
	#${arg1}="fr" ou "en"     ${arg2}="FR" ou "US"
	[Arguments]     ${arg1}     ${arg2}
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM_NAME}    automationName=${AUTOMATION_NAME}    language=${arg1}    locale=${arg2}    platformVersion=${PLATFORM_VERSION}    deviceName=${DEVICE_NAME}
    ...       appPackage=${App_Package}    appActivity=${App_Activity}

Open mybiat without reset
	#${arg1}="fr" ou "en"     ${arg2}="FR" ou "US"
	[Arguments]     ${arg1}     ${arg2}
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM_NAME}    automationName=${AUTOMATION_NAME}    language=${arg1}    locale=${arg2}    platformVersion=${PLATFORM_VERSION}    deviceName=${DEVICE_NAME}
    ...        appPackage=${App_Package}   appActivity=${App_Activity}      noReset=true


Login without reset
	#${arg1}="fr" ou "en"     ${arg2}="FR" ou "US"
	[Arguments]     ${arg1}     ${arg2}
    Open Mybiat without reset   ${arg1}     ${arg2}
    Login with PassCode
    #Wait Until Page Contains Element    ${MyProducts}    10s



Login without reset using biometrics
	#${arg1}="fr" ou "en"     ${arg2}="FR" ou "US"
	[Arguments]     ${arg1}     ${arg2}
    Open Mybiat without reset   ${arg1}     ${arg2}
    Wait For Element Then Click    ${LoginWithBiometricsButon}
    Enter Fingerprint
    Setup Complet
    Wait Until Page Contains Element    ${MyProducts}    10s

Login with PassCode
    Wait For Element Then Click    ${PasscodeBtn}
    sleep  2
    Passcode
    sleep    7
    Check balance down

Passcode with confirmation
    Sleep    15
    Passcode
    Wait Until Page Contains Element    ${ConfirmPasscodeViewTitle}    15s
    Passcode
    sleep  2

Passcode
    ${keycodes}=    Create List    8    9    10    8    9    10
    FOR    ${keycode}    IN    @{keycodes}
    Press Keycode    ${keycode}
    END


Sucssessive PassCode numbers
#    Wait Until Page Contains Element    ${ChoosePassCodeViewTitle}    15s
    Sleep    10
    ${SuccessiveKeycodes}=    Create List    8    9    10    11    12    13
    FOR    ${keycode}    IN    @{SuccessiveKeycodes}
    Press Keycode    ${keycode}
    END
    sleep  2

Repetitive PassCode numbers
    #Wait Until Page Contains Element    ${ChoosePassCodeViewTitle}    15s
    Sleep    10
    ${RepetitiveKeycodes}=    Create List    8    8    8    8    8    8
    FOR    ${keycode}    IN    @{RepetitiveKeycodes}
    Press Keycode    ${keycode}
    END
    sleep  2

Different Passcode
    #Wait Until Page Contains Element    ${ChoosePassCodeViewTitle}    15s
    Sleep    10
    ${Passcode1}=    Create List    9    14    12    11    10    14
    FOR    ${Keycode}    IN    @{Passcode1}
    Press Keycode    ${keycode}
    END
    #Wait Until Page Contains Element    ${ConfirmPasscodeViewTitle}    15s
    Sleep    10
    ${Passcode2}=    Create List    8    14    12    11    10    14
    FOR    ${Keycode}    IN    @{Passcode2}
    Press Keycode    ${keycode}
    END
    sleep    3

Wrong Passcode
    ${WrongKeycodes}=    Create List    13    14    12    11    10    14
    FOR    ${keycode}    IN    @{WrongKeycodes}
    Press Keycode    ${keycode}
    END

Login with wrong passcode
    [Arguments]    ${arg1}    ${arg2}
    Open Mybiat Without Reset    ${arg1}    ${arg2}
    Verify And Close Keyboard
    Wait For Element Then Click    ${PasscodeBtn}
    sleep    10
    #Wait Until Page Contains Element    ${ChoosePassCodeViewTitle}    15s
    Wrong Passcode
    sleep  2

Check Biometrics Enrollement / Login Screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Wait Until Page Contains Element    ${arg1}    15s
    Wait Until Page Contains    ${arg2}    15s
    Wait Until Page Contains    ${arg3}    15s
    Wait Until Page Contains    ${arg4}    15s

Check Native Popup for finger print enrollement / Login
    [Arguments]    ${arg1}
    Wait Until Page Contains    ${arg1}    15s

Login
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}    ${arg7}
    Open Mybiat    ${arg1}    ${arg2}
    sleep  2
    Check native notification permission pop-up
    Verify And Close Keyboard
    Wait For Element Then Click    ${SignInBtn}
    Connect to the app    ${arg3}    ${arg4}
    Input SMS Otp    ${arg5}    ${arg6}    ${arg7}
    Passcode with confirmation
    Skip biometrics
    Saving account Popup
    Setup Complet
    Wait Until Page Contains Element    ${MyProducts}    10s

Login with biometrics
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}    ${arg7}    ${arg8}    ${arg9}    ${arg10}    ${arg11}
    Open Mybiat    ${arg1}    ${arg2}
    sleep  3
    Check native notification permission pop-up
    Verify And Close Keyboard
    Wait For Element Then Click    ${SignInBtn}
    Connect to the app    ${arg3}    ${arg4}
    Input SMS Otp    ${arg5}    ${arg6}    ${arg7}
    Passcode with confirmation
    Check Biometrics Enrollement / Login Screen    ${arg8}    ${arg9}    ${arg10}    ${arg11}
    Wait For Element Then Click    ${EnrollWithFingerPrintBtn}
    Check Native Popup for finger print enrollement / Login    ${arg9}
    Enter Fingerprint
    Saving account Popup
    Setup Complet
    Wait Until Page Contains Element    ${MyProducts}

Check native notification permission pop-up
    ${AllowPermission}=  Run Keyword And Return Status    Element Should Be Visible    ${AllowDownloadTransfer}
    Run Keyword If    ${AllowPermission}    Click Element    ${AllowDownloadTransfer}

Connect to the app
  [Arguments]    ${arg1}  ${arg2}
    sleep   1
    Wait For Element Then Click    ${UsernameField}
    Input Text    ${UsernameField}  ${arg1}
    Input Text    ${PwdField}  ${arg2}
    Click Element    ${LoginBtn}

Input SMS Otp
    #${arg1}=&{SmsOTPTitleTxt}    ${arg2}=&{SmsOTPTxt}    ${arg3}=${HardcodedOTP}
    [Arguments]    ${arg1}      ${arg2}     ${arg3}
    sleep  6
    Wait Until Page Contains    ${arg1}       15s
    Wait Until Page Contains    ${arg2}       15s
    Element Attribute Should Match    ${NextBtn}    enabled    ${False}
    Wait For Element Then Click    ${SmsOTPField}
    Input Text    ${SmsOTPField}  ${arg3}
    Element Attribute Should Match    ${NextBtn}    enabled    ${True}
    Wait Until Page Contains Element    ${ResendOTPBtn}    15s
    Click Element    ${NextBtn}
    Sleep   5

### Unhappy SMS OTP ###
Repeat Incorrect OTP Until Expiration
#    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
    [Arguments]    ${arg1}    ${arg2}
    FOR    ${i}    IN RANGE    1    10
        ${ResendSMS}=    Run Keyword And Return Status    Wait Until Page Contains    ${arg1}
        Run Keyword If    ${ResendSMS}    Exit For Loop
        Input Text    ${SmsOTPField}    ${IncorrectOTP}
        Wait For Element Then Click    ${arg2}
        Wait For Element Then Click    ${NativeBtnOK}
    END
    Input Text    ${SmsOTPField}    ${HardcodedOTP}
    Wait For Element Then Click    ${arg2}

Check Incorrect OTP Error
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
#    Input SMS Otp    ${arg1}    ${arg2}    ${IncorrectOTP}
    sleep  4
    Wait Until Page Contains    ${arg1}       15s
    Wait Until Page Contains    ${arg2}       15s
    Wait For Element Then Click    ${SmsOTPField}
    Input Text    ${SmsOTPField}  ${IncorrectOTP}
    Verify And Close Keyboard
    Wait For Element Then Click    ${arg3}
    Wait Until Page Contains    ${arg4}
    Wait Until Page Contains    ${arg5}
    Wait For Element Then Click    ${NativeBtnOK}

Check Expired OTP Error
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}
    Wait Until Page Contains    ${arg2}
    Wait For Element Then Click    ${NativeBtnOK}

Skip biometrics
    Wait For Element Then Click    ${LaterBtn}
    sleep  2


Saving account Popup
    ${setup_biometrics}=  Run Keyword And Return Status    Element Should Be Visible   ${DontSaveCredentials}
    Sleep   7
    Run Keyword If    ${setup_biometrics}    Click Element   ${DontSaveCredentials}
    Sleep   2

Setup Complet
    Wait For Element Then Click    ${LoginBtn}
    Sleep   7
    Check balance down
    Sleep   5

Check balance down
    ${balance_down}=  Run Keyword And Return Status    Element Should Be Visible   xpath=//*[@text="OK"]
    Run Keyword If    ${balance_down}    Click Element   xpath=//*[@text="OK"]
    Sleep   5



Confirm/Cancel Logout
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Wait For Element Then Click    ${arg1}
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains    ${arg3}    10s
    Wait For Element Then Click    ${arg4}

Login with different user
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
    Wait For Element Then Click    ${PasscodeBtn}
    Wait For Element Then Click    ${ForgotPasscodeBtn}
    Wait For Element Then Click    ${NativeBtnOK}
    Connect to the app    ${arg1}    ${arg2}
    Input SMS Otp    ${arg3}    ${arg4}    ${arg5}
    Passcode with confirmation
    Skip biometrics
    Setup Complet

Login with no context user
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}    ${arg7}
    Open Mybiat    ${arg1}    ${arg2}
    sleep  3
    Check native notification permission pop-up
    Verify And Close Keyboard
    Wait For Element Then Click    ${SignInBtn}
    Connect to the app    ${arg3}    ${arg4}
    Input SMS Otp    ${arg5}    ${arg6}    ${arg7}
    Passcode with confirmation
    Skip biometrics
    Wait Until Element Is Visible   ${LoginBtn}
    Click Element    ${LoginBtn}

Verify And Close Keyboard
    ${IsKeywordOpen}=    Run Keyword And Return Status    Is Keyboard Shown
    Run Keyword If    ${IsKeywordOpen}    Hide Keyboard
    Sleep  1

Close All
    Close Application
    Verify And Close Keyboard

Close Balance Error
    ${BalanceError}=    Run Keyword And Return Status    Wait Until Page Contains Element    ${BalanceErrorTitleID}
    Run Keyword If    ${BalanceError}    Wait For Element Then Click    ${CloseAnyBillSubmenu}

Loading Failed Screen View
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s



Limited access Texts
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s

Access To Submenu From Bottom Toolbar
    [Arguments]    ${arg1}
    Wait For Element Then Click    ${arg1}


Wait for element then click
    [Arguments]    ${arg1}
    Wait Until Page Contains Element    ${arg1}    10s
    Click Element    ${arg1}


Try to load page view
    ${LoadAgain}=  Run Keyword And Return Status    Element Should Be Visible   ${TryAgainViewLoader}
    Sleep   7
    Run Keyword If    ${LoadAgain}    Click Element   ${TryAgainViewLoader}
    Sleep   2

Check more menu elements and texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}    ${arg7}    ${arg8}    ${arg9}    ${arg10}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains    ${arg3}    10s
    Wait Until Page Contains    ${arg4}    10s
    Wait Until Page Contains    ${arg5}    10s
    Wait Until Page Contains    ${arg6}    10s
    Wait Until Page Contains    ${arg7}    10s
    Wait Until Page Contains    ${arg8}    10s
    Wait Until Page Contains    ${arg9}    10s
    Wait Until Page Contains    ${arg10}    10s

#Check transfers menu elements
 #   Wait Until Page Contains Element    ${PrepaidCarsLoadFundsSubmenu}
  #  Wait Until Page Contains Element    ${TransferToMyAccountSubmenu}
   # Wait Until Page Contains Element    ${TransferToAnOtherAccountSubmenu}
    #Wait Until Page Contains Element    ${TransferToProjectAvenirSubmenu}
    #Wait Until Page Contains Element    ${BeneficiariesSubmenu}


Confirm with SMS OTP
    #${arg1}=&{SmsOTPTitleTxt}    ${arg2}=&{SmsOTPTxt}    ${arg3}=${HardcodedOTP}
    [Arguments]    ${arg1}      ${arg2}
#    Wait Until Page Contains    ${arg1}       15s
#    Wait Until Page Contains    ${arg2}       15s
    Wait Until Element Is Visible    ${SmsOTPField}      15s
    Input Text    ${SmsOTPField}  ${arg1}
    Click Element    ${arg2}
    Sleep   5


Confirm With Biometrics
    [Arguments]    ${arg1}
    Wait Until Page Contains    ${arg1}    10s
    Sleep    4s

    Run Process    adb    -s    emulator-5554    emu    finger    touch    1
    Sleep    1s
    Run Process    adb    -s    emulator-5554    emu    finger    touch    1
    Sleep    2s

Trigger Biometric Via Emulator Console
    Run Process    adb    -e    shell    input    keyevent    26
    Sleep    1s
    Run Process    adb    -e    emu    finger    touch    1


Check TO PA Transfer Submenu Texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    #${SenderAccountTxt}[EN]    ${InvestmentAmountTxt}[EN]    ${PADescriptionMessage}[EN]
    #${SenderAccountTxt}[FR]    ${InvestmentAmountTxt}[FR]    ${PADescriptionMessage}[FR]
    Wait Until Page Contains    ${arg1}
    Wait Until Page Contains    ${arg2}
    Wait Until Page Contains    ${PAReceiverTxt}
    Wait Until Page Contains    ${arg3}
    Wait Until Page Contains    ${TransferDescriptionTxt}




Success/Reject screen texts
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}    20s
    Wait Until Page Contains    ${arg2}    20s


TND To Euro not allowed Transfer
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s


Download Transfer Order
    Wait For Element Then Click    ${ConfirmBtn}
    ${AllowPermission}=  Run Keyword And Return Status    Element Should Be Visible    ${AllowDownloadTransfer}
    Run Keyword If    ${AllowPermission}    Click Element    ${AllowDownloadTransfer}


### Authentication Keywords ###

Change password
	[Arguments]    ${arg1}
    Wait For Element Then Click    ${ForgetPwdBtn}
    sleep  5
    Wait For Element Then Click    ${ForgetPasswordEmailField}
    Input Text    ${ForgetPasswordEmailField}    ${arg1}
    Wait For Element Then Click    ${BtnNextEmailChangePwd}
    Wait For Element Then Click    ${ForgetPasswordEmailField}
    Input Text    ${ForgetPasswordEmailField}   ${HardcodedOTP}
    sleep  3
    Wait For Element Then Click    ${BtnNextEmailChangePwd}
    sleep  12

New password
	[Arguments]     ${arg1}   ${arg2}
    Wait For Element Then Click    ${NewPasswordField}
    Input Text    ${NewPasswordField}   ${arg1}
    Wait For Element Then Click    ${ConfirmPasswordField}
    Input Text    ${ConfirmPasswordField}   ${arg2}
    sleep  3
    Wait For Element Then Click    ${NewPasswordNextButton}
    sleep  12

Password Updated Successfully texts
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}
    Wait Until Page Contains    ${arg2}
    sleep  10

Password Do not match texts
    [Arguments]    ${arg1}    ${arg2}
    Wait Until Page Contains    ${arg1}
    Wait Until Page Contains    ${arg2}


Error Password texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Wait Until Page Contains    ${arg1}
    Wait Until Page Contains    ${arg2}
    Wait Until Page Contains    ${arg3}

Check change password view texts
	[Arguments]    ${arg1}    ${arg2}    ${arg3}
    Wait Until Page Contains    ${arg1}
    Wait Until Page Contains    ${arg2}
    Wait Until Page Contains    ${arg3}
    sleep  10

Login with wrong credentials 1st/2nd attempt
    [Arguments]   ${arg1}    ${arg2}    ${arg3}    ${arg4}
    Wrong Credentials Input    ${arg1}    ${arg2}
    Wrong Credentials Error Message    ${arg3}    ${arg4}
    Wait Until Element Is Visible    ${CancelBtnXpath}
    Click Element    ${CancelBtnXpath}


Login with wrong credentials last attempt
    [Arguments]   ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
    Wrong Credentials Input    ${arg1}    ${arg2}
    Locked user error message    ${arg3}    ${arg4}    ${arg5}
    Wait Until Element Is Visible    ${NativeBtnOK}
    Click Element    ${NativeBtnOK}

Check buttons status (Enabled/Disabled)
    Input Text    ${UsernameField}    xxx
    Element Attribute Should Match    ${LoginBtn}    enabled    ${False}
    Input Text    ${PwdField}    xxx
    Element Attribute Should Match    ${LoginBtn}    enabled    ${True}
    Click Element    ${ShowHidePwdBtn}
    Element Attribute Should Match    ${PwdField}    password    ${False}


Wrong credentials input
    [Arguments]    ${arg3}     ${arg4}
    Wait Until Element Is Visible    ${UsernameField}
    Connect to the app   ${arg3}  ${arg4}
    Sleep    2

Wrong credentials error message
    [Arguments]    ${arg5}    ${arg6}
    Wait Until Page Contains    ${arg5}
    Wait Until Page Contains    ${arg6}

Locked user error message
    [Arguments]    ${arg5}    ${arg6}    ${arg7}
    Wait Until Page Contains    ${arg5}
    Wait Until Page Contains    ${arg6}
    Wait Until Page Contains    ${arg7}

Check start page elements
    Wait Until Page Contains Element    ${logoBIAT}
    Wait Until Page Contains Element    ${logoMyBIAT}
    Wait Until Page Contains Element    ${SubscribeBtn}
    Wait Until Page Contains Element    ${SignInBtn}
    Wait Until Page Contains Element    ${TvSlider1stTitleID}
    Wait Until Page Contains Element    ${TvSlider2ndTitleID}

Check start page texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Element Attribute Should Match    ${SignInBtn}    text    ${arg1}
    Element Attribute Should Match    ${SubscribeBtn}    text    ${arg2}
    Element Attribute Should Match    ${EnrolledBtn}    text    ${arg3}


Check welcome screen elements
    Wait Until Page Contains Element    ${UsernameField}    10s
    Wait Until Page Contains Element    ${PwdField}    10s
    Wait Until Page Contains Element    ${ShowHidePwdBtn}    10s
    Wait Until Page Contains Element    ${ForgetPwdBtn}    10s
    Wait Until Page Contains Element    ${LoginBtn}    10s
    Element Attribute Should Match    ${LoginBtn}    enabled    ${False}
    Element Attribute Should Match    ${PwdField}    password    ${True}

Check welcome screen texts
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}
    Page Should Contain Text    ${arg1}
    Page Should Contain Text    ${arg2}
    Element Attribute Should Match    ${UsernameField}    text    ${arg3}
    Element Attribute Should Match    ${PwdField}    text    ${arg4}
    Element Attribute Should Match    ${ForgetPwdBtn}    text    ${arg5}
    Element Attribute Should Match    ${LoginBtn}    text    ${arg6}

Cancel/Confirm forgot passcode
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Wait For Element Then Click    ${ForgotPasscodeBtn}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Click Element   ${arg3}

Passcode with 6 successive numbers generic error
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Sucssessive PassCode numbers
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains    ${arg3}    10s

Passcode with same number generic error
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Repetitive PassCode numbers
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains    ${arg3}    10s


Different Passcode generic error
    [Arguments]    ${arg1}    ${arg2}
    Different Passcode
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s

Landing to Passcode screen
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}    ${arg6}
    Open Mybiat    ${arg1}    ${arg2}
    sleep  3
    Check native notification permission pop-up
    Verify And Close Keyboard
    Wait For Element Then Click    ${SignInBtn}
    Connect To The App    ${arg3}    ${arg4}
    Input SMS Otp    ${arg5}    ${arg6}    ${HardcodedOTP}

Landing to Passcode screen with different user
    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
    Wait For Element Then Click    ${ForgotPasscodeBtn}
    Wait For Element Then Click    ${NativeBtnOK}
    Connect to the app    ${arg1}    ${arg2}
    Input SMS Otp    ${arg3}    ${arg4}    ${arg5}
    Passcode with confirmation


Enter wrong fingerprint until passcode screen is displayed
    #${ForgotPasscodeTitle}[FR/EN]
    [Arguments]    ${arg1}
    Run Process    cmd  /c    adb -e emu finger touch  1
    ${element_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${arg1}
    Run Keyword If    ${element_visible}    Run Keyword    Passcode
    ...    ELSE    Enter wrong fingerprint until passcode screen is displayed    ${arg1}


Enter Fingerprint
    sleep  3
    Run Process    cmd  /c    adb -e emu finger touch  45146572
    sleep  3


Scroll down
    swipe by percent     10     50   90   -50     2000

Scroll up
    swipe by percent     10     50   90   150     2000

### Payments Keywords ###


### Bill payment Keywords ###
Save a reference already saved
    #${BillRefTitleTxt}[EN]    ${BillDescriptionTxt}[STEGEN]
    [Arguments]    ${arg1}    ${arg2}    ${arg3}   ${arg4}
    Input reference attributes    ${arg1}    ${arg2}
    Hide Keyboard
    Element Attribute Should Match    ${SaveRefCheckBox}    checked    ${False}
    Wait For Element Then Click    ${SaveRefCheckBox}
    Hide Keyboard
    Element Attribute Should Match    ${SaveRefCheckBox}    checked    ${True}
    Wait For Element Then Click    ${DisplayMyInvoicesBtn}
    Already saved reference pop up    ${arg3}    ${arg4}
    Wait For Element Then Click    ${ConfirmBtn}


Save a New reference
    #${BillRefTitleTxt}[EN]    ${BillDescriptionTxt}[STEGEN]
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Input reference attributes    ${arg1}    ${arg2}
    Hide Keyboard
    Element Attribute Should Match    ${SaveRefCheckBox}    checked    ${False}
    Wait For Element Then Click    ${SaveRefCheckBox}
    Hide Keyboard
    Element Attribute Should Match    ${SaveRefCheckBox}    checked    ${True}
    Wait For Element Then Click    ${DisplayMyInvoicesBtn}
    Reference Succefully Saved    ${arg3}
    Wait For Element Then Click    ${ConfirmBtn}


Input reference attributes
    [Arguments]    ${arg1}    ${arg2}
    Wait For Element Then Click    ${BillRefField}
    Input Text    ${BillRefField}    ${arg1}
    Verify And Close Keyboard
    Wait For Element Then Click    ${BillBenefField}
    Input Text    ${BillBenefField}    ${arg2}

Check STEG/SONEDE/STA No bills view
    [Arguments]    ${arg1}    ${arg2}    ${arg3}
    Wait Until Page Contains    ${arg1}    10s
    Wait Until Page Contains    ${arg2}    10s
    Wait Until Page Contains    ${arg3}    10s
### Phone Recharge Keywords ###
Input phone number (Digit by Digit)
    [Arguments]    ${arg1}
    Wait For Element Then Click    ${PhoneNumberField}
    Run Process    cmd  /c    adb shell input text ${arg1}


Internet Down Popup
    [Arguments]     ${arg1}     ${arg2}
    Wait Until Page Contains Element    ${CnxPopUpTitleID}
    Wait Until Page Contains Element    ${CnxPopUpMessageID}
    Element Text Should Be      ${CnxPopUpTitleID}    ${arg1}
    Element Text Should Be      ${CnxPopUpMessageID}    ${arg2}
    Wait Until Page Contains Element    ${NativeBtnOK}
    Sleep    1


Select Workspace
    [Arguments]    ${workspace_name}
    [Documentation]    Sélectionne un workspace par son nom dans le sélecteur de connexion.
    ${locator}=    Replace String    ${LOC_WORKSPACE_BY_NAME}    {WORKSPACE_NAME}    ${workspace_name}
    Wait Until Element Is Visible    ${locator}    30s
    Click Element                    ${locator}
    Log    ✅ Workspace "${workspace_name}" sélectionné