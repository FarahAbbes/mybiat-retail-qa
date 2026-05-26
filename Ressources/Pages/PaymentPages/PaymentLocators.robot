*** Settings ***
Library     AppiumLibrary

*** Variables ***

${Transfers}    id=tn.com.biat.mybiat.qa:id/transfer
# ─── Transfers Submenu ───────────────────────────────────────────────────────

${PrepaidCarsLoadFundsSubmenu}                 accessibility_id=, Load funds on my prepaid cards, Load funds on my prepaid cards
${TransferToMyAccountSubmenu}                  accessibility_id=, Transfer to my accounts, Transfer between my accounts
${TransferToAnOtherAccountSubmenu}             accessibility_id=, Transfer to another account, Transfer to your beneficiary
${TransferToProjectAvenirSubmenu}              accessibility_id=, Transfer to Projet Avenir, Transfer to Projet Avenir
${BeneficiariesSubmenu}                        accessibility_id=, Beneficiaries list, Display the list of my beneficiaries

# ─── Transfer Form - Labels/Titles ───────────────────────────────────────────

${SenderTitleID}                               id=tn.com.biat.mybiat.qa:id/choose_account_sender
${ReceiverTitleID}                             id=tn.com.biat.mybiat.qa:id/choose_account_receiver
${ReceiverRIBTitleID}                          id=tn.com.biat.mybiat.qa:id/rib_label
${AmountToSendTitleID}                         id=tn.com.biat.mybiat.qa:id/choose_amount
${TransferDescriptionTitleID}                  id=tn.com.biat.mybiat.qa:id/descriptionTV

${SelectedCardID}       android=new UiSelector().resourceId("tn.com.biat.mybiat.qa:id/accountSelectCl").instance(0)
${SelectedAccountID}    android=new UiSelector().resourceId("tn.com.biat.mybiat.qa:id/accountSelectCl").instance(0)

# ─── Transfer Form - Selectors/Inputs ────────────────────────────────────────

${SenderAccountSelector}                       id=tn.com.biat.mybiat.qa:id/accountSelectSender
${ReceiverAccountSelector}                     id=tn.com.biat.mybiat.qa:id/accountSelectReceiver
${BenefAccountSelector}                        id=tn.com.biat.mybiat.qa:id/accountSelectBenef
${BenefRibField}                               id=tn.com.biat.mybiat.qa:id/benefRibTv
${SelectBenefBtnForTransfers}                  id=tn.com.biat.mybiat.qa:id/contactIv
${ReceiverBenefFieldID}                        id=tn.com.biat.mybiat.qa:id/editTextName
${ReceiverRIBField}                            id=tn.com.biat.mybiat.qa:id/editTextRibNumber
${AmountToSendFieldID}                         id=tn.com.biat.mybiat.qa:id/editTextAmount
${CurrencySelectorID}                          id=tn.com.biat.mybiat.qa:id/currencySpinner
${TransferDescriptionFieldID}                  id=tn.com.biat.mybiat.qa:id/description

# ─── Transfer Form - Buttons ─────────────────────────────────────────────────

${ConfirmTransferBtn}                          id=tn.com.biat.mybiat.qa:id/verifyButton
#${CloseBtn}                                    id=tn.com.biat.mybiat.qa:id/closeIcone

${BillBenefIcon}        id=tn.com.biat.mybiat.qa:id/error_image

