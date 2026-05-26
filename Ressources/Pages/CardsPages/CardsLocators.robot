*** Variables ***

&{Cards}       EN=accessibility_id=Cards             FR=accessibility_id=Cartes
# === CARD CAROUSEL ===
${CardLayout}                   id=tn.com.biat.mybiat.qa:id/card_details
${CardViewPager}               id=tn.com.biat.mybiat.qa:id/viewPager
${CardView}                    id=tn.com.biat.mybiat.qa:id/payment_card_view
${CardRoot}                    id=tn.com.biat.mybiat.qa:id/payment_card_root
${CardFrontView}                id=tn.com.biat.mybiat.qa:id/payment_card_front_view
${CardBackgroundImageID}         id=tn.com.biat.mybiat.qa:id/background_image_view

# === CARD FACE FIELDS ===
${CardPanID}                   id=tn.com.biat.mybiat.qa:id/card_pan_text_view
${CardHolderNameID}            id=tn.com.biat.mybiat.qa:id/card_holder_text_view
${CardExpiryTitleID}          id=tn.com.biat.mybiat.qa:id/card_expiry_label_text_view
${CardExpiryTextID}           id=tn.com.biat.mybiat.qa:id/card_expiry_text_view

# === QUICK ACTIONS ===
${QuickActionsLayout}           id=tn.com.biat.mybiat.qa:id/quick_actions
${CardTransactionsBtnID}       id=tn.com.biat.mybiat.qa:id/cltransactions
${CardDetailsBtnID}            id=tn.com.biat.mybiat.qa:id/cldetails

# === SECTION DETAILS (bas de page) ===
${CardDetailsLayout}               id=tn.com.biat.mybiat.qa:id/sectionDetails
${GeneralCardDetailsLayout}       id=tn.com.biat.mybiat.qa:id/generalCardDetailsLayout
${CardTypeID}                    id=tn.com.biat.mybiat.qa:id/tvCardType
${CardBalanceTitleID}            id=tn.com.biat.mybiat.qa:id/tvCardTitle
${CardAccNumberMaskedID}        id=tn.com.biat.mybiat.qa:id/tvAccNumber
${CardBalanceID}                 id=tn.com.biat.mybiat.qa:id/tvAmount
${RelatedAccountLabelID}         id=tn.com.biat.mybiat.qa:id/relatedAccountTv
${RelatedAccountNumberID}        id=tn.com.biat.mybiat.qa:id/accNumber

# === LOCK / UNLOCK ===
${LockCardLayout}                 id=tn.com.biat.mybiat.qa:id/lockCardLayout
${CardStatusTextID}              id=tn.com.biat.mybiat.qa:id/lockedTitle
${CardStatusDescID}               id=tn.com.biat.mybiat.qa:id/lockedDesc
${cardLockerSwitch}              id=tn.com.biat.mybiat.qa:id/switch_locker

# === CARDS LIMITS MANAGEMENT ===
${SpendingLimitsLayout}         id=tn.com.biat.mybiat.qa:id/spendingLimitsLayout

# === TRAVEL CERTIFICATE ===
${TravelCertificateLayout}      id=tn.com.biat.mybiat.qa:id/travelCertificateLayout
${TravelCertificateImg}        id=tn.com.biat.mybiat.qa:id/travelCertificateImg

# === CARD BENEFITS ===
${CardBenefitsLayout}           id=tn.com.biat.mybiat.qa:id/cardBenefitsLayout
${CardBenefitsImg}              id=tn.com.biat.mybiat.qa:id/cardBenefitsImg

# === EXPIRED CARD (XML1 only) ===
${CardStatusOverlayID}           id=tn.com.biat.mybiat.qa:id/cardStatusTV
${CardExpiredMsgLayout}          id=tn.com.biat.mybiat.qa:id/cardMessage
${CardExpiredMsgTitleID}       id=tn.com.biat.mybiat.qa:id/title
${CardExpiredMsgDescID}        id=tn.com.biat.mybiat.qa:id/description
#${Cards}          accessibility_id=Cards
&{BlockedByUserTxt}      EN=Blocked by the user    FR=Bloquée par l’utilisateur
&{DeactivatedTxt}       EN=Deactivated    FR=Désactivée par la banque
&{ExpiredTxt}       EN=Expired    FR=Expirée
&{ExpiredErrorTitle}       EN=Your card has expired    FR=Votre carte est expirée
&{ExpiredErrorTxt}       EN=Please contact the CUSTOMER RELATIONSHIP CENTER on 31 31 18 18, or your branch to get your new card
...    FR=Veuillez contacter le CENTRE DE RELATION CLIENT au 31 31 18 18, ou votre agence pour obtenir une nouvelle carte
&{LockUnlockCardTitle}       ENLocked=Card is blocked by the user    FRLocked=La carte est bloquée par l’utilisateur    ENUnlocked=Card is unlocked    FRUnlocked=La carte est active
&{TapToLockUnlockCardTitle}       ENToUnlock=Tap to unlock it    FRToUnlock=Glisser pour la débloquer    ENToLock=Tap to lock it    FRToLock=Glisser pour la bloquer
&{NoCardsErrorTitle}       EN=No cards to display    FR=Aucune cartes à afficher
&{NoCardsErrorMessage}      EN=You have no cards to display    FR=Vous n’avez pas de cartes à afficher
${CardAccountNumber}    id=tn.com.biat.mybiat.qa:id/tvAccNumber
#${CardBenefitsLayout}    id=tn.com.biat.mybiat.qa:id/cardBenefitsLayout
&{CardBenefitsLayoutTitleTxt}        EN=Card benefits    FR=Avantages de la carte
&{CardBenefitsLayoutDescriptionTxt}       EN=Consult the benefits of your card    FR=Consultez les avantages de votre carte

# === CARD BENEFITS PAGE ===
${ArrowBack}                    id=tn.com.biat.mybiat.qa:id/arrow_back
${BenefitsPageTitle}            id=tn.com.biat.mybiat.qa:id/titleTxt
${BenefitsToolbar}              id=tn.com.biat.mybiat.qa:id/toolbarBenefits
${BenefitsRecyclerView}         id=tn.com.biat.mybiat.qa:id/rvBenefits
${BenefitTitleID}               id=tn.com.biat.mybiat.qa:id/tvTitle
${BenefitIconID}                id=tn.com.biat.mybiat.qa:id/iconView
${BenefitDescriptionID}         id=tn.com.biat.mybiat.qa:id/tvContent


### Transaction Variables ###
${TransactionsLogo}    id=tn.com.biat.mybiat.qa:id/accountIv
${TransactionsAccountName}    id=tn.com.biat.mybiat.qa:id/accountNameTv
${TransactionsAccountNumber}    id=tn.com.biat.mybiat.qa:id/accountNumberTv
${TransactionsAccountSold}    id=tn.com.biat.mybiat.qa:id/soldTv

${AccountDetailsBtn}    id=tn.com.biat.mybiat.qa:id/detailsIv