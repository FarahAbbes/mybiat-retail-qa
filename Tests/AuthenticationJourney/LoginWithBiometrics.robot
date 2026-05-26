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
Login with Biometrics (Happy and Unhappy)
    Run Keyword And Continue On Failure    Login    en    US    ${User1}[username]    ${User1}[password]
    ...    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ManageMyBiometricsSubmenu}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${ManageMyBiometricsTitleTxt}[EN]
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${ConfigurationLabelID}    Text
    ...    ${ConfigurationLabelTxt}[NoConfigurateEN]
    Run Keyword And Continue On Failure    Page Should Not Contain Element    ${BiometricsStatusFromAppLabelID}
    Run Keyword And Continue On Failure    Page Should Not Contain Element    ${BiometricsStatusFromAppLabelTxtID}
    Run Keyword And Continue On Failure    Page Should Not Contain Element    ${BiometricsStatusBtnID}
    Run Keyword And Continue On Failure    Click Element    ${SetUpBiometricsFromAppLabelID}
    Run Keyword And Continue On Failure    Check Biometrics Enrollement / Login Screen    ${EnrollWithFingerPrintBtn}
    ...    ${SetBiometricsNativeTitleTxt}[EN]     ${SetBiometricsMsgTxt}[EN]     ${EnrollWithMyFingerprintButonTxt}[EN]
    Run Keyword And Continue On Failure    Click Element    ${EnrollWithFingerPrintBtn}
    Run Keyword And Continue On Failure    Check Native Popup for finger print enrollement / Login    ${SetBiometricsNativeTitleTxt}[EN]
    Run Keyword And Continue On Failure    Enter Fingerprint
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${ManageMyBiometricsTitleTxt}[EN]
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${ConfigurationLabelID}    Text
    ...    ${ConfigurationLabelTxt}[ConfigurateEN]
    Run Keyword And Continue On Failure    Page Should Contain Element    ${BiometricsStatusFromAppLabelID}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${BiometricsStatusFromAppLabelTxtID}    Text
    ...    ${BiometricsStatusFromAppLabelTxt}[ActivatedEN]
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${BiometricsStatusBtnID}    checked    ${True}
    Run Keyword And Continue On Failure    Click Element    ${SetUpBiometricsFromAppLabelID}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${ConfiguredBiometricNativeTitle}[EN]
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${ConfiguredBiometricNativeTxt}[EN]
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BiometricsStatusBtnID}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${BiometricsStatusBtnID}    checked    ${False}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${BiometricsStatusFromAppLabelTxtID}    Text
    ...    ${BiometricsStatusFromAppLabelTxt}[DesactivatedEN]
    Run Keyword And Continue On Failure    Click Element    ${backBtn}
    Run Keyword And Continue On Failure    Confirm/Cancel Logout        ${LogoutSubmenu}    ${LogoutPopUpTitle}[EN]
    ...    ${LogoutPopUpMessage}[EN]    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${PasscodeBtn}
    Run Keyword And Continue On Failure    Page Should Not Contain Element    ${LoginWithBiometricsButon}
    Run Keyword And Continue On Failure    Click Element    ${PasscodeBtn}
    Run Keyword And Continue On Failure    Landing to Passcode screen with different user    ${UserLoanAVAs}[username]
    ...    ${UserLoanAVAs}[password]    ${SmsOTPTitleTxt}[EN]    ${SmsOTPTxt}[EN]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Check Biometrics Enrollement / Login Screen    ${EnrollWithFingerPrintBtn}
    ...    ${SetBiometricsNativeTitleTxt}[EN]     ${SetBiometricsMsgTxt}[EN]     ${EnrollWithMyFingerprintButonTxt}[EN]
    Run Keyword And Continue On Failure    Click Element    ${EnrollWithFingerPrintBtn}
    Run Keyword And Continue On Failure    Check Native Popup for finger print enrollement / Login    ${SetBiometricsNativeTitleTxt}[EN]
    Run Keyword And Continue On Failure    Enter Fingerprint
    Run Keyword And Continue On Failure    Setup Complet
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[EN]
    ...    ${LogoutPopUpMessage}[EN]    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Check Biometrics Enrollement / Login Screen    ${LoginWithBiometricsButon}
    ...    ${LoginWithBiometricsBtnTxt}[EN]     ${LoginWithBiometricsTxt}[EN]     ${PasscodeBtnTxt}[EN]
    Run Keyword And Continue On Failure    Click Element    ${LoginWithBiometricsButon}
    Run Keyword And Continue On Failure    Check Native Popup for finger print enrollement / Login    ${LoginWithBiometricsBtnTxt}[EN]
    Run Keyword And Continue On Failure    Enter wrong fingerprint until passcode screen is displayed    ${ForgotPasscodeBtn}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}
    Close All


