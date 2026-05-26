*** Settings ***
Library  AppiumLibrary
Library  String
Library  Collections
Library    OperatingSystem

*** Variables ***
#######################################################Dependencies#####################################################
#*** Device Info***
${REMOTE_URL}           http://localhost:4723
${AUTOMATION_NAME}      UiAutomator2
${PLATFORM_NAME}        Android
${DEVICE_NAME}          emulator-5554
${PLATFORM_VERSION}     14
${APP_PACKAGE}                 tn.com.biat.mybiat.qa
${APP_ACTIVITY}                tn.com.biat.mybiat.ui.activity.main.MainActivity

#${NO_RESET}                    ${True}

#*** Application Variables ***
#${App_Package}     tn.com.biat.mybiat.qauat
#${App_Activity}    tn.com.biat.mybiat.ui.activity.main.MainActivity

########################################################################################################################
#&{User1}    username=wiem@value.com.tn    password=ValueBIAT.2020
#1 current account (debited) / 3 Debit Cards / 2 Prepaid cards
&{user_cards3}  username=value02562@value.com.tn        password=ValueBIAT.2020
#1 Current account USD / 1 Prepaid Card USD / Travel assistance
&{NoEligible}    username=value.biat.001669@value.com.tn    password=ValueBIAT.2024
#2 Saving accounts / 1 Credit divers / 1 Projet Avenir
&{NoContextUser}    username=test2@value.test.tn    password=ValueBIAT.2020
&{NoEligiblePayments}  username=value02535@value.com.tn         password=ValueBIAT.2020        UI=iu1502641284
#We can test unhappy flow for Load funds prepaid cards (No eligible cards) / We can test unhappy flow for Transfer to my account (No eligible account)
#We can test you have no stored benef / We can test you have no eligible projet avenir
#User have minimalist access
&{user_minimalist}  username=wassim@value.com.tn       password=ValueBIAT.2020
&{UserMinimalist2}    username=Value01822@value.com.tn      password=ValueBIAT.2024     #UI=iu1308856350

&{UserLoanAVAs}    username=test2@valueios.com     password=ValueBIAT.2026
#4 Current accounts / 2 Saving accounts / 2 Debit Cards / 1 Prepaid Card / 1 Loan product / 4 AVA products
&{UserLoans}    username=value00756@value.com.tn    password=ValueBIAT.2024
#2 Current Accounts / 1 Debit Card / 1 Credit Card / 1 Prepaid Card / Loans products / Travel assistance
&{UserSecuritiesAVAs}    username=noureddine.ghrab@value.com.tn     password=ValueBIAT.2025     #UI=iu1635757301
#2 Saving Accounts / 2 Debit Cards / 1 PA / Securities / AVAs
&{UserAVA}    username=Hamadi.ben.mechria@value.com.tn    password=ValueBIAT.2024     #UI=iu1713607579
#1 Current Account / 1 Saving Account / 1 Debit Card / 1 Prepaid Card / 1 AVA
&{UserProducts1}    username=omar.laamari@value.com.tn      password=ValueBIAT.2020
#4 Current accounts (2TND 1EUR 1USD) / Debit Cards / 1 Credit Card / Prepaid Cards
&{UserProducts2}    username=value00768@value.com.tn      password=ValueBIAT.2020       UI=iu1308852024     #ForgetPassword
#1 Current Account TND / 1 Saving account / 1 Credit Card / Debit Cards
&{UserProducts3}    username=value00497@value.com.tn     password=ValueBIAT.2020
#2 Current accounts / 1 Debit Card / 1Credit Card
&{UserProducts4}    username=value.biat.00875@value.com.tn     password=ValueBIAT.2020
#2 Current Accounts TND / 1 Saving Account / 4 Debit Cards / 3 Prepaid Cards / Travel Assistance
&{UserProducts5}    username=neila@value.com.tn    password=ValueBIAT.2020
#1 Current Account TND / 1 Debit Card / 1 Credit Card / 1 Prepaid Card / Travel Assistance
&{UserProducts6}    username=Value01259@value.com.tn     password=ValueBIAT.2024     UI=iu1407202032
#1 Current Account / 1 Saving Account / Debit Cards / 1 Credit Card
&{UserProducts7}    username=naoufel@value.com.tn    password=ValueBIAT.2024     UI=iu1407202032    #(User without ongoing Checkbook order)
#1 Current Account / 2 Debit Cards / 1 Credit Card
&{UserProducts8}    username=Value@value.com    password=ValueBIAT.2024     UI=iu1308853019    #(User with ongoing Checkbook order state 2 annulé : statut 20)
#2 Current Accounts Debited / 1 Saving account / Debit Cards / 1 Credit Card / 1 Prepaid Card
&{UserProducts9}    username=Value01768@value.com.tn    password=ValueBIAT.2024     UI=iu2002706009    #(User can order checkbook / annulé step 3 : step 75)
#1 Current Account USD / 1 Debit Card / 1 Credit Card / 2 Prepaid Cards
&{UserPA}    username=demotest@value.com     password=ValueBIAT.2024
#1 USD Current Account / 1 Saving Account / 1 Credit Card / debit Cards / Prepaid Cards/ 1 PA
&{UserPA2}    username=value00166@value.com.tn      password=ValueBIAT.2024     UI=iu1806850640
#1 Current account / 1 Debit Card / 1 Credit card / 1 Prepaid Card
&{UserPA3}    username=value.biat.002513@value.com.tn     password=ValueBIAT.2020
#1 Current Account TND / 1 PA
&{PASavingAccountUser}    username=value.biat.001669@value.com.tn     password=ValueBIAT.2024     #UI=iu1635757301
#2 Saving accounts / 1 Loan / 1 PA
&{CreditUser}    username=value01461@value.com.tn     password=ValueBIAT.2024
#2 Current Accounts / Multiple loans / 1 Pa / 4 AVAs
&{NoCardsUser}    username=value00089@value.com.tn    password=ValueBIAT.2020
&{NoProductsUser}    username=Amine@value.com.tn     password=ValueBIAT.2024     UI=iu1609168933
&{NoProductsUser2}    username=imen.boudabous@value.com.tnn    password=ValueBIAT.2024
&{NoProductsUser3}    username=ezzedine.lagha@value.com.tn    password=ValueBIAT.2020
#No Eligible Accounts for checkbooks / No eligible accounts for transfers / No beneficiaries stored
&{NoContext}    username=Habib.kharroubi@value.com.tn    password=ValueBIAT.2023     #UI=iu1308840812
#User without context

