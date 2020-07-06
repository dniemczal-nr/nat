#mvn clean verify -Dtags="@50" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@50
@BasePlat
@Permissions
@MyCasesScreen

Feature: 50 My Cases Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @50-1
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1520
  Scenario: 50-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the My Cases screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    Then I assert that the following values are present in the Organization Unit dropdown on the My Cases screen:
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
  @50-2
  @BasePlat
  @Screens
  @Visibility
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1520
  Scenario: 50-2 Verify that filtering by given Organization Unit works correctly in the My Cases section on the My Cases screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    Then I filter the search results by given Organization Unit and I see corresponding cases on the My Cases screen:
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
  @50-3
  @Positive
  @TSSL1Investigator
  @ignore
  @NetReveal
  @P1
  Scenario Outline: 50-3 Verify that <User> can see only <Options> in Type/Subtype dropdown on My Cases screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    Then I assert that "<Options>" options are available on Type/Sub-Type dropdown on My Cases screen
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

  @EBE000320-1652
    Examples:
      | User                                      | Options                                    |
      | [TSS L1 Investigator DK group]            | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L1 Trainee DK group]                 | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L2 Investigator DK group]            | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L2 Trainee DK group]                 | WLM,Sanctions & PEP,Filtering Transactions |
      | [Fraud Investigations Investigator DK]    | WLM,Sanctions & PEP,Filtering Transactions |
      | [Sanctions Response Unit Investigator DK] | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Fraud Trainee DK group]           | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Sanctions Trainee DK group]       | WLM,Sanctions & PEP,Filtering Transactions |


  @ignore
  @50-4
  @Screens
  @Visibility
  @Positive
  @Functional
  @NetReveal
  @P2
  Scenario Outline: Verify that <User> can open case from My Cases screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value                  |
      | Name              | [Test Case]            |
      | Description       | Description            |
      | Type/Sub-Type     | Filtering Transactions |
      | Organization Unit | Nordea Bank Denmark    |
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "<User>%" Name in Find User section on EIM Search User screen
    And I choose first matched user on EIM Search User screen
    Then I populate mandatory fields on Action Comment Section and click Save button
    And I am on Main Menu
    And I log out
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I open the first not locked case from the search results list on My Cases screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @EBE000320-1630
    Examples:
      | User                           |
      | [TSS L1 Investigator]          |
      | [TSS L1 Trainee]               |
      | [TSS L2 Investigator]          |
      | [TSS L2 Trainee]               |
      | [TSS L3 Sanction Investigator] |
      | [TSS L3 Fraud Investigator]    |
      | [TSS L3 Sanction Trainee]      |
      | [TSS L3 Fraud Trainee]         |

  @EBE000320-1652
    Examples:
      | User                                      |
      | [TSS L1 Investigator DK group]            |
      | [TSS L1 Trainee DK group]                 |
      | [TSS L2 Investigator DK group]            |
      | [TSS L2 Trainee DK group]                 |
      | [Sanctions Response Unit Investigator DK] |
      | [Fraud Investigations Investigator DK]    |
      | [TSS L3 Sanction Trainee DK group]        |
      | [TSS L3 Fraud Trainee DK group]           |
      | [International Units Investigator GB]     |
      | [International Units Investigator CN]     |
