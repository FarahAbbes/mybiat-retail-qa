*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem
#Resource    ../Ressources/RessourcesValue.robot

*** Variables ***
${InAppNextBtn}    id=tn.com.biat.mybiat.qa:id/next_btn
${ConfirmBtn}    id=android:id/button1
${CancelBtn}    id=android:id/button2
&{LoadingFailedErrorTitle}    EN=Loading failed    FR=Échec de chargement
&{LoadingFailedErrorDescription}    EN=An error has occurred. Please try again.    FR=Une erreur est survenue. Veuillez réessayer.

## Start page ##
${logoBIAT}    id=tn.com.biat.mybiat.qa:id/headerEmblem
${logoMyBIAT}    id=tn.com.biat.mybiat.qa:id/headerEmblem
${SubscribeBtn}    id=tn.com.biat.mybiat.qa:id/idBtnSkip
${SignInBtn}    id=tn.com.biat.mybiat.qa:id/signinButton
${EnrolledBtn}    id=tn.com.biat.mybiat.qa:id/signin
${TvSliderID}    id=tn.com.biat.mybiat.qa:id/idIVSlider
${TvSlider1stTitleID}    id=tn.com.biat.mybiat.qa:id/title_slider
${TvSlider2ndTitleID}    id=tn.com.biat.mybiat.qa:id/idTVSliderTitle
&{SignInTxt}    EN=log in    FR=se connecter
&{EnrolledTxt}    EN=Already enrolled in MyBIAT,    FR=Déjà souscrit à MyBIAT,
&{SubscribeTxt}    EN=New to MyBIAT ? Subscribe    FR=Nouveau à MyBIAT ? Souscrire
${CnxPopUpTitleID}    id=android:id/alertTitle
${CnxPopUpMessageID}    id=android:id/message
&{CnxPopUpTitle}    EN=You are offline    FR=Vous êtes hors ligne
&{CnxPopUpMessage}    EN=Would you please check your internet connection and try again.    
...    FR=Veuillez vérifier votre connexion Internet et réessayer.

### Welcome Screen ###
&{WelcomeScreenTitleTxt}    EN=Welcome to MyBIAT    FR=Bienvenue à MyBIAT
&{WelcomeScreenIndicationTxt}    EN=Please login to your account using your Email and Password    
...    FR=Veuillez utiliser votre Email et mot de passe pour vous connecter
${UsernameField}    id=tn.com.biat.mybiat.qa:id/usernameTIL
${PwdField}    id=tn.com.biat.mybiat.qa:id/passwordTIL
${ForgetPwdBtn}    id=tn.com.biat.mybiat.qa:id/forgottenPasswordEnrollment
${LoginBtn}    id=tn.com.biat.mybiat.qa:id/loginButton        #Enabled="false" or "true"
${ShowHidePwdBtn}    id=tn.com.biat.mybiat.qa:id/text_input_end_icon        
#default status password attribute is true when clicking on btn password is shown and password attribute value became false

&{UsernameFieldTxt}    EN=Type your Email    FR=Saisir votre Email
&{PwdFieldTxt}    EN=Type your Password    FR=Saisir votre mot de passe
&{ForgetPwdTxt}    EN=Forgot password?    FR=Mot de passe oublié ?
&{LoginTxt}    EN=Login    FR=Connexion
&{WrongCredentialsTitle}    EN=Incorrect credentials    FR=Paramètres d’accès incorrects
&{WrongCredentialsMessage}    EN=Please check your credentials    FR=Veuillez vérifier vos paramètres d’accès
&{LockedUserTitle}    EN=Authentication failed    FR=Problème d’authentification
&{LockedUserMessage1}    EN=Your account is locked.    FR=Votre compte est verrouillé.
&{LockedUserMessage2}    EN=Please contact the CUSTOMER RELATIONSHIP CENTER on 31 31 18 18, or your branch to unlock it.    
...    FR=Veuillez contacter le CENTRE DE RELATION CLIENT au 31 31 18 18, ou votre agence pour le déverrouiller.
${CancelBtnXpath}    xpath=//*[@text="ANNULER" or @text="CANCEL"]
${TryAgainViewLoader}    id=tn.com.biat.mybiat.qa:id/Button
${BalanceErrorTitleID}    id=tn.com.biat.mybiat.qa:id/titleBalance
${BalanceErrorDescriptionID}    id=tn.com.biat.mybiat.qa:id/descriptionBalance

##Change password screen
&{PasswordUpdatedSuccessfullyTitle}    EN=Password updated successfully    FR=Mot de passe mis à jour avec succès
&{PasswordUpdatedSuccessfullyMessage}    EN=Please log in with your email address and the new password    
...    FR=Veuillez vous connecter avec votre adresse e-mail et votre nouveau mot de passe
${PasswordUpdatedSuccessfullyBtn}    id=tn.com.biat.mybiat.qa:id/sucessFP
${ForgetPasswordEmailField}    id=tn.com.biat.mybiat.qa:id/fieldTIE
${BtnNextEmailChangePwd}    id=tn.com.biat.mybiat.qa:id/nextButton
&{ChangePasswordViewTitle}    EN=Change password    FR=Veuillez modifier votre mot de passe
&{ChangePasswordViewMessage1}    EN=12 characters password with uppercases, lowercases, symbols and numbers.    
...    FR=Votre mot de passe doit être composé d’au moins 12 caractères, une majuscule, une minuscule, un symbole et un chiffre.
&{ChangePasswordViewMessage2}    EN=For more security concern, the password must be different from the last three passwords you have already defined    
...    FR=Pour plus de sécurité, il doit être différent des trois derniers mots de passe que vous avez déjà défini.
${NewPasswordField}    id=tn.com.biat.mybiat.qa:id/newPasswordTIE
${ConfirmPasswordField}    id=tn.com.biat.mybiat.qa:id/confirmPasswordTIE
${NewPasswordNextButton}    id=tn.com.biat.mybiat.qa:id/passwordNextButton
${CancelUpdatePasswordViews}    id=tn.com.biat.mybiat.qa:id/cancelIcon
&{ErrorPwdMustBeDifferentTitle}    EN=Password security policy    FR=Politique de sécurité du mot de passe
&{ErrorPwdMustBeDifferentMessage1}    EN=Password must have: 12 characters with uppercase, lowercases, symbols, and numbers    
...    FR=Le mot de passe doit être composé d'au moins: 12 caractères, une majuscule, une minuscule, un symbole et un chiffre
&{ErrorPwdMustBeDifferentMessage2}    EN=For more security concern, the password must be different from the last three passwords you have already defined
...    FR=Pour plus de sécurité, il doit être différent des trois derniers mots de passe que vous avez déjà défini.
&{ErrorPwdDoNotMatchTitle}    EN=Passwords do not match    FR=Les mots de passe ne correspondent pas
&{ErrorPwdDoNotMatchMessage}    EN=Confirmed password does not match with the entered one    FR=Veuillez vérifier les mots de passe saisis

### SMS OTP Screen ###
&{SmsOTPTitleTxt}    EN=Phone number authentication    FR=Authentification par numéro de téléphone    #FR=Authentification de votre numéro de téléphone (
#&{SmsOTPTxt}    EN=Please enter the code received on your phone    FR=Veuillez saisir le code que vous avez reçu sur votre téléphone
${SmsOTPField}    id=tn.com.biat.mybiat.qa:id/usernameTIE   #(same as ${UsernameField} in welcome screen to be updated)
${HardcodedOTP}    123456
${IncorrectOTP}    456789
${ResendOTPBtn}    id=tn.com.biat.mybiat.qa:id/resendOtp
&{ResendOTPTxt}    EN=SMS not received? Resend    FR=SMS non reçu? Renvoyer
&{SmsOTP1stAttemptTxt}    EN=Please enter the code received on your phone. You have 2 attempts to authenticate your phone number.
...    FR=Veuillez saisir le code que vous avez reçu sur votre téléphone (2 tentatives restantes)
&{SmsOTP2ndAttemptTxt}    EN=Please enter the code received on your phone. You have 1 attempt to authenticate your phone number.
...    FR=Veuillez saisir le code que vous avez reçu sur votre téléphone (1 seule tentative restante)
&{UserBlockedAlertTitleTxt}    EN=MyBIAT account locked    FR=Votre compte MyBIAT est bloqué
&{UserBlockedAlertMessageTxt}    EN=You failed to authenticate your phone number
...    FR=Vous n'avez pas réussi à authentifier votre numéro de téléphone
&{UserBlockedAlertMessage2Txt}    EN=Please contact the CUSTOMER RELATIONSHIP CENTER on 31 31 18 18, or your branch to unlock
...    FR=Veuillez contacter le CENTRE DE RELATION CLIENT au 31 31 18 18, ou votre agence pour le débloquer
${NextBtn}    id=tn.com.biat.mybiat.qa:id/loginButton    #(same as ${LoginBtn} in welcome screen to be updated)    #Enabled="false" or "true"
&{NextTxt}    EN=Next    FR=Suivant
&{IncorrectOTPErrorTitle}    EN=Incorrect code    FR=Code incorrect
&{IncorrectOTPErrorMessage}    EN=Please try again    FR=Veuillez réessayer
&{ExpiredOTPErrorTitle}    EN=Verification code expired    FR=Le code est expiré
&{ExpiredOTPErrorMessage}    EN=Please resend a new SMS    FR=Veuillez renvoyer un nouveau SMS