#User to unlock after testing
&{UserToUnlock1}    username=khaled.louza@value.com.tn    password=ValueBIAT.2024    UI=IU1308836731
&{UserToUnlock2}     username=Ammar.hamrouni@value.com.tn    password=ValueBIAT.2024    UI=iu1710183145
&{UserToUnlock3}    username=farhat.nouioui@value.com    password=ValueBIAT.2024    UI=iu1308842738
&{UserToUnlock4}    username=imen.ben.shabou@value.com.tn    password=ValueBIAT.2024    UI=iu1308840740
&{UserToUnlock5}    username=youssef.chaouali@value.fr        password=ValueBIAT.2024    UI=iu1308830645


&{UserOneCurrentAccountEUR}    username=Value01941@value.com.tn      password=ValueBIAT.2024     UI=iu1728284596
#User with only one current account EUR
&{User1Saving1CurrentAccounts}    username=Value.biat.0013@value.com.tn     password=ValueBIAT.2024
#(User without card and without ongoing Checkbook order)
&{UserSavingCurrentAccounts}    username=Value.biat.006@value.com.tn    password=ValueBIAT.2024
&{PrepaidCardUser}    username=demo.solar@value.com.tn    password=ValueBIAT.2024
#Only one Prepaid card No products
&{DebitCreditCardUser}    username=Value00535@value.com.tn      password=ValueBIAT.2024     #UI=iu1308846128
#Users with problems
&{WrongUser}    username=value.biat.001689@value.com.tn     password=ValueBIAT.2024         #corrigerDBS
&{WrongUser2}    username=Value01973@value.com.tn      password=ValueBIAT.2024
&{DebitAccountUser}    username=Ahmed.nezhi1@value.com.tn     password=ValueBIAT.2024     #Loader infini passcode confirmation
##*** REC2 Users ***
&{user_CheckbooksUnhappy}    username=rach@value.rach     password=ValueBIAT.2025     #UI=iu1635757301
#(User with ongoing Checkbook order : compte 1 étape 3/ compte 3 étape 2/ compte 4 étape 1)
&{user_Checkbook1}    username=Value00713@value.com.tn    password=ValueBIAT.2025     UI=iu1308853019
#(User without ongoing Checkbook order)

