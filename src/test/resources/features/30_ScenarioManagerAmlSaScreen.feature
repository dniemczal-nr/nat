#mvn clean verify -Dtags="@30" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@30

Feature: 30 Scenario Manager AML SA Screen

  Background:
    Given I open NetReveal Environment

  @30-5
  @Sanity30-5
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
  Scenario: 30-5 Verify that logged user with AML Scenario Manager role can copy scenario, edit and promote it to production
    When I log into NetReveal as "AML Scenario Manager Role"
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

  @30-6
  @Sanity30-6
  @AML
  @DownloadConfiguration
  @UploadConfiguration
  @Permissions
  @Functional
  @Positive
  @EBE000320-1931
  Scenario: 30-6 Verify that logged user with AML Scenario Manager role can download and upload configuration
    When I log into NetReveal as "AML Scenario Manager Role"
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

  @30-7
  @Sanity
  @Sanity30-7
  @AML
  @CreateConfiguration
  @Permissions
  @Functional
  @Positive
  @EBE000320-1931
  @Sanity94
  @Sanity95
  Scenario: 30-7 Verify that logged user with AML Scenario Manager role can create a new configuration
    When I log into NetReveal as "AML Scenario Manager Role"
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

  @30-2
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
    @Sanity94
    @Sanity95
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
