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
Start page and welcome screen elements and texts check
    #MUJRM-2510 : I want to see the first screen after downloading MyBIAT app
    Run Keyword And Continue On Failure    Open Mybiat    en    US
    Run Keyword And Continue On Failure    Check native notification permission pop-up
    Run Keyword And Continue On Failure    Verify And Close Keyboard
    Run Keyword And Continue On Failure    Check Start Page Elements
    Run Keyword And Continue On Failure    Check Start Page Texts    ${SignInTxt}[EN]    ${SubscribeTxt}[EN]
    ...    ${EnrolledTxt}[EN]
    Run Keyword And Continue On Failure     Click Element    ${SignInBtn}
    #MUJRM-2518 : I want to see a welcome screen image when I'm on the login page
    Run Keyword And Continue On Failure     Check Welcome Screen Elements
    Run Keyword And Continue On Failure     Check Welcome Screen Texts    ${WelcomeScreenTitleTxt}[EN]
    ...    ${WelcomeScreenIndicationTxt}[EN]    ${UsernameFieldTxt}[EN]    ${PwdFieldTxt}[EN]    ${ForgetPwdTxt}[EN]
    ...    ${LoginTxt}[EN]
    Run Keyword And Continue On Failure     Check Buttons Status (Enabled/Disabled)
    #MUJRM-2512 : I want to see an error message when typing wrong credentials
    Run Keyword And Continue On Failure    Login with wrong credentials 1st/2nd attempt    ${UserToUnlock1}[username]
    ...    abc123    ${WrongCredentialsTitle}[EN]    ${WrongCredentialsMessage}[EN]
    Run Keyword And Continue On Failure    Login with wrong credentials 1st/2nd attempt    ${UserToUnlock1}[username]
    ...    abc123    ${WrongCredentialsTitle}[EN]    ${WrongCredentialsMessage}[EN]
    #MUJRM-2513 : I want to see an error message when expiring all attempts (User will be locked after this test)
    Run Keyword And Continue On Failure    Login with wrong credentials Last Attempt     ${UserToUnlock1}[username]
    ...    abc123    ${LockedUserTitle}[EN]    ${LockedUserMessage1}[EN]    ${LockedUserMessage2}[EN]
    Run Keyword And Continue On Failure    Close All

Start page and welcome screen elements and texts check (French formatting)
    #MUJRM-2649 : Frensh Formatting
    Run Keyword And Continue On Failure    Open Mybiat    fr    FR
    Run Keyword And Continue On Failure    Check native notification permission pop-up
    Run Keyword And Continue On Failure    Verify And Close Keyboard
    Run Keyword And Continue On Failure    Check Start Page Elements
    Run Keyword And Continue On Failure    Check Start Page Texts    ${SignInTxt}[FR]        ${SubscribeTxt}[FR]
    ...    ${EnrolledTxt}[FR]
    Run Keyword And Continue On Failure    Click Element    ${SignInBtn}
    #MUJRM-2654 : Frensh Formatting
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Check Welcome Screen Texts    ${WelcomeScreenTitleTxt}[FR]
    ...    ${WelcomeScreenIndicationTxt}[FR]    ${UsernameFieldTxt}[FR]    ${PwdFieldTxt}[FR]    ${ForgetPwdTxt}[FR]
    ...    ${LoginTxt}[FR]
    Run Keyword And Continue On Failure    Check Buttons Status (Enabled/Disabled)
    #MUJRM-2650 : Frensh Formatting
    Run Keyword And Continue On Failure    Login with wrong credentials 1st/2nd attempt    ${UserToUnlock2}[username]
    ...    abc123    ${WrongCredentialsTitle}[FR]    ${WrongCredentialsMessage}[FR]
    Run Keyword And Continue On Failure    Login with wrong credentials 1st/2nd attempt    ${UserToUnlock2}[username]
    ...    abc123    ${WrongCredentialsTitle}[FR]    ${WrongCredentialsMessage}[FR]
    Run Keyword And Continue On Failure    Login With Wrong Credentials Last Attempt    ${UserToUnlock2}[username]
    ...    abc123    ${LockedUserTitle}[FR]    ${LockedUserMessage1}[FR]    ${LockedUserMessage2}[FR]
    Run Keyword And Continue On Failure    Close All


