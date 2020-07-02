#mvn clean verify -Dtags="@49" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@49
@BasePlat
@Permissions
@AllCasesScreen

Feature: 49 All Cases Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @49-1
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1520
  Scenario: 49-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the All Cases screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the following values are present in the Organization Unit dropdown on the All Cases screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - CBB          |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank Denmark - PeB          |
      | Nordea Bank Denmark - Wealth       |
      | Nordea Bank Denmark - Wholesale    |
      | Nordea Bank Estonia                |
      | Nordea Bank Estonia - Employee     |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - CBB          |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Finland - PeB          |
      | Nordea Bank Finland - Wealth       |
      | Nordea Bank Finland - Wholesale    |
      | Nordea Bank Frankfurt              |
      | Nordea Bank Frankfurt - Employee   |
      | Nordea Bank Frankfurt - Wholesale  |
      | Nordea Bank London                 |
      | Nordea Bank London - Employee      |
      | Nordea Bank London - Wholesale     |
      | Nordea Bank Luxembourg             |
      | Nordea Bank Luxembourg - Employee  |
      | Nordea Bank Luxembourg - Wholesale |
      | Nordea Bank Norway                 |
      | Nordea Bank Norway - CBB           |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Norway - PeB           |
      | Nordea Bank Norway - Wealth        |
      | Nordea Bank Norway - Wholesale     |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - CBB           |
      | Nordea Bank Sweden - Employee      |
      | Nordea Bank Sweden - PeB           |
      | Nordea Bank Sweden - Wealth        |
      | Nordea Bank Sweden - Wholesale     |
      | Nordea Group                       |
      | Shared                             |
    And I am on Main Menu
    And I log out

  @ignore
  @49-2
  @BasePlat
  @Screens
  @Visibility
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1520
  Scenario: 49-2 Verify that filtering by given Organization Unit works correctly in the Matching Cases section on the All Cases screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
    Then I filter the search results by given Organization Unit and I see corresponding cases on the All Cases screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - CBB          |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank Denmark - PeB          |
      | Nordea Bank Denmark - Wealth       |
      | Nordea Bank Denmark - Wholesale    |
      | Nordea Bank Estonia                |
      | Nordea Bank Estonia - Employee     |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - CBB          |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Finland - PeB          |
      | Nordea Bank Finland - Wealth       |
      | Nordea Bank Finland - Wholesale    |
      | Nordea Bank Frankfurt              |
      | Nordea Bank Frankfurt - Employee   |
      | Nordea Bank Frankfurt - Wholesale  |
      | Nordea Bank London                 |
      | Nordea Bank London - Employee      |
      | Nordea Bank London - Wholesale     |
      | Nordea Bank Luxembourg             |
      | Nordea Bank Luxembourg - Employee  |
      | Nordea Bank Luxembourg - Wholesale |
      | Nordea Bank Norway                 |
      | Nordea Bank Norway - CBB           |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Norway - PeB           |
      | Nordea Bank Norway - Wealth        |
      | Nordea Bank Norway - Wholesale     |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - CBB           |
      | Nordea Bank Sweden - Employee      |
      | Nordea Bank Sweden - PeB           |
      | Nordea Bank Sweden - Wealth        |
      | Nordea Bank Sweden - Wholesale     |
      | Nordea Group                       |
      | Shared                             |
    And I am on Main Menu
    And I log out


  @ignore
  @49-3
  @Positive
  @ignore
  @NetReveal
  @P1
  Scenario Outline: 49-3 Verify that <User> can see only <Options> in Type/Subtype dropdown on All Cases screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that "<Options>" options are available on Type/Sub-Type dropdown on All Cases screen
    And I am on Main Menu
    And I log out

  @EBE000320-1630
  @TSSL1Investigator
  @TSSL1Trainee
  @TSSL2Investigator
  @TSSL2Trainee
  @TSSL3FraudInvestigator
  @TSSL3SanctionsInvestigator
  @TSSL3FraudTrainee
  @TSSL3SanctionsTrainee
    Examples:
      | User                            | Options                                    |
      | [TSS L1 Investigator]           | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L1 Trainee]                | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L2 Investigator]           | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L2 Trainee]                | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Fraud Investigator]     | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Sanctions Investigator] | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Fraud Trainee]          | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Sanctions Trainee]      | WLM,Sanctions & PEP,Filtering Transactions |