Login with Biometrics (Happy and Unhappy) - French formatting
    Run Keyword And Continue On Failure    Login    fr    FR    ${User1}[username]    ${User1}[password]
    ...    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${ManageMyBiometricsSubmenu}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${ManageMyBiometricsTitleTxt}[FR]
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${ConfigurationLabelID}    Text
    ...    ${ConfigurationLabelTxt}[NoConfigurateFR]
    Run Keyword And Continue On Failure    Page Should Not Contain Element    ${BiometricsStatusFromAppLabelID}
    Run Keyword And Continue On Failure    Page Should Not Contain Element    ${BiometricsStatusFromAppLabelTxtID}
    Run Keyword And Continue On Failure    Page Should Not Contain Element    ${BiometricsStatusBtnID}
    Run Keyword And Continue On Failure    Click Element    ${SetUpBiometricsFromAppLabelID}
    Run Keyword And Continue On Failure    Check Biometrics Enrollement / Login Screen    ${EnrollWithFingerPrintBtn}
    ...    ${SetBiometricsNativeTitleTxt}[FR]     ${SetBiometricsMsgTxt}[FR]     ${EnrollWithMyFingerprintButonTxt}[FR]
    Run Keyword And Continue On Failure    Click Element    ${EnrollWithFingerPrintBtn}
    Run Keyword And Continue On Failure    Check Native Popup for finger print enrollement / Login    ${SetBiometricsNativeTitleTxt}[FR]
    Run Keyword And Continue On Failure    Enter Fingerprint
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${ManageMyBiometricsTitleTxt}[FR]
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${ConfigurationLabelID}    Text
    ...    ${ConfigurationLabelTxt}[ConfigurateFR]
    Run Keyword And Continue On Failure    Page Should Contain Element    ${BiometricsStatusFromAppLabelID}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${BiometricsStatusFromAppLabelTxtID}    Text
    ...    ${BiometricsStatusFromAppLabelTxt}[ActivatedFR]
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${BiometricsStatusBtnID}    checked    ${True}
    Run Keyword And Continue On Failure    Click Element    ${SetUpBiometricsFromAppLabelID}
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${ConfiguredBiometricNativeTitle}[FR]
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${ConfiguredBiometricNativeTxt}[FR]
    Run Keyword And Continue On Failure    Click Element    ${NativeBtnOK}
    Run Keyword And Continue On Failure    Wait For Element Then Click    ${BiometricsStatusBtnID}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${BiometricsStatusBtnID}    checked    ${False}
    Run Keyword And Continue On Failure    Element Attribute Should Match    ${BiometricsStatusFromAppLabelTxtID}    Text
    ...    ${BiometricsStatusFromAppLabelTxt}[DesactivatedFR]
    Run Keyword And Continue On Failure    Click Element    ${backBtn}
    Run Keyword And Continue On Failure    Confirm/Cancel Logout        ${LogoutSubmenu}    ${LogoutPopUpTitle}[FR]
    ...    ${LogoutPopUpMessage}[FR]    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${PasscodeBtn}
    Run Keyword And Continue On Failure    Page Should Not Contain Element    ${LoginWithBiometricsButon}
    Run Keyword And Continue On Failure    Click Element    ${PasscodeBtn}
    Run Keyword And Continue On Failure    Landing to Passcode screen with different user    ${UserLoanAVAs}[username]
    ...    ${UserLoanAVAs}[password]    ${SmsOTPTitleTxt}[FR]    ${SmsOTPTxt}[FR]    ${HardcodedOTP}
    Run Keyword And Continue On Failure    Check Biometrics Enrollement / Login Screen    ${EnrollWithFingerPrintBtn}
    ...    ${SetBiometricsNativeTitleTxt}[FR]     ${SetBiometricsMsgTxt}[FR]     ${EnrollWithMyFingerprintButonTxt}[FR]
    Run Keyword And Continue On Failure    Click Element    ${EnrollWithFingerPrintBtn}
    Run Keyword And Continue On Failure    Check Native Popup for finger print enrollement / Login    ${SetBiometricsNativeTitleTxt}[FR]
    Run Keyword And Continue On Failure    Enter Fingerprint
    Run Keyword And Continue On Failure    Setup Complet
    Run Keyword And Continue On Failure    Access To Submenu From Bottom Toolbar    ${More}
    Run Keyword And Continue On Failure    Confirm/Cancel Logout    ${LogoutSubmenu}    ${LogoutPopUpTitle}[FR]
    ...    ${LogoutPopUpMessage}[FR]    ${ConfirmBtn}
    Run Keyword And Continue On Failure    Check Biometrics Enrollement / Login Screen    ${LoginWithBiometricsButon}
    ...    ${LoginWithBiometricsBtnTxt}[FR]     ${LoginWithBiometricsTxt}[FR]     ${PasscodeBtnTxt}[FR]
    Run Keyword And Continue On Failure    Click Element    ${LoginWithBiometricsButon}
    Run Keyword And Continue On Failure    Check Native Popup for finger print enrollement / Login    ${LoginWithBiometricsBtnTxt}[FR]
    Run Keyword And Continue On Failure    Enter wrong fingerprint until passcode screen is displayed    ${ForgotPasscodeBtn}
    Run Keyword And Continue On Failure    Wait Until Page Contains Element    ${MyProducts}    10s
    Close All