### SMS OTP Validation ###
&{ValidationWithOTPTitle}    EN=OTP code verification    FR=Vérification du code OTP
&{ValidationWithOTPDescription}    EN=Please enter the code received on your phone    FR=Veuillez saisir le code que vous avez reçu sur votre téléphone.


### Biometrics variables ###
${LoginWithBiometricsButon}    id=tn.com.biat.mybiat.qa:id/biometric_btn
#&{LoginWithBiometricsBtnTxt}    EN=Log in with Fingerprint    FR=Se connecter avec Empreinte Digitale
&{LoginWithBiometricsBtnTxt}    EN=Log in with biometrics    FR=Se connecter avec biométrie
&{LoginWithBiometricsTxt}    EN=Please use your biometric credentials to log in    FR=Veuillez utiliser vos identifiants biométriques pour vous connecter
${EnrollWithFingerPrintBtn}    id=tn.com.biat.mybiat.qa:id/fingerprintBtn
#&{EnrollWithMyFingerprintButonTxt}    EN=Enroll my Fingerprint    FR=Enregistrer mon Empreinte Digitale
&{EnrollWithMyFingerprintButonTxt}    EN=Enroll my Biometrics     FR=Enregistrer ma biométrie
&{SetBiometricsNativeTitleTxt}    EN=Set my biometrics    FR=Enregistrer mes accès biométriques
&{SetBiometricsMsgTxt}    EN=Please click on the button to configure your biometrics    FR=Veuillez cliquer sur le bouton pour enregistrer vos identifiants biométriques
${FingerprintCorrectID}    45146572
${FingerprintWrongID}    id=1
&{FastLoginWithBiometrics}
${CancelBiometricsNativeBtnXpath}    xpath=//*[@text="Annuler" or @text="Cancel"]
${SetUpBiometricsFromAppLabelID}    id=tn.com.biat.mybiat.qa:id/biometricCl
${SetUpBiometricsFromAppLabelTxtID}    id=tn.com.biat.mybiat.qa:id/biometriclabel
${ConfigurationLabelID}    id=tn.com.biat.mybiat.qa:id/configurationlabel
&{ConfigurationLabelTxt}    ConfigurateEN=Configured    NoConfigurateEN=Non configured    ConfigurateFR=Configurés    NoConfigurateFR=Non configurés
${BiometricsStatusFromAppLabelID}    id=tn.com.biat.mybiat.qa:id/fidoManagmentCl
${BiometricsStatusBtnID}    id=tn.com.biat.mybiat.qa:id/fidoswitch
${BiometricsStatusFromAppLabelTxtID}    id=tn.com.biat.mybiat.qa:id/fidolabel
&{BiometricsStatusFromAppLabelTxt}    ActivatedEN=Biometrics access activated    ActivatedFR=Accès biométrique activé    DesactivatedEN=Biometrics access deactivated    DesactivatedFR=Accès biométrique désactivé
&{ConfiguredBiometricNativeTitle}    EN=Biometric access    FR=Accès biométrique
&{ConfiguredBiometricNativeTxt}    EN=Biometric access already set    FR=Accès biométrique déjà configuré

### Passcode Screen ###
${ChoosePassCodeViewTitle}    xpath=//*[@text="Choose a PassCode" or @text="Veuillez choisir un PassCode"]
&{PassCodePageTitle}    EN=Choose a PassCode    FR=Veuillez choisir un PassCode
&{PassCodePageTitle2}    EN=For a quick access to MyBIAT, please create a Passcode of 6 numbers which must not be identical or consecutive    FR=Pour un accès rapide à MyBIAT, veuillez créer un Passcode de 6 chiffres qui ne doivent pas être identiques ou consécutifs
&{PasscodeErrorTitle}    EN=PassCode security policy    FR=Politique de sécurité du PassCode
&{PasscodeErrorTxt}    EN=PassCodes with consecutive numbers are not authorized    FR=Un PassCode avec des chiffres consécutifs ne sera pas autorisé
&{PasscodeErrorTxt2}    EN=Passcodes with 6 identical numbers sequence are not authorized    FR=Un PassCode avec une séquence de 6 chiffres identiques ne sera pas également autorisé
${ConfirmPasscodeViewTitle}    xpath=//*[@text="Confirm PassCode" or @text="Confirmer le PassCode"]
&{ConfirmPasscodeErrorTitle}    EN=PassCodes do not match    FR=Le PassCode saisi ne correspond pas au précédent
&{ConfirmPasscodeErrorTxt}    EN=Confirmed PassCode does not match with the entered one    FR=Le PassCode confirmé ne correspond pas au PassCode initialement saisi
${NativeBtnOK}    id=android:id/button1
${PasscodeBtn}    id=tn.com.biat.mybiat.qa:id/passcode_btn
&{PasscodeBtnTxt}    EN=Login with PassCode    FR=Se connecter via PassCode
${ForgotPasscodeBtn}    id=tn.com.biat.mybiat.qa:id/forgotPasscod
&{ForgotPasscodeTitle}    EN=Forgot PassCode?    FR=PassCode oublié ?
&{ForgotPasscodeTxt}    EN=Are you sure you want to set a new PassCode?    FR=Voulez-vous vraiment définir un nouveau PassCode?
&{LoginWithWrongPassCodeErrorTitle}    EN=Please check your PassCode.     FR=Veuillez vérifier votre PassCode
&{LoginWithWrongPassCode1stErrorTxt}    EN=(Maximum 2 attempts)    FR=Vous disposez de 2 tentatives restantes
&{LoginWithWrongPassCode2ndErrorTxt}    EN=(Maximum 1 attempt)    FR=Vous disposez d’une seule tentative restante
&{LoginWithWrongPassCodeLastErrorTitle}    EN=Authentification failed via PassCode    FR=
&{LoginWithWrongPassCodeLastErrorTxt}    EN=To continue, please try to login with your username and password.    FR=

### Skip Biometrics process ###
${LaterBtn}    id=tn.com.biat.mybiat.qa:id/skipBiometric
${SaveCredentials}    id=android:id/autofill_save_yes
${DontSaveCredentials}    id=android:id/autofill_save_no

### APP Variables ###
${Products}      id=tn.com.biat.mybiat.qa:id/productsFragment
#${Transfers}    id=tn.com.biat.mybiat.qa:id/transfer
${Checkbooks}    id=tn.com.biat.mybiat.qa:id/checkbookJourney

${More}    id=tn.com.biat.mybiat.qa:id/moreJourney
&{MyProductsTitleTxt}    EN=My products    FR=Mes produits
&{TransfersTitleTxt}    EN=Transfers    FR=Virements
&{CheckbooksTitleTxt}    EN=Checkbooks Management   FR=Gestion de chéquiers
#&{CardsTitleTxt}    EN=    FR=
&{MoreTitleTxt}    EN=More    FR=Plus
&{ShareNativeTitle}    EN=Share    FR=Partager
${DownloadedFileNativeID}    id=android:id/content_preview_filename
${DownloadedFileLayoutOPPO}    id=android:id/content_preview_file_layout
${AllowDownloadTransfer}    id=com.android.permissioncontroller:id/permission_allow_button
${DenyDownloadTransfer}    id=com.android.permissioncontroller:id/permission_deny_and_dont_ask_again_button
&{InactivityErrorMessage}    EN=You’ve been inactive on MyBIAT for a while. Please re-login    FR=Vous étiez inactif sur MyBIAT depuis un moment. Veuillez vous reconnecter


### Products Variables ###
${EditRIB/IBAN1stAccount}    xpath=/hierarchy/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.view.ViewGroup/android.widget.FrameLayout[1]/android.widget.FrameLayout/android.view.ViewGroup/android.view.ViewGroup[2]/android.view.ViewGroup/android.widget.FrameLayout/androidx.recyclerview.widget.RecyclerView/android.widget.LinearLayout[1]/android.view.ViewGroup
${EditRIB/IBAN2ndAccount}    xpath=/hierarchy/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.view.ViewGroup/android.widget.FrameLayout[1]/android.widget.FrameLayout/android.view.ViewGroup/android.view.ViewGroup[2]/android.view.ViewGroup/android.widget.FrameLayout/androidx.recyclerview.widget.RecyclerView/android.widget.LinearLayout[2]/android.view.ViewGroup
${User1_Euro_Account}   xpath=//android.widget.LinearLayout[1]/android.view.ViewGroup
${User1_TND_Account}    xpath=//android.widget.LinearLayout[2]/android.view.ViewGroup
${User1_USD_Account}    xpath=//android.widget.LinearLayout[3]/android.view.ViewGroup
${User1_Euro_AccountNumber}    71-51-13732-0
${User1_TND_AccountNumber}    71-20-03603-8
${User1_USD_AccountNumber}    71-51-19253-4
&{EditRIB_PageTitle}    EN=Edit RIB/IBAN    FR=Edition RIB/IBAN
&{AccountIdentityTitle}    EN=Bank account identity    FR=Relevé d’Identité Bancaire
&{AccountIdentityTxt}    EN=This statement is intended to be given to your creditors or debtors to order transactions on your account (transfers, payments, etc.). Its use ensures you the right processing of the transactions and avoids your claims or booking delays.
...    FR=Ce relevé est destiné à être remis à vos créanciers ou débiteurs appelés à faire inscrire des opérations à votre compte (virements, paiements de quittances, etc.). Son utilisation vous garantit le bon enregistrement des opérations en cause et vous évite ainsi des réclamations pour erreurs ou retards d’imputation.
${RIB/IBAN_SectionTitle}    RIB - IBAN
&{RIB_LabelTitle}    EN=National Bank Account Number    FR=Identifiant national de compte bancaire - RIB
&{IBAN_LabelTitle}    EN=International Bank Account Number    FR=Identifiant international de compte bancaire - IBAN
&{AccountHolderLabel}    EN=Bank account holder    FR=Titulaire du compte bancaire
&{BIC_Label}    EN=Bank Identifier Code (BIC)    FR=Code d’identifiant bancaire (BIC)
&{OtherInformationsSectionTitle}    EN=Other informations    FR=Autres informations
&{AccountOpeningDateLabel}    EN=Account opening date    FR=Date d’ouverture du compte
&{NoProductsErrorTitle}    EN=No product available    FR=Aucun produit disponible
&{NoProductsErrorDescription}    EN=You currently have no products available    FR=Vous n’avez actuellement pas de produits disponibles.

