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

Forget password
    Run Keyword And Continue On Failure    Open Mybiat    en    US
    Run Keyword And Continue On Failure    Check native notification permission pop-up
    Run Keyword And Continue On Failure    Check Start Page Elements
    Run Keyword And Continue On Failure    Check Start Page Texts    ${SignInTxt}[EN]    ${SubscribeTxt}[EN]    
    ...    ${EnrolledTxt}[EN]
    Run Keyword And Continue On Failure    Click Element    ${SignInBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Change Password    ${NoProductsUser3}[username]
    Run Keyword And Continue On Failure    Check Change Password View Texts    ${ChangePasswordViewTitle}[EN]    
    ...    ${ChangePasswordViewMessage1}[EN]    ${ChangePasswordViewMessage2}[EN]
    Run Keyword And Continue On Failure    New Password    ValueBIAT.3030    ValueBIAT.3030
    Run Keyword And Continue On Failure    Password Updated Successfully texts    ${PasswordUpdatedSuccessfullyTitle}[EN]    
    ...    ${PasswordUpdatedSuccessfullyMessage}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PasswordUpdatedSuccessfullyBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Change Password    ${NoProductsUser3}[username]
    Run Keyword And Continue On Failure    Check Change Password View Texts    ${ChangePasswordViewTitle}[EN]    
    ...    ${ChangePasswordViewMessage1}[EN]    ${ChangePasswordViewMessage2}[EN]
    Run Keyword And Continue On Failure    New Password    ValueBIAT.4040    ValueBIAT.4040
    Run Keyword And Continue On Failure    Password Updated Successfully texts    ${PasswordUpdatedSuccessfullyTitle}[EN]    
    ...    ${PasswordUpdatedSuccessfullyMessage}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PasswordUpdatedSuccessfullyBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Change Password    ${NoProductsUser3}[username]
    Run Keyword And Continue On Failure    Check Change Password View Texts    ${ChangePasswordViewTitle}[EN]    
    ...    ${ChangePasswordViewMessage1}[EN]    ${ChangePasswordViewMessage2}[EN]
    Run Keyword And Continue On Failure    New Password    ValueBIAT.5050    ValueBIAT.5050
    Run Keyword And Continue On Failure    Password Updated Successfully texts    ${PasswordUpdatedSuccessfullyTitle}[EN]    
    ...    ${PasswordUpdatedSuccessfullyMessage}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PasswordUpdatedSuccessfullyBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Change Password    ${NoProductsUser3}[username]
    Run Keyword And Continue On Failure    Check Change Password View Texts    ${ChangePasswordViewTitle}[EN]    
    ...    ${ChangePasswordViewMessage1}[EN]    ${ChangePasswordViewMessage2}[EN]
    Run Keyword And Continue On Failure    New Password    ValueBIAT.3030    ValueBIAT.3030
    Run Keyword And Continue On Failure    Error Password texts      ${ErrorPwdMustBeDifferentTitle}[EN]    
    ...    ${ErrorPwdMustBeDifferentMessage1}[EN]    ${ErrorPwdMustBeDifferentMessage2}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}
    Run Keyword And Continue On Failure    New Password    ValueBIAT.20      ValueBIAT.30
    Run Keyword And Continue On Failure    Password Do not match texts      ${ErrorPwdDoNotMatchTitle}[EN]    
    ...    ${ErrorPwdDoNotMatchMessage}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}
    Run Keyword And Continue On Failure    New Password    ${NoProductsUser3}[password]    ${NoProductsUser3}[password]
    Run Keyword And Continue On Failure    Password Updated Successfully texts    ${PasswordUpdatedSuccessfullyTitle}[EN]    
    ...    ${PasswordUpdatedSuccessfullyMessage}[EN]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PasswordUpdatedSuccessfullyBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Close All
    Run Keyword And Continue On Failure    Login    en    US    ${NoProductsUser3}[username]    ${NoProductsUser3}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${More}
    Close All

Forget password - Unhappy flow
    Run Keyword And Continue On Failure    Open Mybiat    en    US
    Run Keyword And Continue On Failure    Check native notification permission pop-up
    Run Keyword And Continue On Failure    Check Start Page Elements
    Run Keyword And Continue On Failure    Check Start Page Texts    ${SignInTxt}[EN]    ${SubscribeTxt}[EN]    ${EnrolledTxt}[EN]
    Run Keyword And Continue On Failure    Click Element    ${SignInBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ForgetPwdBtn}
    Run Keyword And Continue On Failure    sleep  5
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ForgetPasswordEmailField}
    Run Keyword And Continue On Failure    Input Text    ${ForgetPasswordEmailField}    ${NoProductsUser3}[username]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BtnNextEmailChangePwd}
    Run Keyword And Continue On Failure    Check Incorrect OTP Error For Forget Password    ${IncorrectOTPErrorTitle}[EN]    
    ...    ${IncorrectOTPErrorMessage}[EN]
    Run Keyword And Continue On Failure    Repeat Incorrect OTP for password forget        ${ResendOTPTxt}[EN]    
    ...    ${BtnNextEmailChangePwd}
    Run Keyword And Continue On Failure    Check Expired OTP Error    ${ExpiredOTPErrorTitle}[EN]    ${ExpiredOTPErrorMessage}[EN]
    Close All

