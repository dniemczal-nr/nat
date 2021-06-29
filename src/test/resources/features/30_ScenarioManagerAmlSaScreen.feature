#mvn clean verify -Dtags="@30" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@30
@NetReveal
@DUX
@AML
@Screens

Feature: 30 Scenario Manager AML SA Screen

  Background:
    Given I open NetReveal Environment

  @30-1
  @ignore
  @ForTheDataLabels
  @Positive
  @SMAMLProfilingScreen
  @GUI
  @Functional
  @ViewMode
  @NetReveal
  @P2
  @EBE000320-1236
  Scenario Outline: Verify that in the <Profile Field> profile, data label condition value field is not truncated.
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I open production configuration on AML Scenario Manager screen
    Then I assert that "In Production" status message is present on AML Scenario Manager screen
    When I go to "Profiling" tab on AML Scenario Manager screen
    And I open "For each Transaction record" panel on "Profiling" tab on AML Scenario Manager screen
    And I select "<Profile Field>" from "For each Transaction record" panel on "Profiling" tab on AML Scenario Manager screen
    And I hover over For the data labels on AML Scenario Manager screen
    Then I assert that I can see "<Data Label Condition>" in hovered for the data labels or full text in for the data label on Aml Sa Scenario Manager screen
    And I am on Main Menu
    And I log out

    Examples:
      | Profile Field                                          | Data Label Condition                                                                                                                                                                                              |
      | TellerCreditAmount                                     | TellerCredit AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                      |
      | TellerCreditMaximum                                    | TellerCredit AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                      |
      | AllCount                                               | NOT(TemporarySavingsAccount OR Loan OR CreditCard OR Internal OR Loro OR Nostro)                                                                                                                                  |
      | AllCountDisplay                                        | NOT(OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR CreditCard OR Internal OR Loro OR Nostro)                                                                                                           |
      | AllAmount                                              | NOT(OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR CreditCard OR Internal OR Loro OR Nostro)                                                                                                           |
      | ThirdCountryAmount                                     | NOT(Domicile OR CounterPartySweden OR CounterPartyDenmark OR CounterPartyNorway OR CounterPartyFinland)                                                                                                           |
      | ThirdCountryCount                                      | NOT(Domicile OR CounterPartySweden OR CounterPartyDenmark OR CounterPartyNorway OR CounterPartyFinland)                                                                                                           |
      | PepStructuredDomesticCreditAmount                      | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND NOT(CrossBorder) AND Credit AND PepStructuredAmount AND NOT (Loan) AND NOT(OwnAccountsTransfer)                                                             |
      | PepStructuredDomesticCreditCount                       | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND NOT(CrossBorder) AND Credit AND PepStructuredAmount AND NOT (Loan) AND NOT(OwnAccountsTransfer)                                                             |
      | PepDomesticCreditAmount                                | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND NOT(CrossBorder) AND Credit AND NOT(PepSmallAmount) AND NOT (Loan) AND NOT(OwnAccountsTransfer)                                                             |
      | PepDomesticCreditMaximum                               | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND NOT(CrossBorder) AND Credit AND NOT(PepSmallAmount) AND NOT (Loan) AND NOT(OwnAccountsTransfer)                                                             |
      | PepDomesticCreditCount                                 | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND NOT(CrossBorder) AND Credit AND NOT(PepSmallAmount) AND NOT (Loan) AND NOT(OwnAccountsTransfer)                                                             |
      | PepStructuredCrossBorderCreditAmount                   | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND CrossBorder AND Credit AND PepStructuredAmount AND NOT (Loan)                                                                                               |
      | PepCrossBorderCreditAmount                             | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND CrossBorder AND Credit AND NOT(PepSmallAmount) AND NOT (Loan)                                                                                               |
      | PepCrossBorderCreditCount                              | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND CrossBorder AND Credit AND NOT(PepSmallAmount) AND NOT (Loan)                                                                                               |
      | PepCrossBorderCreditMaximum                            | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND CrossBorder AND Credit AND NOT(PepSmallAmount) AND NOT (Loan)                                                                                               |
      | ADMCreditAmountBase                                    | NOT(CreditCard OR Loro OR Nostro) AND ADM AND ( CurrencyDKK OR CurrencyEUR OR CurrencyGBP OR CurrencyNOK OR CurrencySEK OR CurrencyUSD )                                                                          |
      | StructuredWithdrawalAmount                             | NOT(CreditCard OR Loro OR Nostro) AND (AtmDebit OR TellerDebit) AND Debit AND StructuredLimit                                                                                                                     |
      | StructuredWithdrawalCount                              | NOT(CreditCard OR Loro OR Nostro) AND (AtmDebit OR TellerDebit) AND Debit AND StructuredLimit                                                                                                                     |
      | MobilePaymentCreditMonthlyAmount                       | MobilePayment AND Credit AND NOT (Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool)                                                                                                                   |
      | MobilePaymentCreditMonthlyCount                        | MobilePayment AND Credit AND NOT (Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool)                                                                                                                   |
      | DirectlySanctionedLoroSanctionedProximityCountryCount  | Loro AND SanctionedProximityCountry AND NOT(Domicile) AND CustomerLinkedToSanctionedCountry                                                                                                                       |
      | DirectlySanctionedLoroSanctionedProximityCountryAmount | Loro AND SanctionedProximityCountry AND NOT(Domicile) AND CustomerLinkedToSanctionedCountry                                                                                                                       |
      | DirectlySanctionedLoroSanctionedCountryCount           | Loro AND SanctionedCountry AND NOT(Domicile) AND CustomerLinkedToSanctionedCountry                                                                                                                                |
      | LoroDebitMaximum                                       | Loro AND Debit AND NOT(CustomerLinkedToSanctionedCountry OR GlobalCashPool)                                                                                                                                       |
      | LoroDebitAmount                                        | Loro AND Debit AND NOT(CustomerLinkedToSanctionedCountry OR GlobalCashPool)                                                                                                                                       |
      | DirectlySanctionedLoroDebitAmount                      | Loro AND Debit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                      |
      | DirectlySanctionedLoroDebitMaximum                     | Loro AND Debit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                      |
      | DirectlySanctionedLoroDebitCount                       | Loro AND Debit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                      |
      | LoroCreditAmount                                       | Loro AND Credit AND NOT(CustomerLinkedToSanctionedCountry OR GlobalCashPool)                                                                                                                                      |
      | LoroCreditMaximum                                      | Loro AND Credit AND NOT(CustomerLinkedToSanctionedCountry OR GlobalCashPool)                                                                                                                                      |
      | DirectlySanctionedLoroCreditAmount                     | Loro AND Credit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                     |
      | DirectlySanctionedLoroCreditMaximum                    | Loro AND Credit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                     |
      | DirectlySanctionedLoroCreditCount                      | Loro AND Credit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                     |
      | HighRiskMerchantAndHighRiskCountryDebitAmount          | HighRiskCountry AND CreditCard AND Debit AND HighRiskMerchant AND NOT(Loro OR Nostro)                                                                                                                             |
      | HighRiskMerchantAndHighRiskCountryDebitCount           | HighRiskCountry AND CreditCard AND Debit AND HighRiskMerchant AND NOT(Loro OR Nostro)                                                                                                                             |
      | ExternalDebitAmount                                    | External AND Debit AND NOT(CreditCard OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR Loro OR Nostro)                                                                                                |
      | ExternalDebitCount                                     | External AND Debit AND NOT(CreditCard OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR Loro OR Nostro)                                                                                                |
      | ExternalCreditAmount                                   | External AND Credit AND NOT(CreditCard OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR Loro OR Nostro)                                                                                               |
      | ExternalCreditCount                                    | External AND Credit AND NOT(CreditCard OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR Loro OR Nostro)                                                                                               |
      | DomesticExternalWireDebitCount                         | Debit AND Wire AND External AND NOT(CreditCard OR CrossBorder OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                        |
      | TellerDebitAmount                                      | Debit AND TellerDebit AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                             |
      | TellerDebitCount                                       | Debit AND TellerDebit AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                             |
      | ExternalWireDebitAmount                                | Debit AND External AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                     |
      | ExternalWireDebitCount                                 | Debit AND External AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                     |
      | HighRiskCountryWithThirdCountryDebitAmount             | Debit AND CustomerPrimaryCountryOfResidenceIsHighRiskCountry AND CrossBorder AND NOT(CreditCard OR Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool OR Domicile OR TransactionWithExpectedCountries)  |
      | HighRiskCountryWithThridCountryDebitCount              | Debit AND CustomerPrimaryCountryOfResidenceIsHighRiskCountry AND CrossBorder AND NOT(CreditCard OR Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool OR Domicile OR TransactionWithExpectedCountries)  |
      | CrossBorderWireDebitCount                              | Debit AND CrossBorder AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                  |
      | CrossBorderWireDebitAmount                             | Debit AND CrossBorder AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                  |
      | AtmDebitAmount                                         | Debit AND AtmDebit AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                |
      | AtmDebitCount                                          | Debit AND AtmDebit AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                |
      | LoroCrossBorderCountryISOCodeMemory                    | CrossBorder AND NOT(Domicile) AND Loro AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)               |
      | NostroDebitCrossBorderCountryISOCodeMemory             | CrossBorder AND Debit AND NOT(Domicile) AND Nostro AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)   |
      | LoroDebitCrossBorderCountryISOCodeMemory               | CrossBorder AND Debit AND NOT(Domicile) AND Loro AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)     |
      | NostroCreditCrossBorderCountryISOCodeMemory            | CrossBorder AND Credit AND NOT(Domicile) AND Nostro AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)  |
      | LoroCreditCrossBorderCountryISOCodeMemory              | CrossBorder AND Credit AND NOT(Domicile) AND Loro AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)    |
      | CreditCardMoneyTransfer                                | CreditCard AND Debit AND NOT(CrossBorder) AND MoneyTransfer AND NOT(Loro OR Nostro)                                                                                                                               |
      | CreditCardRefundsAmount                                | CreditCard AND CreditCardRefund AND RefundLowerLimit AND NOT(Loro OR Nostro)                                                                                                                                      |
      | CreditCardRefundsCount                                 | CreditCard AND CreditCardRefund AND RefundLowerLimit AND NOT(Loro OR Nostro)                                                                                                                                      |
      | CreditCardCashAdvance                                  | CreditCard AND Cash AND Debit AND NOT(CrossBorder) AND CashAdvance AND NOT(Loro OR Nostro)                                                                                                                        |
      | CreditCardAtmDebit                                     | CreditCard AND Cash AND Debit AND NOT(CrossBorder) AND AtmDebit AND NOT(Loro OR Nostro)                                                                                                                           |
      | CreditCardManualPayout                                 | CreditCard AND Debit AND NOT(CrossBorder) AND ManualPayout AND NOT(Loro OR Nostro)                                                                                                                                |
      | ExternalWireCreditAmount                               | Credit AND External AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                    |
      | ExternalWireCreditCount                                | Credit AND External AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                    |
      | HighRiskCountryWithThirdCountryCreditAmount            | Credit AND CustomerPrimaryCountryOfResidenceIsHighRiskCountry AND CrossBorder AND NOT(CreditCard OR Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool OR Domicile OR TransactionWithExpectedCountries) |
      | HighRiskCountryWithThridCountryCreditCount             | Credit AND CustomerPrimaryCountryOfResidenceIsHighRiskCountry AND CrossBorder AND NOT(CreditCard OR Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool OR Domicile OR TransactionWithExpectedCountries) |
      | CrossBorderWireCreditAmount                            | Credit AND CrossBorder AND Wire AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                   |
      | CrossBorderWireCreditCount                             | Credit AND CrossBorder AND Wire AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                   |
      | AdmCreditCount                                         | Credit AND ADM AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                    |
      | AdmCreditMaximum                                       | Credit AND ADM AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                    |
      | AdmCreditAmount                                        | Credit AND ADM AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                    |
      | CashDebitMaximum                                       | Cash AND Debit AND NOT(CreditCard OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR Loro OR Nostro)                                                                                                    |
      | DomesticCashLocalCurrencyCreditAmount                  | (ADM OR TellerCredit) AND LocalCurrency AND NOT(CreditCard OR CrossBorder OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                            |
      | TellerCreditCount                                      | TellerCredit AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                      |
      | DomesticExternalWireDebitAmount                        | Debit AND Wire AND External AND NOT(CreditCard OR CrossBorder OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                        |
      | DirectlySanctionedLoroSanctionedCountryAmount          | Loro AND SanctionedCountry AND NOT(Domicile) AND CustomerLinkedToSanctionedCountry                                                                                                                                |


  @30-2
  @ignore
  @ForTheDataLabels
  @Positive
  @SMAMLDetectionScreen
  @GUI
  @Functional
  @NetReveal
  @P2
  @EBE000320-1236
  @Sanity
  @Sanity30-2
  Scenario Outline: Verify that in the <Scenario Field> scenario, data label condition value field is not truncated.
    When I log into NetReveal as "admin"
    And I am on Main Menu 
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I open production configuration on AML Scenario Manager screen
    Then I assert that "In Production" status message is present on AML Scenario Manager screen
    When I go to "Detection" tab on AML Scenario Manager screen
    And I open "For each Transaction record" panel on "Detection" tab on AML Scenario Manager screen
    And I select "<Scenario Field>" from "For each Transaction record" panel on "Detection" tab on AML Scenario Manager screen
    Then I assert that I can see "<Data Label Condition>" in scenario applies to data labels on AML Sa Scenario Manager screen
    And I am on Main Menu
    And I log out

    Examples:
      | Scenario Field                                                                                       | Data Label Condition                                                                                                                                                                                             |
      | NS21c Dormant account becomes active with a large withdrawal                                         | DormantAccount AND CreditCard AND Debit AND (AtmDebit OR MoneyTransfer OR CashAdvance OR ManualPayout)                                                                                                           |
      | CB04 Large cross border transaction to or from a new country compared to history                     | Loro AND CrossBorder AND NOT(Domicile) AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)              |
      | CB07a Bank Located in a High Risk Country with Third Country Transactions outside the Nordics        | Loro AND CustomerDomiciledInHighRiskCountry AND NOT(Domicile OR CounterPartySweden OR CounterPartyDenmark OR CounterPartyNorway OR CounterPartyFinland OR CounterPartyGreenLand OR CounterPartyFaroeIslands )    |
      | CB07b Bank Located in a High Risk Country with Third Country Transactions in the Nordics             | Loro AND CustomerDomiciledInHighRiskCountry AND CBNordicCountryMisalignedCurrency AND NOT(Domicile) AND CrossBorder                                                                                              |
      | CB13a Large outgoing cross border Loro transaction with a new country compared to outgoing history   | Loro AND CrossBorder AND NOT(Domicile) AND Debit AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)    |
      | CB13b Large incoming cross border Loro transaction with a new country compared to incoming history   | Loro AND CrossBorder AND NOT(Domicile) AND Credit AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)   |
      | CB14a Large outgoing cross border Nostro transaction with a new country compared to outgoing history | Nostro AND CrossBorder AND NOT(Domicile) AND Credit AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry) |
      | DA02 Large cash deposit or withdrawal from a dormant wholesale banking customer                      | Cash AND Corporate AND  NOT(TemporarySavingsAccount OR Loan OR CreditCard OR Loro OR Nostro OR GlobalCashPool OR LoroGlobalCashPool OR NostroGlobalCashPool)                                                     |
      | DA03 Large cross-border wire transfer on account dormant within previous month                       | Corporate AND Wire AND CrossBorder AND  NOT(TemporarySavingsAccount OR Loan OR CreditCard OR Loro OR Nostro OR  LoroGlobalCashPool OR NostroGlobalCashPool OR AccountInternal)                                   |


  @30-3
  @ignore
  @ForTheDataLabels
  @Positive
  @SMAMLProfilingScreen
  @GUI
  @Functional
  @EditMode
  @NetReveal
  @P2
  @EBE000320-1236
  Scenario Outline: Verify that in the <Profile Field> profile, data label condition value field is not truncated in edit mode.
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I go to "Development" tab on AML Scenario Manager screen
    And I open latest configuration on AML Scenario Manager screen
    And I start editing configuration on AML Scenario Manager screen
    And I go to "Profiling" tab on AML Scenario Manager screen
    And I open "For each Transaction record" panel on "Profiling" tab on AML Scenario Manager screen
    And I select "<Profile Field>" from "For each Transaction record" panel on "Profiling" tab on AML Scenario Manager screen
    Then I assert that I can see "<Data Label Condition>" in for the data labels on Aml Sa Scenario Manager screen
    And I am on Main Menu
    And I log out

    Examples:
      | Profile Field                                          | Data Label Condition                                                                                                                                                                                              |
      | TellerCreditAmount                                     | TellerCredit AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                      |
      | TellerCreditMaximum                                    | TellerCredit AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                      |
      | AllCount                                               | NOT(TemporarySavingsAccount OR Loan OR CreditCard OR Internal OR Loro OR Nostro)                                                                                                                                  |
      | AllCountDisplay                                        | NOT(OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR CreditCard OR Internal OR Loro OR Nostro)                                                                                                           |
      | AllAmount                                              | NOT(OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR CreditCard OR Internal OR Loro OR Nostro)                                                                                                           |
      | ThirdCountryAmount                                     | NOT(Domicile OR CounterPartySweden OR CounterPartyDenmark OR CounterPartyNorway OR CounterPartyFinland)                                                                                                           |
      | ThirdCountryCount                                      | NOT(Domicile OR CounterPartySweden OR CounterPartyDenmark OR CounterPartyNorway OR CounterPartyFinland)                                                                                                           |
      | PepStructuredDomesticCreditAmount                      | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND NOT(CrossBorder) AND Credit AND PepStructuredAmount AND NOT (Loan) AND NOT(OwnAccountsTransfer)                                                             |
      | PepStructuredDomesticCreditCount                       | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND NOT(CrossBorder) AND Credit AND PepStructuredAmount AND NOT (Loan) AND NOT(OwnAccountsTransfer)                                                             |
      | PepDomesticCreditAmount                                | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND NOT(CrossBorder) AND Credit AND NOT(PepSmallAmount) AND NOT (Loan) AND NOT(OwnAccountsTransfer)                                                             |
      | PepDomesticCreditMaximum                               | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND NOT(CrossBorder) AND Credit AND NOT(PepSmallAmount) AND NOT (Loan) AND NOT(OwnAccountsTransfer)                                                             |
      | PepDomesticCreditCount                                 | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND NOT(CrossBorder) AND Credit AND NOT(PepSmallAmount) AND NOT (Loan) AND NOT(OwnAccountsTransfer)                                                             |
      | PepStructuredCrossBorderCreditAmount                   | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND CrossBorder AND Credit AND PepStructuredAmount AND NOT (Loan)                                                                                               |
      | PepCrossBorderCreditAmount                             | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND CrossBorder AND Credit AND NOT(PepSmallAmount) AND NOT (Loan)                                                                                               |
      | PepCrossBorderCreditCount                              | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND CrossBorder AND Credit AND NOT(PepSmallAmount) AND NOT (Loan)                                                                                               |
      | PepCrossBorderCreditMaximum                            | NOT(CreditCard OR Loro OR Nostro) AND PepCustomer AND CrossBorder AND Credit AND NOT(PepSmallAmount) AND NOT (Loan)                                                                                               |
      | ADMCreditAmountBase                                    | NOT(CreditCard OR Loro OR Nostro) AND ADM    AND  (  CurrencyDKK OR  CurrencyEUR OR  CurrencyGBP OR  CurrencyNOK OR  CurrencySEK OR  CurrencyUSD )                                                                |
      | StructuredWithdrawalAmount                             | NOT(CreditCard OR Loro OR Nostro) AND (AtmDebit OR TellerDebit) AND Debit AND StructuredLimit                                                                                                                     |
      | StructuredWithdrawalCount                              | NOT(CreditCard OR Loro OR Nostro) AND (AtmDebit OR TellerDebit) AND Debit AND StructuredLimit                                                                                                                     |
      | MobilePaymentCreditMonthlyAmount                       | MobilePayment AND Credit AND NOT (Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool)                                                                                                                   |
      | MobilePaymentCreditMonthlyCount                        | MobilePayment AND Credit AND NOT (Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool)                                                                                                                   |
      | DirectlySanctionedLoroSanctionedProximityCountryCount  | Loro AND SanctionedProximityCountry AND NOT(Domicile) AND CustomerLinkedToSanctionedCountry                                                                                                                       |
      | DirectlySanctionedLoroSanctionedProximityCountryAmount | Loro AND SanctionedProximityCountry AND NOT(Domicile) AND CustomerLinkedToSanctionedCountry                                                                                                                       |
      | DirectlySanctionedLoroSanctionedCountryCount           | Loro AND SanctionedCountry AND NOT(Domicile) AND CustomerLinkedToSanctionedCountry                                                                                                                                |
      | LoroDebitMaximum                                       | Loro AND Debit AND NOT(CustomerLinkedToSanctionedCountry OR GlobalCashPool)                                                                                                                                       |
      | LoroDebitAmount                                        | Loro AND Debit AND NOT(CustomerLinkedToSanctionedCountry OR GlobalCashPool)                                                                                                                                       |
      | DirectlySanctionedLoroDebitAmount                      | Loro AND Debit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                      |
      | DirectlySanctionedLoroDebitMaximum                     | Loro AND Debit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                      |
      | DirectlySanctionedLoroDebitCount                       | Loro AND Debit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                      |
      | LoroCreditAmount                                       | Loro AND Credit AND NOT(CustomerLinkedToSanctionedCountry OR GlobalCashPool)                                                                                                                                      |
      | LoroCreditMaximum                                      | Loro AND Credit AND NOT(CustomerLinkedToSanctionedCountry OR GlobalCashPool)                                                                                                                                      |
      | DirectlySanctionedLoroCreditAmount                     | Loro AND Credit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                     |
      | DirectlySanctionedLoroCreditMaximum                    | Loro AND Credit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                     |
      | DirectlySanctionedLoroCreditCount                      | Loro AND Credit AND CustomerLinkedToSanctionedCountry AND NOT(GlobalCashPool)                                                                                                                                     |
      | HighRiskMerchantAndHighRiskCountryDebitAmount          | HighRiskCountry AND CreditCard AND Debit AND HighRiskMerchant AND NOT(Loro OR Nostro)                                                                                                                             |
      | HighRiskMerchantAndHighRiskCountryDebitCount           | HighRiskCountry AND CreditCard AND Debit AND HighRiskMerchant AND NOT(Loro OR Nostro)                                                                                                                             |
      | ExternalDebitAmount                                    | External AND Debit AND NOT(CreditCard OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR Loro OR Nostro)                                                                                                |
      | ExternalDebitCount                                     | External AND Debit AND NOT(CreditCard OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR Loro OR Nostro)                                                                                                |
      | ExternalCreditAmount                                   | External AND Credit AND NOT(CreditCard OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR Loro OR Nostro)                                                                                               |
      | ExternalCreditCount                                    | External AND Credit AND NOT(CreditCard OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR Loro OR Nostro)                                                                                               |
      | DomesticExternalWireDebitCount                         | Debit AND Wire AND External AND NOT(CreditCard OR CrossBorder OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                        |
      | TellerDebitAmount                                      | Debit AND TellerDebit AND  NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                            |
      | TellerDebitCount                                       | Debit AND TellerDebit AND  NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                            |
      | ExternalWireDebitAmount                                | Debit AND External AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                     |
      | ExternalWireDebitCount                                 | Debit AND External AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                     |
      | HighRiskCountryWithThirdCountryDebitAmount             | Debit AND CustomerPrimaryCountryOfResidenceIsHighRiskCountry AND CrossBorder AND NOT(CreditCard OR Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool OR Domicile OR TransactionWithExpectedCountries)  |
      | HighRiskCountryWithThridCountryDebitCount              | Debit AND CustomerPrimaryCountryOfResidenceIsHighRiskCountry AND CrossBorder AND NOT(CreditCard OR Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool OR Domicile OR TransactionWithExpectedCountries)  |
      | CrossBorderWireDebitCount                              | Debit AND CrossBorder AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                  |
      | CrossBorderWireDebitAmount                             | Debit AND CrossBorder AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                  |
      | AtmDebitAmount                                         | Debit AND AtmDebit AND  NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                               |
      | AtmDebitCount                                          | Debit AND AtmDebit AND  NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                               |
      | LoroCrossBorderCountryISOCodeMemory                    | CrossBorder AND NOT(Domicile) AND Loro AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)               |
      | NostroDebitCrossBorderCountryISOCodeMemory             | CrossBorder AND Debit AND NOT(Domicile) AND Nostro AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)   |
      | LoroDebitCrossBorderCountryISOCodeMemory               | CrossBorder AND Debit AND NOT(Domicile) AND Loro AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)     |
      | NostroCreditCrossBorderCountryISOCodeMemory            | CrossBorder AND Credit AND NOT(Domicile) AND Nostro AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)  |
      | LoroCreditCrossBorderCountryISOCodeMemory              | CrossBorder AND Credit AND NOT(Domicile) AND Loro AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)    |
      | CreditCardMoneyTransfer                                | CreditCard AND Debit AND NOT(CrossBorder) AND MoneyTransfer AND NOT(Loro OR Nostro)                                                                                                                               |
      | CreditCardRefundsAmount                                | CreditCard AND CreditCardRefund AND RefundLowerLimit AND NOT(Loro OR Nostro)                                                                                                                                      |
      | CreditCardRefundsCount                                 | CreditCard AND CreditCardRefund AND RefundLowerLimit AND NOT(Loro OR Nostro)                                                                                                                                      |
      | CreditCardCashAdvance                                  | CreditCard AND Cash AND Debit AND NOT(CrossBorder) AND CashAdvance AND NOT(Loro OR Nostro)                                                                                                                        |
      | CreditCardAtmDebit                                     | CreditCard AND Cash AND Debit AND NOT(CrossBorder) AND AtmDebit AND NOT(Loro OR Nostro)                                                                                                                           |
      | CreditCardManualPayout                                 | CreditCard AND  Debit AND NOT(CrossBorder) AND ManualPayout AND NOT(Loro OR Nostro)                                                                                                                               |
      | ExternalWireCreditAmount                               | Credit AND External AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                    |
      | ExternalWireCreditCount                                | Credit AND External AND Wire AND NOT(Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR CreditCard OR GlobalCashPool OR Loro OR Nostro)                                                                    |
      | HighRiskCountryWithThirdCountryCreditAmount            | Credit AND CustomerPrimaryCountryOfResidenceIsHighRiskCountry AND CrossBorder AND NOT(CreditCard OR Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool OR Domicile OR TransactionWithExpectedCountries) |
      | HighRiskCountryWithThridCountryCreditCount             | Credit AND CustomerPrimaryCountryOfResidenceIsHighRiskCountry AND CrossBorder AND NOT(CreditCard OR Loro OR Nostro OR LoroGlobalCashPool OR NostroGlobalCashPool OR Domicile OR TransactionWithExpectedCountries) |
      | CrossBorderWireCreditAmount                            | Credit AND CrossBorder AND Wire AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                   |
      | CrossBorderWireCreditCount                             | Credit AND CrossBorder AND Wire AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                   |
      | AdmCreditCount                                         | Credit AND ADM AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                    |
      | AdmCreditMaximum                                       | Credit AND ADM AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                    |
      | AdmCreditAmount                                        | Credit AND ADM AND  NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                    |
      | CashDebitMaximum                                       | Cash AND Debit AND NOT(CreditCard OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loan OR Loro OR Nostro)                                                                                                    |
      | DomesticCashLocalCurrencyCreditAmount                  | (ADM OR TellerCredit) AND LocalCurrency AND NOT(CreditCard OR CrossBorder OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                            |
      | TellerCreditCount                                      | TellerCredit AND NOT(CreditCard OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                                                      |
      | DomesticExternalWireDebitAmount                        | Debit AND Wire AND External AND NOT(CreditCard OR CrossBorder OR Loan OR OwnAccountsTransfer OR TemporarySavingsAccount OR Loro OR Nostro)                                                                        |
      | DirectlySanctionedLoroSanctionedCountryAmount          | Loro AND SanctionedCountry AND NOT(Domicile) AND CustomerLinkedToSanctionedCountry                                                                                                                                |

  @30-4
  @ignore
  @ForTheDataLabels
  @Positive
  @SMAMLDetectionScreen
  @GUI
  @EditMode
  @Functional
  @NetReveal
  @P2
  @EBE000320-1236
  Scenario Outline: Verify that in the <Profile Field> profile, data label condition value field is not truncated in edit mode.
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I go to "Development" tab on AML Scenario Manager screen
    And I open latest configuration on AML Scenario Manager screen
    And I start editing configuration on AML Scenario Manager screen
    When I go to "Detection" tab on AML Scenario Manager screen
    And I open "For each Transaction record" panel on "Detection" tab on AML Scenario Manager screen
    And I select "<Scenario Field>" from "For each Transaction record" panel on "Detection" tab on AML Scenario Manager screen
    Then I assert that I can see "<Data Label Condition>" in scenario applies to data labels on AML Sa Scenario Manager screen
    And I am on Main Menu
    And I log out

    Examples:

      | Scenario Field                                                                                       | Data Label Condition                                                                                                                                                                                             |
      | NS21c Dormant account becomes active with a large withdrawal                                         | DormantAccount AND CreditCard AND Debit AND (AtmDebit OR MoneyTransfer OR CashAdvance OR ManualPayout)                                                                                                           |
      | CB04 Large cross border transaction to or from a new country compared to history                     | Loro AND CrossBorder AND NOT(Domicile) AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)              |
      | CB07a Bank Located in a High Risk Country with Third Country Transactions outside the Nordics        | Loro AND CustomerDomiciledInHighRiskCountry AND NOT(Domicile OR CounterPartySweden OR CounterPartyDenmark OR CounterPartyNorway OR CounterPartyFinland OR CounterPartyGreenLand OR CounterPartyFaroeIslands )    |
      | CB07b Bank Located in a High Risk Country with Third Country Transactions in the Nordics             | Loro AND CustomerDomiciledInHighRiskCountry AND CBNordicCountryMisalignedCurrency AND NOT(Domicile) AND CrossBorder                                                                                              |
      | CB13a Large outgoing cross border Loro transaction with a new country compared to outgoing history   | Loro AND CrossBorder AND NOT(Domicile) AND Debit AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)    |
      | CB13b Large incoming cross border Loro transaction with a new country compared to incoming history   | Loro AND CrossBorder AND NOT(Domicile) AND Credit AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry)   |
      | CB14a Large outgoing cross border Nostro transaction with a new country compared to outgoing history | Nostro AND CrossBorder AND NOT(Domicile) AND Credit AND NOT(TaxHaven OR TerroristHaven OR TerroristHavenProximity OR SanctionedCountry OR SanctionedProximityCountry OR CorruptedCountry OR DictatorshipCountry) |
      | DA02 Large cash deposit or withdrawal from a dormant wholesale banking customer                      | Cash AND Corporate AND  NOT(TemporarySavingsAccount OR Loan OR CreditCard OR Loro OR Nostro OR GlobalCashPool OR LoroGlobalCashPool OR NostroGlobalCashPool)                                                     |
      | DA03 Large cross-border wire transfer on account dormant within previous month                       | Corporate AND Wire AND CrossBorder AND  NOT(TemporarySavingsAccount OR Loan OR CreditCard OR Loro OR Nostro OR  LoroGlobalCashPool OR NostroGlobalCashPool OR AccountInternal)                                   |

  @ignore
  @30-5
  @P2
  @AML
  @EditMode
  @CopyConfiguration
  @PromoteToProduction
  @Permissions
  @Functional
  @Positive
  @EBE000320-1036
  @EBE000320-1931
  @EBE000320-1905
  @Sanity
  @Sanity30-5
  Scenario: 30-5 Verify that logged user with AML Scenario Manager role can copy scenario, edit and promote it to production
    When I log into NetReveal as "AML Scenario Manager"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I go to "Production" tab on AML Scenario Manager screen
    And I select configuration in production on AML Scenario Manager screen
    Then I assert that "Copy configuration" button is enabled on AML Scenario Manager screen
    When I copy selected configuration on AML Scenario Manager screen
    Then I assert that the configuration was copied successfully on AML Scenario Manager screen
    When I go to "Development" tab on AML Scenario Manager screen
    And I select latest configuration on AML Scenario Manager screen
    Then I assert that "Copy configuration" button is enabled on AML Scenario Manager screen
    When I open latest configuration on AML Scenario Manager screen
    And I start editing configuration on AML Scenario Manager screen
    And I finish editing configuration on AML Scenario Manager screen
    And I go back from editing to configurations screen on AML Scenario Manager screen
    Then I assert that I successfully promoted the latest configuration to production on AML Scenario Manager screen
    And I am on Main Menu
    And I log out

  @ignore
  @30-6
  @P2
  @AML
  @DownloadConfiguration
  @UploadConfiguration
  @Permissions
  @Functional
  @Positive
  @EBE000320-1931
  @Sanity
  @Sanity30-6
  Scenario: 30-6 Verify that logged user with AML Scenario Manager role can download and upload configuration
    When I log into NetReveal as "AML Scenario Manager"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I go to "Production" tab on AML Scenario Manager screen
    Then I assert that I can select configuration that is currently in production and I save its name on AML Scenario Manager screen
    When I download selected configuration on AML Scenario Manager screen
    Then I assert that the configuration was downloaded successfully on AML Scenario Manager screen
    When I go to "Development" tab on AML Scenario Manager screen
    And I upload previously downloaded configuration on AML Scenario Manager screen
    Then I assert that the configuration was uploaded successfully and I save its new name on AML Scenario Manager screen
    And I assert that uploaded configuration's status does not contain "Validation error"
    And I am on Main Menu
    And I log out

  @ignore
  @30-7
  @P2
  @AML
  @CreateConfiguration
  @Permissions
  @Functional
  @Positive
  @EBE000320-1931
  @Sanity
  @Sanity30-7
  Scenario: 30-7 Verify that logged user with AML Scenario Manager role can create a new configuration
    When I log into NetReveal as "AML Scenario Manager"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I go to "Development" tab on AML Scenario Manager screen
    And I create a new configuration on AML Scenario Manager screen
    Then I assert that new configuration was created successfully and it is in edit mode on AML Scenario Manager screen
    When I note down opened configuration name on AML Scenario Manager screen
    And I finish editing configuration on AML Scenario Manager screen
    And I go back from editing to configurations screen on AML Scenario Manager screen
    And I go to "Development" tab on AML Scenario Manager screen
    Then I assert that created configuration is visible in configurations table on AML Scenario Manager screen
    And I am on Main Menu
    And I log out