${FilterBtn}    id=tn.com.biat.mybiat.qa:id/filterDenoueIV
${TransactionLabelTitleID}    id=tn.com.biat.mybiat.qa:id/operationDenoue
${DownloadBtn}    id=tn.com.biat.mybiat.qa:id/btndownload
${ExtractDownloadBtn}    id=tn.com.biat.mybiat.qa:id/downloadbtn
${FullExtractRadioBtn}    id=tn.com.biat.mybiat.qa:id/firstbtn
${CustomizedExtractRadioBtn}    id=tn.com.biat.mybiat.qa:id/secondbtn
${ResetBtnFromBottomSheet}    id=tn.com.biat.mybiat.qa:id/reset
&{DownloadExtractTitle}    EN=Download your extract    FR=
&{FullExtractTitle}    EN=Full extract    FR=
&{FullExtractDescription}    EN=Download your full extract    FR=
&{CustomExtractTitle}    EN=Custom extract    FR=
&{CustomExtractDescription}    EN=Customize your extract before downloading    FR=
${SearchBtn}    id=tn.com.biat.mybiat.qa:id/btnSearch
${SearchField}    id=tn.com.biat.mybiat.qa:id/search_src_text
${TransactionSearchResult}    id=tn.com.biat.mybiat.qa:id/operationDenoueCl
${EndOfList}    id=tn.com.biat.mybiat.qa:id/endoflist
${CloseBtn}    id=tn.com.biat.mybiat.qa:id/closeBtn
${StartDateField}    id=tn.com.biat.mybiat.qa:id/dateStartEditTxt
${EndDateField}    id=tn.com.biat.mybiat.qa:id/dateEndEditTxt
${MinAmountField}    id=tn.com.biat.mybiat.qa:id/inputMinAmount
${MaxAmountField}    id=tn.com.biat.mybiat.qa:id/inputMaxAmount
${DebitRadioBtn}    id=tn.com.biat.mybiat.qa:id/debitRB
${CreditRadioBtn}    id=tn.com.biat.mybiat.qa:id/creditRB
&{TransactionLabelTitle}    EN=Billed transaction    FR=Opération dénouée
&{FiltersInterfaceTitle}    EN=Filters    FR=Filtres
&{DateRangeElements}    TitleEN=Date range    TitleFR=Date    StartEN=From    StartFR=De    EndEN=To    EndFR=A
&{AmountRangeElements}    TitleEN=Amount range    TitleFR=Montant    Min=Minimum    Max=Maximum
&{TransactionTypeElements}    TitleEN=Transaction type    TitleFR=Type opération    DebitEN=Debit    DebitFR=Débit
...    CreditEN=Credit    CreditFR=Crédit
${DateRangeTitleID}    id=tn.com.biat.mybiat.qa:id/dateRangeTitle
${StartDateTitleID}    id=tn.com.biat.mybiat.qa:id/fromTitle
${EndDateTitleID}    id=tn.com.biat.mybiat.qa:id/toTitle
${AmountRangeTitleID}    id=tn.com.biat.mybiat.qa:id/amountRangeTitle
${MinAmountTitleID}    id=tn.com.biat.mybiat.qa:id/minTitle
${MaxAmountTitleID}    id=tn.com.biat.mybiat.qa:id/maxTitle
${TransactionTypeTitleID}    id=tn.com.biat.mybiat.qa:id/transactionTitle
${ApplyFilterBtn}    id=tn.com.biat.mybiat.qa:id/applyFilterbtn
${AppliedFilterRemoveBtn}    xpath=//android.view.View[@content-desc="Supprimer Débit"]
${AppliedTransactionTypeFilter}    xpath=//android.widget.Button[4]
${ResetFilters}    id=tn.com.biat.mybiat.qa:id/resetTitle
&{StartDateFieldTxt}    EN=Start date    FR=Date de début
&{EndDateFieldTxt}    EN=End date    FR=Date de fin
&{AmountFieldTxt}    Min=Minimum    Max=Maximum
&{NoTransactionsViewTitle}    EN=No transaction to display    FR=Aucune transaction à afficher
&{NoTransactionsViewDescription}    EN=You have no new transactions within the last twelve months
...    FR=Vous n’avez effectué aucune nouvelle transaction au cours des douze derniers mois
${BackFromTransactionScreen}    id=tn.com.biat.mybiat.qa:id/btnBack
${investmentPartTitle}    xpath=//*[@text="Placements" or @text="Investment Accounts"]
${NoInvestmentAccount}    xpath=//*[@text="Placement en devise"]
${InvestmentAccount}    xpath=//*[@text="Compte de placement"]
&{NoInvestmentAccountErrorTitle}    EN=No investment account statement to display    FR=Vous ne disposez actuellement d’aucun relevé de placement
${NoDataCreditAccount}    xpath=//*[@text="CREDIT FLEXIMMO"]
${CreditAccountWithData}    xpath=//*[@text="CREDIT AMENAGEMENT IMMOBILIER"]
${CreditAccountPartTitle}    xpath=//*[@text="Crédits à l’immobilier" or @text="Residential Mortgages"]
${ProjetAvenirPartTitle}    xpath=//*[@text="Projet Avenir"]
${ProjectAvenirElement}    xpath=//*[@text="KHALED OMRI"]
${InvestmentAccountDetails}    id=tn.com.biat.mybiat.qa:id/invstmentRv
${InvestmentDateID}    id=tn.com.biat.mybiat.qa:id/dateTv
${InvestmentAmountID}    id=tn.com.biat.mybiat.qa:id/amountTv
${InvestmentInterestID}    id=tn.com.biat.mybiat.qa:id/InteretBrutsTv
${InvestmentPrincipalAmountID}    id=tn.com.biat.mybiat.qa:id/PrincipalTv
${InvestmentRSAmountID}    id=tn.com.biat.mybiat.qa:id/MontantRSTv
${InvestmentDateValueID}    id=tn.com.biat.mybiat.qa:id/dateTvValue
${InvestmentAmountValueID}    id=tn.com.biat.mybiat.qa:id/amountTvValue
${InvestmentInterestID}    id=tn.com.biat.mybiat.qa:id/InteretBrutsTvValue
${InvestmentPrincipalAmountID}    id=tn.com.biat.mybiat.qa:id/PrincipalTvValue
${InvestmentRSAmountID}    id=tn.com.biat.mybiat.qa:id/MontantRSTvValue
#${InvestmentDateTxt}    Date
#&{InvestmentAmountTxt}    EN=Amount    FR=Montant
#&{InvestmentInterestTxt}    EN=Interest    FR=Intérêt
#&{InvestmentPrincipalAmountTxt}    EN=Principal amount    FR=Montant principal
#&{InvestmentRSAmountTxt}    EN=RS amount    FR=Montant RS
&{ProjetAvenirScreenTitle}    EN=Projet Avenir details    FR=Détails du Projet Avenir
${ProjetAvenirAmountsSectionID}    id=tn.com.biat.mybiat.qa:id/amountsSection
${ProjetAvenirDatesSectionID}    id=tn.com.biat.mybiat.qa:id/datesSection
${ProjetAvenirRedemptionSectionID}    id=tn.com.biat.mybiat.qa:id/redemptionSection
&{InvestDetailsTitle}    EN=Investment details    FR=Détails du placement
&{InvestProductDetailsTxt}    EN=Investment product details    FR=Détails du produit Placement
&{InvestAmountsDetailsTxt}    EN=Amounts    FR=Montants
&{InvestInterestDetailTxt}    EN=Interest details    FR=Détails des intérêts
${CreditDetailsSection}    id=tn.com.biat.mybiat.qa:id/creditDetailsSection
${NextDueDateSection}    id=tn.com.biat.mybiat.qa:id/nextDueDateSection
${InterestSection}    id=tn.com.biat.mybiat.qa:id/interestSection
${OutstandingAmountSection}    id=tn.com.biat.mybiat.qa:id/oustandingAmountSection
${SecuritiesPartTitle}    xpath=//*[@text="Securities" or @text="Titres"]
${SecuritiesAccount}    xpath=//*[@text="Bons de trésor à court terme"]
${SecurityDetailsSectionTitle}    id=tn.com.biat.mybiat.qa:id/securityDetailsSectionTitle
${SecurityDetailsSection}    id=tn.com.biat.mybiat.qa:id/securityDetailsSection
&{SecuritiesDetailsTitleTxt}    EN=Security details    FR=Détails du titre