##*** qa Users ***
##User without saved bills
#&{NoSavedBillsUser}    username=demo.solar@value.com.tn    password=ValueBIAT.2020
##users-bloques
#&{user1_blocked_mail}    username=makram.ounis1234@value.com.tn    UI=iu1308852130
#&{user2_blocked_mail}    username=value00111@value.com.tn    UI=iu1308851981
#&{user3_blocked_mail}    username=value01242@value.com.tn    UI=iu1308851966
#&{user4_blocked_mail}    username=lina.ben.kotti@value.com.tn    UI=iu2004108683
#
#&{User1}    username=wiem@value.com.tn    password=ValueBIAT.2020     UI=iu1308831009
#&{user_cards3}  username=value02562@value.com.tn        password=ValueBIAT.2020         UI=iu1929180970
#&{NoEligible}    username=value.biat.001669@value.com.tn    password=ValueBIAT.2020    #(User with no cards to display)
#&{user_checkbook1}      username=noureddine.ghrab@value.com.tn      password=ValueBIAT.2024
#&{NoContextUser}    username=test2@value.test.tn    password=ValueBIAT.2020
#
##Users enrolled
#&{user15_mail}    username=zina.el.harbi@value.com.tn       password=ValueBIAT.2020     UI=iu1308839605
##*** Cards Users ***
##User have Business Gold (with travel certificate) card Tounessna expired card
#&{user_cards1}  username=value.biat.00965@value.com.tn      password=ValueBIAT.2020     UI=IU1424162001    #We can test unhappy flow for Load funds prepaid cards (No eligible cards)
##NoProductsUser
#&{user_cards3}  username=value02562@value.com.tn        password=ValueBIAT.2020         UI=iu1929180970
##User have debit card with USD
#
##User have platinum expired card with USD
##&{user_cards4}  username=value02535@value.com.tn         password=ValueBIAT.2020        UI=iu1502641284
#&{NoEligiblePayments}  username=value02535@value.com.tn         password=ValueBIAT.2020        UI=iu1502641284    #We can test unhappy flow for Load funds prepaid cards (No eligible cards)
#                                                                                                                  #We can test unhappy flow for Transfer to my account (No eligible account)
#                                                                                                                  #We cand test you have no stored benef
#                                                                                                                  #We can test you have no eligible projet avenir
##*** User have minimalist access ***
#&{user_minimalist}  username=wassim@value.com.tn       password=ValueBIAT.2020
##*** Checkbook users ***
##User eligible for order checkbooks  test2@valueios.com
#
##User have an ordered checkbook with status 30/20
#&{user_checkbook_31}    username=value00756@value.com.tn    password=ValueBIAT.2022
#&{user_checkbook_30}    username=omar.laamari@value.com.tn      password=ValueBIAT.2024
#
#
##User have an ordered checkbook with status 75
#&{user_checkbook_75}    username=value01222@value.com.tn    password=ValueBIAT.2020
#
##User have an ordered checkbook with status 70
#&{user_checkbook_70}    username=value02272@value.com.tn        password=ValueBIAT.2020
#
##User have an ordered checkbook with status 40
#&{user_checkbook_40}    username=value00089@value.com.tn    password=ValueBIAT.2020
#
#
#
#
#
#
##iu1308852024
#&{user3_enrolled_mail}    username=value00768@value.com.tn      password=ValueBIAT.2020       UI=iu1308852024     #ForgetPassword
#
##UsersEnrollementVariables
#&{user24__enrollement_mail}    username=value00497@value.com.tn     password=ValueBIAT.2020
##wahida.abelghaffar@value.com.tn
##dbs_username     iu1308831406
##${user25__enrollement_mail}    drslimw@gmail.com
##User for updating password
#&{user4__enrollement_mail}    username=khaled.louza@value.com.tn        UI=IU1308836731
##&{user5__enrollement_mail}    username=habiba.ben.kechrid@value.com.tn      UI=IU1308836607
##&{user6__enrollement_mail}    username=fayez.naouali@value.com.tn       UI=IU1308840424
##&{user7__enrollement_mail}    username=olfa.ben.abderazek@value.com.tn      UI=IU1308835480
##&{user11__enrollement_mail}    username=jamil.ferjani@value.com.tn      UI=IU1308840451
##&{user12__enrollement_mail}    username=selma.yaakoubi@value.com.tn     UI=IU1308847416
##&{user18__enrollement_mail}    username=adam.bourgou@value.com.tn       UI=iu1308843894
#
##UserVariables
#${pwd}            ValueBIAT.2020
#
##Users not enrolled
#&{user3_mail}     username=ali.tamaghzi@value.com.tn    UI=iu1308840265
#&{user4_mail}     username=bouchra.boumaiza@value.com.tn        UI=iu1308839973
#&{user19_mail}    username=jamil.ferjani@value.com.tn       UI=iu1308840451
#${user24_mail}    username=foued.nachi@value.com        UI=iu1308836978
#
##Users enrolled
#&{user7_mail}     username=Ammar.hamrouni@value.com.tn      UI=iu1710183145
#&{user12_mail}    username=farhat.nouioui@value.com     UI=iu1308842738
#&{user16_mail}    username=imen.ben.shabou@value.com.tn     UI=iu1308840740
#&{user18_mail}    username=youssef.chaouali@value.fr        UI=iu1308830645

