*** Variables ***
${BillsSubmenuBtn}      id=tn.com.biat.mybiat.qa:id/billPaymentCl

${PhoneRechargeSubmenuBtn}    id=tn.com.biat.mybiat.qa:id/phonePaymentCl
&{MyBillsTitle}    EN=Payments    FR=Paiements
&{BillsSubmenuTitleTxt}    EN=Bills payment    FR=Paiement factures
&{BillPaymentSubmenuDescriptionTxt}    EN=Manage my payments securely    FR=Gérer mes paiements en toute sécurité
&{PhoneRechargeSubmenuDescriptionTxt}    EN=Recharge my phone line securely    FR=Recharger ma ligne téléphonique en toute sécurité
${PhoneNumberField}    id=tn.com.biat.mybiat.qa:id/linearLayoutPn
${PhoneNumberEditText}
...    android=new UiSelector().resourceId("tn.com.biat.mybiat.qa:id/linearLayoutPn").childSelector(new UiSelector().className("android.widget.EditText"))
&{PhoneRechargeSubmenuTitleTxt}    EN=Mobile Recharge    FR=Recharge téléphonique
&{OrangeRechargeTitleTxt}    EN=Enter recharge data    FR=Saisir les données de la recharge
&{OrangeRechargeDescriptionTxt}    EN=Would you please enter the phone number and the recharge amount.    FR=Veuillez introduire le numéro de téléphone ainsi que le montant de la recharge.
&{OrangeRechargePhoneNumberTxt}    EN=Phone number    FR=Numéro de téléphone
&{OrangeRechargeAmountTxt}    EN=Recharge amount    FR=Montant de la recharge
${5TNDRadioBtn}     id=tn.com.biat.mybiat.qa:id/btn5
${10TNDRadioBtn}    id=tn.com.biat.mybiat.qa:id/btn10
${20TNDRadioBtn}    id=tn.com.biat.mybiat.qa:id/btn20
${50TNDRadioBtn}    id=tn.com.biat.mybiat.qa:id/btn50
&{AmountValueTxt}    5=5    10=10    20=20    50=50


${RechargeDetailsLabel}    id=tn.com.biat.mybiat.qa:id/modal

&{FinalScreenStatusTitle}    RejectEN=Recharge rejected    SuccessEN=Recharge submitted successfully
...    RejectFR=Recharge rejetée    SuccessFR=Recharge effectuée avec succès
&{DownloadPhoneRechargeReceiptTitle}    EN=Download phone recharge receipt    FR=Téléchargement du reçu de la recharge téléphonique
&{DownloadPhoneRechargeReceiptMessage}    EN=Download your recharge receipt now to keep a copy. Please note that this receipt will no longer be available.
...    FR=Téléchargez le justificatif de votre recharge dès maintenant pour conserver une copie. Notez que ce reçu ne sera plus disponible ultérieurement.


&{Operator}    1=Orange
&{SuccessDescription}    EN=The Recharge of your operator line that you have just submitted was processed successfully.
...    FR=La recharge de votre ligne operator que vous venez d’émettre a été prise en charge avec succès
&{RejectDescription}    EN=The Recharge of your operator line that you have just submitted was rejected
...    FR=La recharge de votre ligne operator que vous venez d’émettre a été rejetée
&{TechnicalRejectDescription}    EN=The Recharge of your operator line failed due to a technical problem. As a result, your account has been settled.
...    FR=La recharge de votre ligne operator a échoué suite à un problème technique. Par conséquent, votre compte a été régularisé.
&{RejectReasonTitle}    EN=Rejection reason    FR=Motif du rejet
# Et les labels min/max si tu veux les vérifier séparément
&{AmountRangeTxt}    min=5 TND    max=200 TND
${IncorrectOrangePhoneNumber}    12345678
${OrangePhoneNumber}    50290498
${TransferDescriptionFieldID}    id=tn.com.biat.mybiat.qa:id/description
${TransferDescriptionTxt}    Description
&{ChooseAccountForPhoneRechargeTitle}    EN=Select a recharge account    FR=Choisir un compte de recharge
&{ChooseAccountForPhoneRechargeDescription}    EN=Please select an issuer account    FR=Veuillez sélectionner un compte émetteur


${UserProductsCreditAccount}    android=new UiSelector().resourceId("tn.com.biat.mybiat.qa:id/accountSelectCl").instance(0)
&{RechargeDetailsTitle}    EN=Recharge details    FR=Détails de la recharge

&{ChoosenAccountTxt}      EN=From account    FR=Compte émetteur
${ChoosenAccountLabel}     id=tn.com.biat.mybiat.qa:id/accountSelectSender


# --- Amount validation error messages ---
${AmountInputField}    id=tn.com.biat.mybiat.qa:id/amountEditText
&{ErrorMinAmountTxt}
...    EN=The minimum allowed amount is 5 TND.
...    FR=Le montant minimum autorisé est de 5 TND.

&{ErrorMaxAmountTxt}
...    EN=The maximum allowed amount is 200 TND.
...    FR=Le montant maximum autorisé est de 200 TND.

&{ErrorDecimalAmountTxt}
...    EN=Decimals are not permitted.
...    FR=Les décimales ne sont pas autorisées.