${LOC_WORKSPACE_BY_NAME}    android=new UiSelector().className("androidx.cardview.widget.CardView").childSelector(new UiSelector().resourceId("tn.com.biat.mybiat.qa:id/workspaceName").text("{WORKSPACE_NAME}"))
### Transfers Variables ###
#${PrepaidCarsLoadFundsSubmenu}    xpath=//android.view.ViewGroup[@content-desc=", Chargement de mes cartes, Chargez des fonds sur mes cartes prépayées" or @content-desc=", Load funds on my prepaid cards, Load funds on my prepaid cards"]
#${TransferToMyAccountSubmenu}    xpath=//android.view.ViewGroup[@content-desc=", Virement vers mes comptes, Effectuez un virement entre mes propres comptes" or @content-desc=", Transfer to my accounts, Transfer between my accounts"]
#${TransferToAnOtherAccountSubmenu}    xpath=//android.view.ViewGroup[@content-desc=", Virement vers un autre bénéficiaire, Effectuez un virement à un bénéficiaire" or @content-desc=", Transfer to another account, Transfer to your beneficiary"]
#${TransferToProjectAvenirSubmenu}    xpath=//android.view.ViewGroup[@content-desc=", Virement vers Projet Avenir, Effectuez un virement vers un Projet Avenir" or @content-desc=", Transfer to Projet Avenir, Transfer to Projet Avenir"]
#${BeneficiariesSubmenu}    xpath=//android.view.ViewGroup[@content-desc=", Liste des bénéficiaires, Afficher la liste de vos bénéficiaires" or @content-desc=", Beneficiaries list, Display the list of my beneficiaries"]
#&{PrepaidCarsLoadFundsSubmenuTitleTxt}    EN=Load funds on my prepaid cards    FR=Chargement de mes cartes
#&{TransferToMyAccountSubmenuTitleTxt}    EN=Transfer to my accounts    FR=Virement vers mes comptes
#&{TransferToAnOtherAccountSubmenuTitleTxt}    EN=Transfer to another account    FR=Virement vers un autre bénéficiaire
#&{TransferToProjectAvenirSubmenuTitleTxt}    EN=Transfer to Projet Avenir    FR=Virement vers Projet Avenir
#&{BeneficiariesSubmenuTitleTxt}    EN=Beneficiaries list    FR=Liste des bénéficiaires

#${SenderTitleID}    id=tn.com.biat.mybiat.qa:id/choose_account_sender
#${SenderAccountSelector}    id=tn.com.biat.mybiat.qa:id/accountSelectSender
#${ReceiverTitleID}    id=tn.com.biat.mybiat.qa:id/choose_account_receiver
#${ReceiverAccountSelector}    id=tn.com.biat.mybiat.qa:id/accountSelectReceiver
#${ReceiverRIBTitleID}    id=tn.com.biat.mybiat.qa:id/rib_label
#${ReceiverRIBField}    id=tn.com.biat.mybiat.qa:id/editTextRibNumber
#${AmountToSendTitleID}    id=tn.com.biat.mybiat.qa:id/choose_amount
#${AmountToSendFieldID}    id=tn.com.biat.mybiat.qa:id/editTextAmount
#${TransferDescriptionTitleID}    id=tn.com.biat.mybiat.qa:id/descriptionTV
#${TransferDescriptionFieldID}    id=tn.com.biat.mybiat.qa:id/description
#${ReceiverBenefFieldID}    id=tn.com.biat.mybiat.qa:id/editTextName
#${CurrencySelectorID}    id=tn.com.biat.mybiat.qa:id/currencySpinner


${Selected Currency}    xpath=//android.widget.CheckedTextView[@index='1']

#&{SenderAccountTxt}    EN=From account    FR=Compte émetteur
#&{CardReceiverTxt}    EN=To card    FR=Carte prépayée
#${PAReceiverTxt}    Projet Avenir
#&{MyAccountReceiverTxt}    EN=To account    FR=Compte bénéficiaire
#${TransferDescriptionTxt}    Description
#&{AccountRIBTxt}    EN=Account number/RIB    FR=Numéro de compte/RIB
#${SelectBenefBtnForTransfers}    id=tn.com.biat.mybiat.qa:id/contactIv
&{PADescriptionMessage}    EN=The update of your Projet Avenir contract with the amount of the transfer you have just issued will be visible on MyBIAT in the coming days given the processing period.    FR=La mise à jour de votre contrat Projet Avenir par le montant du virement que vous venez d’émettre sera visible sur MyBIAT dans les prochains jours compte tenu des délais de traitement.
#&{AccountSelectionTitleTxt}    EN=Account selection    FR=Sélection de comptes
#${SelectedAccountID}    xpath=//android.view.ViewGroup/android.view.ViewGroup[2]/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[2]
${SelectedAccountToPAID}    xpath=//android.view.ViewGroup/android.view.ViewGroup[2]/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup
#&{CardSelectionTitleTxt}    EN=Card selection    FR=Sélection de cartes
${ToMyAccountSelectedEuroAccountID}    xpath=//android.view.ViewGroup/android.view.ViewGroup[2]/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[1]
${SelectedBenef}    xpath=//android.widget.FrameLayout/android.view.ViewGroup/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[1]/androidx.cardview.widget.CardView/android.widget.LinearLayout/android.view.ViewGroup
${ConfirmTransferBtn}    id=tn.com.biat.mybiat.qa:id/verifyButton
#&{AmountErrorMessage}    EN=Amount cannot be lower than the minimum allowed amount for this card type    FR=Le montant ne peut pas être inférieur au montant minimum autorisé pour ce type de carte
&{CurrencyErrorTitle}    EN=Only TND currency is accepted for this type of transfer    FR=Seule la devise TND est autorisée pour ce type de virements
&{CurrencyErrorMessage}    EN=Please select TND in the currency field    FR=Veuillez sélectionner TND dans le champs devise
#&{TransferPaymentReviewScreenTitle}    EN=Review funds loading    FR=Confirmation du chargement    TransferEN=Review transfer    TransferFR=
#&{RejectScreenErrorTitle}    EN=Funds loading rejected    FR=Chargement rejeté
#&{RejectScreenErrorMessage}    EN=The funds loading that you have just submitted was rejected.    FR=Le chargement que vous venez d’émettre a été rejeté.
&{SuccessScreenTitle}    EN=Transfer processed successfully    FR=Virement émis avec succès
&{SuccessScreenMessage}    EN=The transfer that you have just submitted was processed successfully.    FR=Le virement que vous venez d’émettre a été pris en charge avec succès.
${ConfirmWithSms}    id=tn.com.biat.mybiat.qa:id/smsBtn
&{ConfirmWithBiometrics}    EN=Confirm with biometrics    FR=Se connecter avec biométrie
${SubmitSMSOTPForTransfer}    id=tn.com.biat.mybiat.qa:id/buttonSubmit
&{DownloadTransferOrderTitle}    EN=Download the transfer order    FR=Télécharger l'ordre de virement
&{DownloadTransferOrderMessage}    EN=Download the transfer order now to keep a copy. Please note that the receipt will no longer be available.    FR=Téléchargez l’ordre de virement dès maintenant pour conserver une copie. Notez que le reçu ne sera plus disponible ultérieurement.

#&{NoEligibleCardsTitle}    EN=No eligible cards to load funds    FR=Pas de cartes prépayées éligibles
#&{NoEligibleCardsMessage}    EN=You do not have an eligible prepaid card    FR=Vous n’avez pas de carte prépayée éligible pour chargement
#&{NoEligibleToAccounts}    EN=No eligible to accounts    FR=Pas de comptes bénéficiaires éligibles
#&{NoEligibleToAccountsMessage}    EN=You do not have an account eligible for a transfer    FR=Vous n’avez pas de compte éligible pour bénéficier d’un virement
#&{NoSavedBenefMessage}    EN=You have no stored beneficiary    FR=Vous n’avez pas de bénéficiaire enregistré
#&{NoPAMessage}    EN=No eligible Projet Avenir contract for transfer    FR=Vous n’avez pas de contrat Projet Avenir éligible pour émettre un virement

${NowBtn}    xpath=//android.widget.LinearLayout[@content-desc="Now" or @content-desc="Maintenant"]
${ScheduledBtn}    xpath=//android.widget.LinearLayout[@content-desc="Scheduled" or @content-desc="Programmé"]
${RecurringBtn}    xpath=//android.widget.LinearLayout[@content-desc="Recurring" or @content-desc="Permanent"]
#&{PeriodicityTxt}    EN=Periodicity    FR=Périodicité
#&{NowTxt}    EN=Now    FR=Maintenant
#&{ScheduledTxt}    EN=Scheduled    FR=Programmé
#&{RecurringTxt}    EN=Recurring    FR=Permanent