&{NoEligiblePayments}  username=ezzedine.gargouri@gmail.com.fake            password=ValueBIAT.8080
&{SmsOTPTitleTxt}    EN=Phone number authentication    FR=Authentification par numéro de téléphone    #FR=Authentification de votre numéro de téléphone (
&{SmsOTPTxt}    EN=Please enter the code received on your phone    FR=Veuillez saisir le code que vous avez reçu sur votre téléphone
${HardcodedOTP}    123456
&{PrepaidCarsLoadFundsSubmenuTitleTxt}    EN=Load funds on my prepaid cards    FR=Chargement de mes cartes
&{TransferToMyAccountSubmenuTitleTxt}    EN=Transfer to my accounts    FR=Virement vers mes comptes
&{TransferToAnOtherAccountSubmenuTitleTxt}    EN=Transfer to another account    FR=Virement vers un autre bénéficiaire
&{TransferToProjectAvenirSubmenuTitleTxt}    EN=Transfer to Projet Avenir    FR=Virement vers Projet Avenir
&{BeneficiariesSubmenuTitleTxt}    EN=Beneficiaries list    FR=Liste des bénéficiaires

&{SenderAccountTxt}    EN=From account    FR=Compte émetteur
&{CardReceiverTxt}    EN=To card    FR=Carte prépayée
${PAReceiverTxt}    Projet Avenir
&{MyAccountReceiverTxt}    EN=To account    FR=Compte bénéficiaire
${TransferDescriptionTxt}    Description
&{AccountRIBTxt}    EN=Account number/RIB    FR=Numéro de compte/RIB
${InvestmentDateTxt}    Date
&{InvestmentAmountTxt}    EN=Amount    FR=Montant
&{InvestmentInterestTxt}    EN=Interest    FR=Intérêt
&{InvestmentPrincipalAmountTxt}    EN=Principal amount    FR=Montant principal
&{InvestmentRSAmountTxt}    EN=RS amount    FR=Montant RS

&{NoEligibleCardsTitle}    EN=No eligible cards to load funds    FR=Pas de cartes prépayées éligibles
&{NoEligibleCardsMessage}    EN=You do not have an eligible prepaid card    FR=Vous n’avez pas de carte prépayée éligible pour chargement
&{NoEligibleToAccounts}    EN=No eligible to accounts    FR=Pas de comptes bénéficiaires éligibles
&{NoEligibleToAccountsMessage}    EN=You do not have an account eligible for a transfer    FR=Vous n’avez pas de compte éligible pour bénéficier d’un virement
&{NoSavedBenefMessage}    EN=You have no stored beneficiary    FR=Vous n’avez pas de bénéficiaire enregistré
&{NoPAMessage}    EN=No eligible Projet Avenir contract for transfer    FR=Vous n’avez pas de contrat Projet Avenir éligible pour émettre un virement
&{PeriodicityTxt}    EN=Periodicity    FR=Périodicité
&{NowTxt}    EN=Now    FR=Maintenant
&{ScheduledTxt}    EN=Scheduled    FR=Programmé
&{RecurringTxt}    EN=Recurring    FR=Permanent

&{BenefNameTitle}    EN=Beneficiary’s name    FR=Nom du bénéficiaire

&{AccountSelectionTitleTxt}    EN=Account selection    FR=Sélection de comptes
&{CardSelectionTitleTxt}    EN=Card selection    FR=Sélection de cartes
&{AmountErrorMessage}    EN=Amount cannot be lower than 1 TND    FR=Le montant ne peut pas être inférieur au montant minimum 1 TND
&{TransferPaymentReviewScreenTitle}    EN=Review funds loading    FR=Confirmation du chargement    TransferEN=Review transfer    TransferFR=
&{RejectScreenErrorTitle}    EN=Funds loading rejected    FR=Chargement rejeté
&{RejectScreenErrorMessage}    EN=The funds loading that you have just submitted was rejected.    FR=Le chargement que vous venez d’émettre a été rejeté.

### Limited Access ###
&{LimitedAccessTitleTxt}    EN=Limited access    FR=Accès limité
&{LimitedAccessMessageTxt}    EN=Your current offer does not allow you to access to this feature. Please contact your branch to upgrade your offer.    FR=Votre offre actuelle ne vous donne pas accès à cette fonctionnalité. Veuillez vous adresser à votre agence pour mettre à jour votre offre.


&{NoEligiblePayments}     username=abdellatifmohamed617@gmail.com.fake    password=ValueBIAT.2020