Login flow (happy and unhappy)
    #MUJRM-2511 : I want to add my banking credentials when choosing to login for the first time
    #MUJRM-2514 : I want to confirm my banking credentials with SMS OTP
    Run Keyword And Continue On Failure    Login    en    US      ${user1}[username]    ${user1}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Close Application
    #MUJRM-2519 : I want to confirm the passcode
    Run Keyword And Continue On Failure    Login Without Reset    en    US
    Run Keyword And Continue On Failure    Close All
    #MUJRM-2521 : I want to login to MyBIAT app using Passcode
    Run Keyword And Continue On Failure    Open Mybiat Without Reset    en    US
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PasscodeBtn}
    Run Keyword And Continue On Failure    Cancel/Confirm Forgot Passcode    ${ForgotPasscodeTitle}[EN]
    ...    ${ForgotPasscodeTxt}[EN]    ${CancelBtn}
    Run Keyword And Continue On Failure    Cancel/Confirm Forgot Passcode    ${ForgotPasscodeTitle}[EN]
    ...    ${ForgotPasscodeTxt}[EN]    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Close All
    #MUJRM-2526 : I want to create a new Passcode after forgetting it
    Run Keyword And Continue On Failure    Login    en    US      ${user1}[username]    ${user1}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Close All
    #MUJRM-2527 : I want to see the pop-up title when user fails all his attempts updated
    Run Keyword And Continue On Failure    Login With Wrong Passcode    en    US
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${LoginWithWrongPassCodeErrorTitle}[EN]
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${LoginWithWrongPassCode1stErrorTxt}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${ForgotPasscodeBtn}
    Run Keyword And Continue On Failure    Wrong Passcode
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${LoginWithWrongPassCode2ndErrorTxt}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${ForgotPasscodeBtn}
    Run Keyword And Continue On Failure    Wrong Passcode
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${LoginWithWrongPassCodeLastErrorTitle}[EN]
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${LoginWithWrongPassCodeLastErrorTxt}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Close All

Passcode policy errors
    #MUJRM-2516 : I want to create a passcode
    Run Keyword And Continue On Failure    Landing to Passcode screen    en    US    ${user1}[username]
    ...    ${user1}[password]    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]
    Run Keyword And Continue On Failure    Passcode with 6 successive numbers generic error    ${PasscodeErrorTitle}[EN]
    ...    ${PasscodeErrorTxt}[EN]    ${PasscodeErrorTxt2}[EN]
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Passcode with same number generic error    ${PasscodeErrorTitle}[EN]
    ...    ${PasscodeErrorTxt}[EN]    ${PasscodeErrorTxt2}[EN]
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Different Passcode generic error    ${ConfirmPasscodeErrorTitle}[EN]
    ...    ${ConfirmPasscodeErrorTxt}[EN]
    Close All

Login flow (happy and unhappy french formatting)
    #MUJRM-2650 : Frensh Formatting
    #MUJRM-2514 : I want to confirm my banking credentials with SMS OTP
    Run Keyword And Continue On Failure    Login    fr    FR      ${user1}[username]    ${user1}[password]
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Close All
    #MUJRM-2653 : Frensh Formatting
    Run Keyword And Continue On Failure    Login Without Reset    fr    FR
    Close All
    #MUJRM-2521 : I want to login to MyBIAT app using Passcode
    Run Keyword And Continue On Failure    Open Mybiat Without Reset    fr    FR
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${PasscodeBtn}
    Run Keyword And Continue On Failure    Click Element    ${PasscodeBtn}
    Run Keyword And Continue On Failure    Cancel/Confirm Forgot Passcode    ${ForgotPasscodeTitle}[FR]
    ...    ${ForgotPasscodeTxt}[FR]    ${CancelBtn}
    Run Keyword And Continue On Failure    Cancel/Confirm Forgot Passcode    ${ForgotPasscodeTitle}[FR]
    ...    ${ForgotPasscodeTxt}[FR]    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Close All
    #MUJRM-2657 : Frensh Formatting
    Run Keyword And Continue On Failure    Login    fr    FR      ${user1}[username]    ${user1}[password]
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Close All
    #MUJRM-2648 : Frensh Formatting
    Run Keyword And Continue On Failure    Login With Wrong Passcode    fr    FR
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${LoginWithWrongPassCodeErrorTitle}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${LoginWithWrongPassCode1stErrorTxt}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${ForgotPasscodeBtn}
    Run Keyword And Continue On Failure    Wrong Passcode
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${LoginWithWrongPassCode2ndErrorTxt}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${ForgotPasscodeBtn}
    Run Keyword And Continue On Failure    Wrong Passcode
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${LoginWithWrongPassCodeLastErrorTitle}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${LoginWithWrongPassCodeLastErrorTxt}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Close All


Passcode policy errors - French formatting
    #MUJRM-2652 : Frensh Formatting
    Run Keyword And Continue On Failure    Landing to Passcode screen    fr    FR      ${user1}[username]
    ...    ${user1}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]
    Run Keyword And Continue On Failure    Passcode with 6 successive numbers generic error        ${PasscodeErrorTitle}[FR]
    ...    ${PasscodeErrorTxt}[FR]    ${PasscodeErrorTxt2}[FR]
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Passcode with same number generic error        ${PasscodeErrorTitle}[FR]
    ...    ${PasscodeErrorTxt}[FR]    ${PasscodeErrorTxt2}[FR]
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Different Passcode generic error        ${ConfirmPasscodeErrorTitle}[FR]
    ...    ${ConfirmPasscodeErrorTxt}[FR]
    Close All