### Contact Variables ###
${BackCloseAnyContactSubmenu}    xpath=//android.widget.ImageButton[@content-desc="Navigate up" or @content-desc="Revenir en haut de la page"]
${FindContactBtnId}    id=tn.com.biat.mybiat.qa:id/rcj_menu_search_contact
${SearchContactField}    id=tn.com.biat.mybiat.qa:id/rcj_searchScreen_searchBar
&{AddContactSubmenuTitleTxt}    EN=Add beneficiary    FR=Ajouter un bénéficiaire
${AddContactBtnView}    id=tn.com.biat.mybiat.qa:id/rcj_menu_add_contact
${BeneficiariesListViewHeader}    id=tn.com.biat.mybiat.qa:id/rcj_contactListScreen_toolbarLayout
${NewBenefNameLabelTitle}    id=tn.com.biat.mybiat.qa:id/rcj_contactFormScreen_nameLabel
${NewBenefNameField}    id=tn.com.biat.mybiat.qa:id/rcj_contactFormScreen_nameField
${NewBenefAccountNumberLabelTitle}    id=tn.com.biat.mybiat.qa:id/rcj_contactFormScreen_identifierLabel
${NewBenefAccountNumberField}    id=tn.com.biat.mybiat.qa:id/rcj_contactFormScreen_identifierField
${SaveNewBenef}    id=tn.com.biat.mybiat.qa:id/rcj_contactFormScreen_submitButton
&{ErrorWhenAddBenefFieldEmpty}    EN=Would you please check the entered data    FR=Veuillez vérifier les données saisies
${TestContact}    xpath=//android.view.ViewGroup[2]
${TestContactNameID}    xpath=//android.view.ViewGroup[2]/androidx.cardview.widget.CardView/android.widget.LinearLayout/android.widget.FrameLayout/android.view.ViewGroup/android.widget.TextView[1]
${TestContactAccountNumberID}    xpath=//android.view.ViewGroup[2]/androidx.cardview.widget.CardView/android.widget.LinearLayout/android.widget.FrameLayout/android.view.ViewGroup/android.widget.TextView[2]
${EditContactBtn}    id=tn.com.biat.mybiat.qa:id/rcj_menu_edit_contact
${DeleteContactBtn}    id=tn.com.biat.mybiat.qa:id/rcj_menu_delete_contact
${ContactViewTitleID}    id=tn.com.biat.mybiat.qa:id/rcj_contactDetailsScreen_title
${BenefAccountViewDetailsTitleID}    id=tn.com.biat.mybiat.qa:id/rcj_contactDetailsScreen_cardTitle
${BenefNameTitleID}    id=tn.com.biat.mybiat.qa:id/rcj_contactDetailsScreen_cardTitle
${BenefNameID}    id=tn.com.biat.mybiat.qa:id/rcj_contactDetailsScreen_contactName
${BenefAccountNumberTitleID}    id=tn.com.biat.mybiat.qa:id/rcj_contactDetailsScreen_identifierTitle
${BenefAccountNumberID}    id=tn.com.biat.mybiat.qa:id/rcj_contactDetailsScreen_identifierValue
&{BenefAccountViewDetailsTitle}    EN=Beneficiary’s account    FR=Compte bénéficiaire
#&{BenefNameTitle}    EN=Beneficiary’s name    FR=Nom du bénéficiaire
&{BenefValues}    Name=Test    AccountNumber=7120030170
&{UpdatedBenefValues}    Name=Test    AccountNumber=7120030170
&{BenefAccountNumberTitle}    EN=Beneficiary’s account number    FR=Numéro du compte bénéficiaire
${ClearSearchFieldBtn}    id=tn.com.biat.mybiat.qa:id/rcj_searchScreen_clearButton
${NoContactFoundErrorIcon}    id=tn.com.biat.mybiat.qa:id/rcj_contactListPlaceholder_iconDecoration
${NoContactFoundErrorTitleID}    id=tn.com.biat.mybiat.qa:id/rcj_contactListPlaceholder_title
&{NoContactFoundErrorText}    EN=No results found    FR=Aucun résultat trouvé
${ContactFoundBySearch}    xpath=//android.view.ViewGroup/androidx.cardview.widget.CardView/android.widget.LinearLayout/android.widget.FrameLayout/android.view.ViewGroup
#${ContactFoundBySearch}    xpath=//android.view.ViewGroup
&{DeleteBenefConfirmationPopUpTitle}    EN=Delete beneficiary data    FR=Supprimer les données du bénéficiaire
&{DeleteBenefConfirmationPopUpMessage}    EN=Are you sure you want to delete the beneficiary from your beneficiaries list?    FR=Êtes vous sûr de vouloir supprimer le bénéficiaire de votre liste de bénéficiaires ?
&{BenefSuccessfullyDeleted}    EN=Beneficiary deleted successfully    FR=Les données du bénéficiaire ont été supprimées avec succès

### Checkbooks Variables ###
&{CheckbookPageTitle}    EN=Checkbooks Management    FR=Gestion de chéquiers
&{NewCheckbookOrderTxt}    EN=New checkbook order    FR=Commande d’un nouveau chéquier
&{FollowCheckbookTxt}    EN=Follow up of checkbook orders    FR=Suivi des commandes de chéquiers
${NewCheckbookOrderIcon}    id=tn.com.biat.mybiat.qa:id/checkbookIv
${NewCheckbookOrderLabel}    id=tn.com.biat.mybiat.qa:id/checkbookCl
${NewCheckbookOrderTxtID}    id=tn.com.biat.mybiat.qa:id/checkbookTv
${FollowCheckbookIcon}    id=tn.com.biat.mybiat.qa:id/followupIv
${FollowCheckbookLabel}    id=tn.com.biat.mybiat.qa:id/followupCl
${FollowCheckbookTxtID}    id=tn.com.biat.mybiat.qa:id/followupTv
${AccountSelector}    id=tn.com.biat.mybiat.qa:id/accountSelectCl
&{ChooseAnAccountLabelTxt}    EN=Choose an account    FR=Choisir un compte
&{NumberOfChecksLabelTxt}    EN=Number of checks    FR=Nombre de chèques
&{CrossedNoCrossedLabelTxt}    EN=Crossed/Not Crossed    FR=Barré/Non barré
&{PagesNumbersTxt}    25=25 pages    50=50 pages
&{CrossedChecksTxt}    EN=Crossed Checkbook    FR=Chéquier barré
&{NotCrossedChecksTxt}    EN=Not crossed checkbook    FR=Chéquier non barré
${CrossedChecksRadioBtn}    id=tn.com.biat.mybiat.qa:id/crossedButton
${NotCrossedChecksRadioBtn}    id=tn.com.biat.mybiat.qa:id/notCrossedButton
${25PagesRadioBtn}    id=tn.com.biat.mybiat.qa:id/page25
${50PagesRadioBtn}    id=tn.com.biat.mybiat.qa:id/page50
#${NextBtnOrderCheckbook}    id=tn.com.biat.mybiat.qa:id/next_btn
${FollowCheckbookErrorIcon}    id=tn.com.biat.mybiat.qa:id/error_image
&{NoCheckbookOrderTitleTxt}    EN=No current checkbook order    FR=Aucune commande de chéquier en cours
&{NoCheckbookOrderMsgTxt}    EN=You don’t have a current checkbook order.    FR=Vous n’avez pas de demande de chéquier en cours.
&{AlreadyHaveCheckbookErrorTxt}    EN=You already have a processing checkbook order.    FR=Vous avez déjà une commande de chéquier en cours de traitement.
&{NoEligibleAccountTitleTxt}    EN=No eligible accounts    FR=Pas de comptes éligibles
&{NoEligibleAccountErrorMsgTxt}    EN=You do not have an eligible account to issue a checkbook request    FR=Vous ne disposez pas de compte éligible pour émettre une commande de chéquier
${backBtn}    id=tn.com.biat.mybiat.qa:id/backBtn
${BtnBack}    id=tn.com.biat.mybiat.qa:id/btnBack
### Workspace journey variables ###
&{NoContextTitleTxt}    EN=No context found    FR=Aucun contexte trouvé
&{NoContextMsgTxt}    EN=There is no context assigned to your user account. Try again or contact your BIAT branch for further information.    FR=Il n’existe aucun contexte attribué à votre compte utilisateur .Veuillez rafraichir la page ou contacter votre agence BIAT pour plus de renseignements.
${LogoutBtn}    id=tn.com.biat.mybiat.qa:id/logoutButton

### Limited Access ###
#&{LimitedAccessTitleTxt}    EN=Limited access    FR=Accès limité
#&{LimitedAccessMessageTxt}    EN=Your current offer does not allow you to access to this feature. Please contact your branch to upgrade your offer.    FR=Votre offre actuelle ne vous donne pas accès à cette fonctionnalité. Veuillez vous adresser à votre agence pour mettre à jour votre offre.

### Cards Variables ###
${CardLayout}    id=tn.com.biat.mybiat.qa:id/payment_card_root
${CardPanID}    id=tn.com.biat.mybiat.qa:id/card_pan_text_view
${CardHolderNameID}    id=tn.com.biat.mybiat.qa:id/card_holder_text_view
${CardExpiryTitleID}    id=tn.com.biat.mybiat.qa:id/card_expiry_label_text_view
${CardExpiryTextID}    id=tn.com.biat.mybiat.qa:id/card_expiry_text_view
${CardDetailsLayout}    id=tn.com.biat.mybiat.qa:id/generalCardDetailsLayout
${LockCardLayout}    id=tn.com.biat.mybiat.qa:id/lockCardLayout
${cardLockerSwitch}    id=tn.com.biat.mybiat.qa:id/switch_locker        #Checked=False/True
${CardStatusID}    id=tn.com.biat.mybiat.qa:id/cardStatusTV
#&{BlockedByUserTxt}    EN=Blocked by the user    FR=Bloquée par l’utilisateur
#&{DeactivatedTxt}    EN=Deactivated    FR=Désactivée par la banque
#&{ExpiredTxt}    EN=Expired    FR=Expirée
#&{ExpiredErrorTitle}    EN=Your card has expired    FR=Votre carte est expirée
#&{ExpiredErrorTxt}    EN=Please contact the CUSTOMER RELATIONSHIP CENTER on 31 31 18 18, or your branch to get your new card
#...    FR=Veuillez contacter le CENTRE DE RELATION CLIENT au 31 31 18 18, ou votre agence pour obtenir une nouvelle carte
#&{LockUnlockCardTitle}    ENLocked=Card is blocked by the user    FRLocked=La carte est bloquée par l’utilisateur    ENUnlocked=Card is unlocked    FRUnlocked=La carte est active
#&{TapToLockUnlockCardTitle}    ENToUnlock=Tap to unlock it    FRToUnlock=Glisser pour la débloquer    ENToLock=Tap to lock it    FRToLock=Glisser pour la bloquer
#&{NoCardsErrorTitle}    EN=No cards to display    FR=Aucune cartes à afficher
#&{NoCardsErrorMessage}    EN=You have no cards to display    FR=Vous n’avez pas de cartes à afficher
#${CardAccountNumber}    id=tn.com.biat.mybiat.qa:id/tvAccNumber
#${CardBenefitsLayout}    id=tn.com.biat.mybiat.qa:id/cardBenefitsLayout
#&{CardBenefitsLayoutTitleTxt}    EN=Card benefits    FR=Avantages de la carte
#&{CardBenefitsLayoutDescriptionTxt}    EN=Consult the benefits of your card    FR=Consultez les avantages de votre carte
${TravelBenefit}    xpath=//android.view.ViewGroup/androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[1]
${EnsuranceBenefit}    xpath=//android.view.ViewGroup/androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[2]
${ConciergerieBenefit}    xpath=//android.view.ViewGroup/androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[3]