Forget password - French formatting
    Run Keyword And Continue On Failure    Open Mybiat    fr    FR
    Run Keyword And Continue On Failure    Check native notification permission pop-up
    Run Keyword And Continue On Failure    Check Start Page Elements
    Run Keyword And Continue On Failure    Check Start Page Texts    ${SignInTxt}[FR]    ${SubscribeTxt}[FR]    ${EnrolledTxt}[FR]
    Run Keyword And Continue On Failure    Click Element    ${SignInBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Change Password    ${NoProductsUser3}[username]
    Run Keyword And Continue On Failure    Check Change Password View Texts    ${ChangePasswordViewTitle}[FR]    
    ...    ${ChangePasswordViewMessage1}[FR]    ${ChangePasswordViewMessage2}[FR]
    Run Keyword And Continue On Failure    New Password    ValueBIAT.3030    ValueBIAT.3030
    Run Keyword And Continue On Failure    Password Updated Successfully texts    ${PasswordUpdatedSuccessfullyTitle}[FR]    
    ...    ${PasswordUpdatedSuccessfullyMessage}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PasswordUpdatedSuccessfullyBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Change Password    ${NoProductsUser3}[username]
    Run Keyword And Continue On Failure    Check Change Password View Texts    ${ChangePasswordViewTitle}[FR]    
    ...    ${ChangePasswordViewMessage1}[FR]    ${ChangePasswordViewMessage2}[FR]
    Run Keyword And Continue On Failure    New Password    ValueBIAT.4040    ValueBIAT.4040
    Run Keyword And Continue On Failure    Password Updated Successfully texts    ${PasswordUpdatedSuccessfullyTitle}[FR]    
    ...    ${PasswordUpdatedSuccessfullyMessage}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PasswordUpdatedSuccessfullyBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Change Password    ${NoProductsUser3}[username]
    Run Keyword And Continue On Failure    Check Change Password View Texts    ${ChangePasswordViewTitle}[FR]    
    ...    ${ChangePasswordViewMessage1}[FR]    ${ChangePasswordViewMessage2}[FR]
    Run Keyword And Continue On Failure    New Password    ValueBIAT.5050    ValueBIAT.5050
    Run Keyword And Continue On Failure    Password Updated Successfully texts    ${PasswordUpdatedSuccessfullyTitle}[FR]    
    ...    ${PasswordUpdatedSuccessfullyMessage}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PasswordUpdatedSuccessfullyBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Change Password    ${NoProductsUser3}[username]
    Run Keyword And Continue On Failure    Check Change Password View Texts    ${ChangePasswordViewTitle}[FR]    
    ...    ${ChangePasswordViewMessage1}[FR]    ${ChangePasswordViewMessage2}[FR]
    Run Keyword And Continue On Failure    New Password    ValueBIAT.3030    ValueBIAT.3030
    Run Keyword And Continue On Failure    Error Password texts      ${ErrorPwdMustBeDifferentTitle}[FR]    
    ...    ${ErrorPwdMustBeDifferentMessage1}[FR]    ${ErrorPwdMustBeDifferentMessage2}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}
    Run Keyword And Continue On Failure    New Password    ValueBIAT.20      ValueBIAT.30
    Run Keyword And Continue On Failure    Password Do not match texts      ${ErrorPwdDoNotMatchTitle}[FR]    
    ...    ${ErrorPwdDoNotMatchMessage}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}
    Run Keyword And Continue On Failure    New Password    ${NoProductsUser3}[password]
    ...    ${NoProductsUser3}[password]
    Run Keyword And Continue On Failure    Password Updated Successfully texts    ${PasswordUpdatedSuccessfullyTitle}[FR]    
    ...    ${PasswordUpdatedSuccessfullyMessage}[FR]
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${PasswordUpdatedSuccessfullyBtn}
    Run Keyword And Continue On Failure    Check Welcome Screen Elements
    Run Keyword And Continue On Failure    Close All
    Run Keyword And Continue On Failure    Login    fr    FR    ${NoProductsUser3}[username]
    ...    ${NoProductsUser3}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${More}
    Close All

    
*** Keywords ***
Repeat Incorrect OTP for password forget
#    [Arguments]    ${arg1}    ${arg2}    ${arg3}    ${arg4}    ${arg5}
    [Arguments]    ${arg1}    ${arg2}
    FOR    ${i}    IN RANGE    1    10
        ${ResendSMS}=    Run Keyword And Return Status    Wait Until Page Contains    ${arg1}    10s
        Run Keyword If    ${ResendSMS}    Exit For Loop
        Run Keyword And Continue On Failure    Input Text    ${ForgetPasswordEmailField}    ${IncorrectOTP}
        Run Keyword And Continue On Failure    Wait For Element Then Click    ${arg2}
        Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}
    END
    Run Keyword And Continue On Failure    Input Text    ${ForgetPasswordEmailField}    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${arg2}
    

Check Incorrect OTP Error For forget password
    [Arguments]    ${arg1}    ${arg2}    
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ForgetPasswordEmailField}
    Run Keyword And Continue On Failure    Input Text    ${ForgetPasswordEmailField}  ${IncorrectOTP}
    Run Keyword And Continue On Failure    Verify And Close Keyboard
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BtnNextEmailChangePwd}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${IncorrectOTPErrorTitle}[EN]    10s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${IncorrectOTPErrorMessage}[EN]    10s
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${NativeBtnOK}