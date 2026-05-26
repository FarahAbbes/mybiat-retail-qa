*** Variables ***
### Loan Simulator Variables ###

${More}     id=tn.com.biat.mybiat.qa:id/moreJourney

&{LOC_CLI_SIMULATORS}       EN=accessibility_id=Simulators              FR=accessibility_id=Simulateurs
&{SimulateMyLoansSubmenu}   EN=accessibility_id=, Simulate my loans     FR=accessibility_id=, Simuler mes crédits

${LoanSimulatorID}    id=tn.com.biat.mybiat.qa:id/simulateur_label
${CreditAmountID}    id=tn.com.biat.mybiat.qa:id/amountTV
${InterestRateID}    id=tn.com.biat.mybiat.qa:id/InterestTV
${RepaymentDurationID}    id=tn.com.biat.mybiat.qa:id/repaymentDurationTV
${SimulatorType}    id=tn.com.biat.mybiat.qa:id/loanSimulatorCl
${CreditAmountFieldID}    id=tn.com.biat.mybiat.qa:id/editTextAmount
${InterestRateFieldID}    id=tn.com.biat.mybiat.qa:id/interestET
${RepaymentDurationLayoutID}    id=tn.com.biat.mybiat.qa:id/repaymentDurationCl
${LoanSimulatorSeekBar}    id=tn.com.biat.mybiat.qa:id/seekbar
${SimulationResultTitleID}    id=tn.com.biat.mybiat.qa:id/simulation_title
${SimulationResultDescriptionID}    id=tn.com.biat.mybiat.qa:id/simulation_description
${SimulationResultDetailsLayout}    id=tn.com.biat.mybiat.qa:id/resultCl
${RecalculateBtn}    id=tn.com.biat.mybiat.qa:id/recalculate_btn
${DoneBtn}    id=tn.com.biat.mybiat.qa:id/doneLabel

&{LoanSimulatorTxt}    EN=Loan simulator    FR=Simulateur crédit
&{CreditAmountTxt}    EN=Credit amount    FR=Montant du crédit
&{InterestRateTxt}    EN=Interest rate    FR=Taux d’intérêt
&{RepaymentDurationTxt}    EN=Repayment duration    FR=Durée de remboursement
&{SimulatorTypeTitleTxt}    EN=Free Simulator    FR=Simulateur Libre
&{SimulatorTypeDescriptionTxt}    EN=Simulate your credit in complete freedom    FR=Simulez votre crédit en toute liberté

&{SimulationResultTxt}    EN=Simulation result    FR=Résultat de la simulation
&{RepaymentPerMonthTxt}    EN=Monthly repayment    FR=Remboursement mensuel
&{SimulationIndicationTxt}    EN=The simulation is given as an indication    FR=La simulation est donnée à titre indicatif

&{PaymentsTitleTxt}    EN=Payments    FR=Paiements




#user
&{User1}    username=ezzedine.gargouri@gmail.com.fake    password=ValueBIAT.8080