${BenefitTitleID}    id=tn.com.biat.mybiat.qa:id/tvTitle
${BenefitDescriptionID}    id=tn.com.biat.mybiat.qa:id/tvContent


### Bill payment Variables ###

${BillsSubmenuTitleID}    id=tn.com.biat.mybiat.qa:id/billPaymentTitleTv
${BillsSubmenuDescriptionID}    id=tn.com.biat.mybiat.qa:id/billPaymentDescTv
${BillDescriptionID}    id=tn.com.biat.mybiat.qa:id/billPaymentAddReferenceDescriptionTv
${BillImageIndication}    id=tn.com.biat.mybiat.qa:id/billPaymentAddReferenceIv
${BillRefField}    id=tn.com.biat.mybiat.qa:id/referenceEt
${BillBenefField}    id=tn.com.biat.mybiat.qa:id/billPaymentBenficiaryNameEt    #Benficiary
#${BillBenefIcon}    id=tn.com.biat.mybiat.qa:id/beneficaryIv    #beneficiary
${SaveRefTxtID}    id=tn.com.biat.mybiat.qa:id/saveBeneficaryTv
${SaveRefCheckBox}    id=tn.com.biat.mybiat.qa:id/saveBeneficaryCb
${BillRefFieldTxtID}    id=tn.com.biat.mybiat.qa:id/billPaymentReferenceTv
${BilBenefFieldTxtID}    id=tn.com.biat.mybiat.qa:id/billPaymentBenficiaryNameTv
#&{MyBillsTitle}    EN=My payments    FR=Mes paiements
#&{BillsSubmenuTitleTxt}    EN=Bills payment    FR=Paiement factures
&{BilBenefFieldTxt}    EN=Bill holder name    FR=Nom du titulaire de la facture
#&{BillPaymentSubmenuDescriptionTxt}    EN=Manage my payments securely    FR=Gérer mes paiements en toute sécurité
&{BillRefTitleTxt}    EN=Enter a reference    FR=Saisir une référence
&{BillDescriptionTxt}    STEGEN=To pay your bills, would you please enter your STEG subscription reference.
...    SONEDEEN=To pay your bills, would you please enter your SONEDE contract reference or your client code.
...    STAEN=To recharge your Tunisie Autoroutes subscriptions, please enter your subscription reference or your telephone number.
...    STEGFR=Pour payer vos factures, veuillez saisir la référence de votre abonnement STEG.
...    SONEDEFR=Pour payer vos factures, veuillez saisir la référence de votre contrat SONEDE ou votre code client.
...    STAFR=Pour recharger vos abonnements Tunisie Autoroutes, veuillez saisir la référence de votre abonnement ou votre numéro de téléphone.
&{SaveRefTxt}    EN=Save reference    FR=Enregistrer la référence
${DisplayMyInvoicesBtn}    id=tn.com.biat.mybiat.qa:id/next_btn
&{SaveRefPopUpTitle}    SuccessEN=Reference added successfully    SuccessFR=Référence enregistrée avec succès
...    AlreadySavedEN=This reference already exists
...    AlreadySavedFR=Cette référence existe déjà
...    AlreadySavedDescriptionEN=The reference you want to save exists in your list
...    AlreadySavedDescriptionFR=La référence que vous voulez enregistrer existe dans votre liste

${CloseAnyBillSubmenu}    id=tn.com.biat.mybiat.qa:id/closeIcone
&{NoSavedBillsScreenTitle}    EN=References list    FR=Liste des références
&{NoSavedBillsErrorTitle}    EN=No registered references    FR=Aucune référence enregistrée
&{NoSavedBillsErrorDescription}    EN=You have no registered references    FR=Vous n’avez pas de références enregistrées
&{NoSavedSubscriptionErrorTitle}    EN=No registered subscriptions    FR=Aucun abonnement enregistré
&{NoSavedSubscriptionErrorDescription}    EN=You have no registered subscriptions.    FR=Vous n’avez pas d’abonnements enregistrés.
${BillNumberID}    id=tn.com.biat.mybiat.qa:id/billReftv
${BillNameID}    id=tn.com.biat.mybiat.qa:id/billReftv
${BillDateID}    id=tn.com.biat.mybiat.qa:id/billAmounttv
&{BillReviewScreenTitle}    EN=Billing details    FR=
${DetailsTitleID}    id=tn.com.biat.mybiat.qa:id/details_title
${DetailsContentID}    id=tn.com.biat.mybiat.qa:id/result_details_content
${PayBillButton}    id=tn.com.biat.mybiat.qa:id/pay_btn
${AccountSelectionContainerID}    id=tn.com.biat.mybiat.qa:id/cAccounts
&{SelectAccountTitleView}    EN=Select a payment account    FR=Choisir un compte de paiement    STAEN=Select a recharge account    STAFR=Choisir un compte de recharge
&{SelectAccountDescriptionView}    EN=Please select an issuer account    FR=Veuillez sélectionner un compte émetteur
${DebitAccountForBills}    xpath=//android.widget.FrameLayout/android.widget.FrameLayout/android.view.ViewGroup/android.view.ViewGroup[2]/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[2]
${CreditAccountForBills}    xpath=//android.widget.FrameLayout/android.widget.FrameLayout/android.view.ViewGroup/android.view.ViewGroup[2]/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[3]

&{Company}    1=STEG    2=SONEDE
&{BillRejectionTitle}    EN=Payment rejected    FR=Paiement rejeté
&{BillRejectionDescription}    EN=The payment of the company Bill that you have just submitted was rejected.    FR=Le paiement de la facture company que vous venez d'émettre a été rejeté.
&{BillSuccessTitle}    EN=Payment submitted successfully    FR=Paiement effectué avec succès
&{BillSuccessDescription}    EN=The payment of the company Bill that you have just submitted was processed successfully.    FR=Le paiement de la facture company que vous venez d'émettre a été pris en charge avec succès.
&{STARechargeSuccessScreenTitle}    EN=Recharge submitted successfully    FR=Recharge effectuée avec succès
&{STARechargeSuccessScreenDescription}    EN=RThe recharge of Tunisie Autoroutes subscription that you have just submitted was processed successfully.    FR=La recharge de l'abonnement Tunisie Autoroutes que vous venez d'effectuer a été prise en charge avec succès.

# STEG #
${STEGButton}    id=tn.com.biat.mybiat.qa:id/stegPaymentCl
${STEGIcon}    id=tn.com.biat.mybiat.qa:id/stegPaymentIv
${STEGTxt}    STEG
&{BillRefFieldTxt}    EN=Subscription reference    FR=Référence de l’abonnement
${NoBillsRef}    12345678
&{MyBillsTitleView}    STEGEN=My STEG bills    STEGFR=Mes factures STEG    SONEDEEN=My SONEDE bills    SONEDEFR=Mes factures SONEDE    STAEN=My subscriptions    STAFR=Mes abonnements
&{NoBillsErrorTitle}    EN=No bills to pay    FR=Aucune facture à payer
&{NoBillsErrorDescription}    EN=You have no bills to pay    FR=Vous n’avez aucune facture à payer
&{NoSubscriptionsTitle}    EN=No subscription to recharge    FR=Aucun abonnement à recharger
&{NoSubscriptionsDescription}    EN=You have no subscriptions to recharge    FR=Vous n’avez pas d’abonnements à recharger


# SONEDE #
${SONEDEButton}    id=tn.com.biat.mybiat.qa:id/sonedePaymentCl
${SONEDEIcon}    id=tn.com.biat.mybiat.qa:id/phonePaymentIv
${SONEDETxt}    SONEDE
${ContractRadioBtn/SubscriptionRef}    id=tn.com.biat.mybiat.qa:id/radio_refernce
${CodeClientRadioBtn/PhoneNumber}    id=tn.com.biat.mybiat.qa:id/radio_code
&{CodeClientRefFieldTxt}    EN=Client code    FR=Code client