##checkbooks users
##User no eligible for order checkbooks
#${user_checkbook}    imen.boudabous@value.com.tnn
#
#
#
#
##User don't have ordered checkbooks
#${user_checkbook2}    hassen.demo@value.com.tn
#
##User Having eligible Prepaid card (Fly)
#${user_prepaid_card}    value.biat.00875@value.com.tn
#
##Users Having eligible technology card
#${user_technology_card}    neila@value.com.tn
#&{user_projetAvenir}    username=value.biat.002513@value.com.tn     password=ValueBIAT.2024     #UI=iu1635757301 (NoCards) we can test success(>70)/Reject(<70) PA
#&{NoProductsUser}    username=value.biat.001689@value.com.tn     password=ValueBIAT.2021         #(NoCards)
#&{CreditsUser}    username=value01461@value.com.tn     password=ValueBIAT.2024
#
###*** REC2 Users ***
##&{user_Cards}    username=demotest@value.com     password=ValueBIAT.2020     #UI=iu1635757301
#&{user_Cards2}    username=value.biat.001923@value.com.tn     password=ValueBIAT.2020     #UI=iu1635757301
##&{user_Cards5}    username=Value01941@value.com.tn      password=ValueBIAT.2024     UI=iu1728284596        #(User without ongoing checkbook and with international univers card)
##&{user_Cards6}    username=value00166@value.com.tn      password=ValueBIAT.2024     UI=iu1806850640        #(User carte de paiement carte de crédit carte prépayée)
##&{user_Minimalist}    username=test2@value.com.tn     password=ValueBIAT.2020     #UI=iu1635757301
##&{user_NotEligible}    username=value.biat.001669@value.com.tn     password=ValueBIAT.2020     #UI=iu1635757301
##&{user_NotEligible2}    username=Value01973@value.com.tn      password=ValueBIAT.2024     #UI=iu1833767726
##&{user_NotEligible3}    username=Value01822@value.com.tn      password=ValueBIAT.2024     #UI=iu1308856350
#&{UserProducts}    username=test2@valueios.com     password=ValueBIAT.2024     #UI=iu1635757301
##&{user_CheckbooksUnhappy}    username=rach@value.rach     password=ValueBIAT.2025     #UI=iu1635757301    #(User with ongoing Checkbook order : compte 1 étape 3/ compte 3 étape 2/ compte 4 étape 1)
##&{user_Checkbook1}    username=Value00713@value.com.tn    password=ValueBIAT.2024     UI=iu1308853019    #(User without ongoing Checkbook order)
##
##&{user_Checkbook2}    username=Value01259@value.com.tn     password=ValueBIAT.2024     UI=iu1407202032    #(User with ongoing Checkbook order state 2 processing not crossed 50 checks)
##
##&{user_Cards7}    username=naoufel@value.com.tn    password=ValueBIAT.2024     UI=iu1407202032    #(User without ongoing Checkbook order)
##&{user_DebitAccount}    username=value00756@value.com.tn     password=ValueBIAT.2020     #UI=iu1635757301
##&{user_Securities}    username=noureddine.ghrab@value.com.tn     password=ValueBIAT.2021     #UI=iu1635757301
##${user_update_email}    Fadi@value.com.tn
##&{NoProductsUser3}    username=Value01267@value.com.tn     password=ValueBIAT.2024     UI=iu1502740436
##
###LoginUnhappyUsers
##&{NoProductsUser}    username=Amine@value.com.tn     password=ValueBIAT.2024     UI=iu1609168933
##&{user_Cards3}    username=Value@value.com    password=ValueBIAT.2024     UI=iu1308853019    #(User with ongoing Checkbook order state 2 annulé : statut 20)
##&{user_Cards4}    username=Value01768@value.com.tn    password=ValueBIAT.2024     UI=iu2002706009    #(User can order checkbook / annulé step 3 : step 75)
##&{DebitCreditCardUser}    username=Value00535@value.com.tn      password=ValueBIAT.2024     #UI=iu1308846128
##
###(user to unlock after test)
##&{DebitAccountUser}    username=Ahmed.nezhi1@value.com.tn     password=ValueBIAT.2024     #UI=iu1635757301
##&{NoProductsUser2}    username=Habib.kharroubi@value.com.tn    password=ValueBIAT.2024     #UI=iu1308840812
##&{CreditAccountAVAUser}    username=Hamadi.ben.mechria@value.com.tn    password=ValueBIAT.2024     #UI=iu1713607579
##&{user_NoCards}    username=Value.biat.0013@value.com.tn     password=ValueBIAT.2024     UI=IU1504405714            #(User without card and without ongoing Checkbook order)
#&{CreditAccountUser}    username=Value.biat.006@value.com.tn    password=ValueBIAT.2024     #UI=iu1308847648