# STA #
${STAButton}    id=tn.com.biat.mybiat.qa:id/staPaymentCl
${STAIcon}    id=tn.com.biat.mybiat.qa:id/staPaymentIv
${STATxt}    	Tunisie Autoroutes
&{STASubscriptionRefFieldTxt}    EN=Subscription ref    FR=Ref Abonnement
&{SaveSTASubscriptionTxt}    EN=Save subscription    FR=Enregistrer l’abonnement
&{SelectAmountViewTitle}    EN=Select recharge amount    FR=Sélectionner le montant de la recharge
&{SelectAmountViewDescription}    EN=Would you please select the recharge amount.    FR=Veuillez sélectionner le montant de la recharge.
&{RechargeAmountTxt}    EN=Recharge amount    FR=Montant de la recharge
${AmountWarningMessageID}    id=tn.com.biat.mybiat.qa:id/warning_msg
${AmountDetailsAreaID}    id=tn.com.biat.mybiat.qa:id/repaymentDurationCl
${DisplayedAmountID}    id=tn.com.biat.mybiat.qa:id/montantValue
${MinAmountToRechargeID}    id=tn.com.biat.mybiat.qa:id/minDuration
${MaxAmountToRechargeID}    id=tn.com.biat.mybiat.qa:id/maxDuration


###Phone Recharge Variables ###
#&{PhoneRechargeSubmenuTitleTxt}    EN=Mobile Recharge    FR=Recharge téléphonique
#${PhoneRechargeSubmenuBtn}    id=tn.com.biat.mybiat.qa:id/phonePaymentCl
${PhoneRechargeSubmenuTitleID}    id=tn.com.biat.mybiat.qa:id/phonePaymentTitleTv
${PhoneRechargeSubmenuDescriptionID}    id=tn.com.biat.mybiat.qa:id/phonePaymentDescTv
#&{PhoneRechargeSubmenuDescriptionTxt}    EN=Recharge my phone line securely    FR=Recharger ma ligne téléphonique en toute sécurité
${OrangeSubmenuBtn}    id=tn.com.biat.mybiat.qa:id/orangePaymentCl
${OrangeSubmenuLogo}    id=tn.com.biat.mybiat.qa:id/orangeIv
${OrangeSubmenuTitle}    id=tn.com.biat.mybiat.qa:id/orangeTitleTv
${OoredooSubmenuBtn}    id=tn.com.biat.mybiat.qa:id/ooredooPaymentCl
${OoredooSubmenuLogo}    id=tn.com.biat.mybiat.qa:id/ooredooPaymentIv
${OoredooSubmenuTitle}    id=tn.com.biat.mybiat.qa:id/ooredooTitleTv
#&{Orange/OoredooRechargeTitleTxt}    EN=Enter recharge data    FR=Saisir les données de la recharge
#&{Orange/OoredooRechargeDescriptionTxt}    EN=Would you please enter the phone number and the recharge amount.    FR=Veuillez introduire le numéro de téléphone ainsi que le montant de la recharge.
#&{Orange/OoredooRechargePhoneNumberTxt}    EN=Phone number    FR=Numéro de téléphone
#&{Orange/OoredooRechargeRechargeAmountTxt}    EN=Recharge amount    FR=Montant de la recharge
#${PhoneNumberField}    id=tn.com.biat.mybiat.qa:id/linearLayoutPn
#${Orange/OoredooRechargeRechargeAmountTitleID}    id=tn.com.biat.mybiat.qa:id/rehcargeAmountTv
#${5TNDRadioBtn}    id=tn.com.biat.mybiat.qa:id/radio_5dt
#${10TNDRadioBtn}    id=tn.com.biat.mybiat.qa:id/radio_10dt
#&{AmountValueTxt}    5=5 TND    10=10 TND
#${IncorrectOrangePhoneNumber}    12345678
#${OrangePhoneNumber}    50290498
#@{IncorrectOrangePhoneNumber}=    Create List    8    9    10    11    12    13    14    15
#@{OrangePhoneNumber}=    Create List    12    7    9    16    7    11    16    14
#${UserProductsDebitAccount}    id=tn.com.biat.mybiat.qa:id/accountSelectCl[0]
#${UserProductsDebitAccount}    xpath=//android.view.ViewGroup/android.view.ViewGroup[2]/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[1]
#${UserProductsCreditAccount}    xpath=//android.view.ViewGroup/android.view.ViewGroup[2]/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[2]

#&{ChoosenAccountTxt}    EN=From account    FR=Compte émetteur
#${ChoosenAccountLabel}    id=tn.com.biat.mybiat.qa:id/accountSelectSender

#${PaymentsSubmenu}      accessibility_id=Payments
${PaymentsSubmenuEN}      accessibility_id=Payments
${PaymentsSubmenuFR}      accessibility_id=Paiements
### More Variables ###
#&{MoreMenuTitleTxt}    EN=More    FR=Plus
#&{ServicesSectionTitleTxt}    EN=Services    FR=Mes Services
 #&{PaymentsTitleTxt}    EN=Payments    FR=Paiements
&{SettingsSectionTitleTxt}    EN=Settings    FR=Paramètres
&{NotificationsManagementTitleTxt}    EN=Manage my notifications    FR=Gérer mes notifications
&{SimulateMyLoansTitleTxt}    EN=Simulate my loans    FR=Simuler mes crédits
&{ManageMyBiometricsTitleTxt}    EN=Manage my biometric accesses    FR=Gérer mes accès biométriques
&{FindUsTitleTxt}    EN=Find us    FR=Trouvez-nous
&{ContactUsTitleTxt}    EN=Contact us    FR=Contactez-nous
&{LogoutTitleTxt}    EN=Logout    FR=Me déconnecter
&{LogoutPopUpTitle}    EN=Logout    FR=Déconnexion
&{LogoutPopUpMessage}    EN=Are you sure you want to logout?    FR=Êtes-vous sûr de vouloir vous déconnecter de MyBIAT ?
#${MyPaymentsSubmenu}    xpath=//android.view.ViewGroup[@content-desc="Mes services en ligne, Mes paiements" or @content-desc="My online services, My payments"]
#${SimulateMyLoansSubmenu}    xpath=//android.view.ViewGroup[@content-desc="My online services, Simulate my loans" or @content-desc="Mes services en ligne, Simuler mes crédits"]
${ManageMyBiometricsSubmenu}    xpath=//android.view.ViewGroup[@content-desc="Settings, Manage my biometric accesses" or @content-desc="Paramètres, Gérer mes accès biométriques"]
${ManageMyNotificationsSubmenu}    xpath=//android.view.ViewGroup[@content-desc="Settings, Manage my notifications" or @content-desc="Paramètres, Gérer mes notifications"]
${FindUsSubmenu}    xpath=//android.view.ViewGroup[@content-desc="Contact us, Find us" or @content-desc="Contactez-nous, Trouvez-nous"]
${ContactUsSubmenu}    xpath=//android.view.ViewGroup[@content-desc="Contact us, Contact us" or @content-desc="Contactez-nous, Contactez-nous"]
${LogoutSubmenu}    xpath=//android.view.ViewGroup[@content-desc=", Me déconnecter" or @content-desc=", Logout"]
${BackFromNotificationsListBtn}    xpath=//android.widget.FrameLayout[@content-desc="Notifications"]/android.view.ViewGroup/android.widget.ImageButton



### Notifications Variables ###
${BackFromNotificationView}    xpath=//android.widget.FrameLayout[@content-desc="Notifications"]/android.view.ViewGroup/android.widget.ImageButton
${NotificationIcon}    id=tn.com.biat.mybiat.qa:id/notification_icon
${NotificationBadge}    id=tn.com.biat.mybiat.qa:id/notification_badge
${NotificationsAccountSelection}    id=tn.com.biat.mybiat.qa:id/notificationsAccountRv
&{CurrentAccountsTxt}    EN=Current Accounts    FR=Comptes à vue
&{NotificationManagementTxt}    EN=Notification Management    FR=Gestion des notifications
${MarkNotificationsReadBtn}    id=tn.com.biat.mybiat.qa:id/menu_notifications_mark_all_read
${NotificationsSettingsBtn}    id=tn.com.biat.mybiat.qa:id/menu_notifications_settings
${NotificationsManagementAccountInformations}    id=tn.com.biat.mybiat.qa:id/clAccount
${AllowNotificationsLabel}    id=tn.com.biat.mybiat.qa:id/allowdNotif
${AllowNotificationsSwitcher}    id=tn.com.biat.mybiat.qa:id/allownotifswitch
${AllowDebitNotificationsLabel}    id=tn.com.biat.mybiat.qa:id/allowdNotifdebit
${AllowDebitNotificationsSwitcher}    id=tn.com.biat.mybiat.qa:id/switchdebit        #Checked=True/False
${AllowCreditNotificationsLabel}    id=tn.com.biat.mybiat.qa:id/allowdNotifcredit        #Checked=True/False
${AllowCreditNotificationsSwitcher}    id=tn.com.biat.mybiat.qa:id/switchcredit        #Checked=True/False
${SetNotificationsAmountLabel}    id=tn.com.biat.mybiat.qa:id/set_amountCl
&{NotificationsManagementTxt}    AuthorizeDebitEN=Authorize debit notifications    AuthorizeDebitFR=Autoriser les notifications de débit
...    AuthorizeCreditEN=Authorize credit notifications    AuthorizeCreditFR=Autoriser les notifications de crédit
...    AmountNotifEN=Amount to be notified greater than or equal to    AmountNotifFR=Montant à notifier supérieur ou égal à
&{DisableAllNotifPopUpTitle}    EN=Notifications disabled    FR=Désactivation des notifications
&{DisableAllNotifPopUpMessage}    EN=Do you really want to disable all notifications for this account?
...    FR=Voulez-vous vraiment désactiver toutes les notifications relatives à ce compte ?
${1stNotificationMarkedAsRead}    xpath=//android.view.ViewGroup[@content-desc="Notification marked as read"][1]
${1stNotificationMarkedAsUnread}    xpath=//android.view.ViewGroup[@content-desc="Notification marked as unread"][1]
${NotificationDetailsIcon}    id=tn.com.biat.mybiat.qa:id/notificationIconView
${NotificationDetailsDate}    id=tn.com.biat.mybiat.qa:id/dateText
${NotificationDetailsTitle}    id=tn.com.biat.mybiat.qa:id/titleText
${NotificationDetailsDescription}    id=tn.com.biat.mybiat.qa:id/previewText
${NotificationsCenterTitleTxt}    Notifications
${NotificationsFirstAccount}    xpath=/hierarchy/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.view.ViewGroup/android.widget.FrameLayout/android.widget.FrameLayout/android.view.ViewGroup/android.widget.ScrollView/android.widget.LinearLayout/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[2]
&{NoNotificationsViewTitle}    EN=No notification to display    FR=Aucune notification à afficher
&{NoNotificationsViewMessage}    EN=You currently have no notifications to display.    FR=Vous n’avez actuellement pas de notifications à afficher.


### Loan Simulator Variables ###
#${LoanSimulatorID}    id=tn.com.biat.mybiat.qa:id/simulateur_label
#${CreditAmountID}    id=tn.com.biat.mybiat.qa:id/amountTV
#${InterestRateID}    id=tn.com.biat.mybiat.qa:id/InterestTV
#${RepaymentDurationID}    id=tn.com.biat.mybiat.qa:id/repaymentDurationTV
#${SimulatorType}    id=tn.com.biat.mybiat.qa:id/loanSimulatorCl
#${CreditAmountFieldID}    id=tn.com.biat.mybiat.qa:id/editTextAmount
#${InterestRateFieldID}    id=tn.com.biat.mybiat.qa:id/interestET
#${RepaymentDurationLayoutID}    id=tn.com.biat.mybiat.qa:id/repaymentDurationCl
#${LoanSimulatorSeekBar}    id=tn.com.biat.mybiat.qa:id/seekbar
#&{LoanSimulatorTxt}    EN=Loan simulator    FR=Simulateur crédit
#&{CreditAmountTxt}    EN=Credit amount    FR=Montant du crédit
#&{InterestRateTxt}    EN=Interest rate    FR=Taux d’intérêt
#&{RepaymentDurationTxt}    EN=Repayment duration    FR=Durée de remboursement
#&{SimulatorTypeTitleTxt}    EN=Free Simulator    FR=Simulateur Libre
#&{SimulatorTypeDescriptionTxt}    EN=Simulate your credit in complete freedom    FR=Simulez votre crédit en toute liberté
#${SimulationResultTitleID}    id=tn.com.biat.mybiat.qa:id/simulation_title
#${SimulationResultDescriptionID}    id=tn.com.biat.mybiat.qa:id/simulation_description
#${SimulationResultDetailsLayout}    id=tn.com.biat.mybiat.qa:id/resultCl
#${RecalculateBtn}    id=tn.com.biat.mybiat.qa:id/recalculate_btn
#${DoneBtn}    id=tn.com.biat.mybiat.qa:id/doneLabel
#&{SimulationResultTxt}    EN=Simulation result    FR=Résultat de la simulation
#&{RepaymentPerMonthTxt}    EN=Monthly repayment    FR=Remboursement mensuel
#&{SimulationIndicationTxt}    EN=The simulation is given as an indication    FR=La simulation est donnée à titre indicatif

### Find Us Variables ###
&{LocationPermissionPopUpTitle}    EN=Allow mybiat.qa to access this device’s location?
...    FR=Autoriser l'appli mybiat.qa à accéder à la position de cet appareil ?
&{AfterDenyPermissionPopUpTitle}    EN=Turn on location services to allow « MyBIAT » to determine your location.    FR=
&{NoBranchesFoundErrorTitle}    EN=No branches or ATMs found    FR=
&{NoBranchesFoundErrorMessage}    EN=Would you please click on the icons displayed on the map to find a BIAT branch or ATM.    FR=
${LATITUDE}    36.83364
${LONGITUDE}    10.23756
${ALTITUDE}    0
${BackToMoreMenu}    id=tn.com.biat.mybiat.qa:id/placesBackBtn

#Deny location permission
${AgenceHafsia}    xpath=//android.view.View[@content-desc="AG 18 EL HAFSIA ATM"]
${AgenceMedina}    xpath=//android.view.View[@content-desc="AGENCE TUNIS MEDINA (79) Branch"]
${SiegeTunisATM}    xpath=//android.view.View[@content-desc="AG 59 RUE DE HOLLANDE SIEGE TUNIS ATM"]
${AgenceAvenueDeCarthageTM}    xpath=//android.view.View[@content-desc="AGENCE AVENUE DE CARTHAGE Branch"]
&{ConfirmDenyPermissionPopUpTitleTxt}    EN=Turn on location services to allow « MyBIAT » to determine your location.
...    FR=Activez le service de localisation pour permettre à « MyBIAT » de vous localiser.
${AutorisationFromMyBIATSettings}    xpath=/hierarchy/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/androidx.recyclerview.widget.RecyclerView/android.widget.LinearLayout[3]/android.widget.RelativeLayout
${LocationFromMyBIATSettings}    xpath=/hierarchy/android.widget.FrameLayout/android.view.ViewGroup/android.widget.FrameLayout[2]/android.view.ViewGroup/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout[2]/android.widget.LinearLayout/android.widget.LinearLayout/android.widget.FrameLayout/androidx.recyclerview.widget.RecyclerView/android.widget.LinearLayout[6]/android.widget.RelativeLayout
${AllowForGroundOnlyRadioBtn}    id=com.android.permissioncontroller:id/allow_foreground_only_radio_button
${AskEveryTimeRadioBtn}    id=com.android.permissioncontroller:id/ask_radio_button
${DenyRadioBtn}    id=com.android.permissioncontroller:id/deny_radio_button
${ExternBackBtn}    xpath=//android.widget.ImageButton[@content-desc="Retour" or @content-desc="Back"]

#Accept permission
${AgenceLAC1}    xpath=//android.view.View[@content-desc="AG 15 LAC TUNIS ATM"]
${AgenceBOUHAIRA}    xpath=//android.view.View[@content-desc="AGENCE EL BOUHAIRA (C4) Branch"]
&{SettingsBtnTxt}    EN=SETTINGS    FR=PARAMETRES

#Branch details
${CloseBranchView}    id=tn.com.biat.mybiat.qa:id/CloseIcon
${BranchNameID}    id=tn.com.biat.mybiat.qa:id/placeTilteTv
${BranchAddressID}    id=tn.com.biat.mybiat.qa:id/placeAddressTv
${DirectionBtnID}    id=tn.com.biat.mybiat.qa:id/directionBtn
${WinterHoursTitleID}    id=tn.com.biat.mybiat.qa:id/winterHoursTilte
${RamadanHoursTitleID}    id=tn.com.biat.mybiat.qa:id/ramdanHoursTilte
${SummerHoursTitleID}    id=tn.com.biat.mybiat.qa:id/summerHoursTilte
${DayID}    id=tn.com.biat.mybiat.qa:id/dayTextView
${HoursID}    id=tn.com.biat.mybiat.qa:id/hoursTextView
${MapsNavigationWelcomeScreenTitleID}    id=com.google.android.apps.maps:id/navigation_welcome_title_text

### Ask for permission Native Variables ###
${WhileUsingAppPermission}    id=com.android.permissioncontroller:id/permission_allow_foreground_only_button
${OneTimePermission}    id=com.android.permissioncontroller:id/permission_allow_one_time_button
${DenyPermission}    id=com.android.permissioncontroller:id/permission_deny_button
&{LocationDisabledTitleTxt}    EN=Location Services Disabled    FR=
&{LocationDisabledDescriptionTxt}    EN=Please enable location services from settings.    FR=
${LocationSwitcherBtn}    id=com.android.settings:id/switch_widget

### Contact US ###
&{SubjectTitleTxt}    EN=Subject    FR=Objet
${MessageTitleTxt}    Message
&{SubjectSelectorTxt}    ENClaim=Complaint    FRClaim=Réclamation    Info=Information
${SubjectTitleID}    id=tn.com.biat.mybiat.qa:id/topicTv
${MessageTitleID}    id=tn.com.biat.mybiat.qa:id/messageTv
${SubjectFieldID}    id=tn.com.biat.mybiat.qa:id/topicDropDown
${MessageFieldID}    id=tn.com.biat.mybiat.qa:id/messageEt
${SubjectSelectorID}    id=tn.com.biat.mybiat.qa:id/messageSpinnerId
${InformationID}    xpath=//android.widget.FrameLayout/android.widget.ListView/android.widget.CheckedTextView[1]
${ComplaintID}    xpath=//android.widget.FrameLayout/android.widget.ListView/android.widget.CheckedTextView[2]
${ConfirmClaim}    id=tn.com.biat.mybiat.qa:id/confirm_btn
${ClaimConfirmedIcon}    id=tn.com.biat.mybiat.qa:id/action_status_icon
&{ConfirmedClaimTitle}    EN=Request successfully processed    FR=Demande prise en charge avec succès
&{ConfirmedClaimDescription}    EN=The request you have just submitted is successfully processed
...    FR=La demande que vous venez d’émettre a été prise en charge avec succès
${ConfirmedClaimOKBtn}    id=tn.com.biat.mybiat.qa:id/confirm_button
