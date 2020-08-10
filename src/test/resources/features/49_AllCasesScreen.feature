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
    Examples:
      | User                         | Options                |
      | TSS L1 Investigator          | Filtering Transactions |
      | TSS L1 Trainee               | Filtering Transactions |
      | TSS L2 Investigator          | Filtering Transactions |
      | TSS L2 Trainee               | Filtering Transactions |
      | TSS L3 Fraud Investigator    | Filtering Transactions |
      | TSS L3 Sanction Investigator | Filtering Transactions |
      | TSS L3 Fraud Trainee         | Filtering Transactions |
      | TSS L3 Sanction Trainee      | Filtering Transactions |

  @EBE000320-1652
    Examples:
      | User                                          | Options                |
      | TSS L1 Investigator DK group                  | Filtering Transactions |
      | TSS L1 Trainee DK group                       | Filtering Transactions |
      | TSS L2 Investigator DK group                  | Filtering Transactions |
      | TSS L2 Trainee DK group                       | Filtering Transactions |
      | Fraud Response Unit Investigator DK group     | Filtering Transactions |
      | Sanctions Response Unit Investigator DK group | Filtering Transactions |
      | TSS L3 Fraud Trainee                          | Filtering Transactions |
      | TSS L3 Sanction Trainee                       | Filtering Transactions |
    
  @ignore
  @49-4
  @Screens
  @Visibility
  @Positive
  @Functional
  @NetReveal
  @P2
  Scenario Outline: Verify that <User> can open case from All Cases screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @EBE000320-1630
    Examples:
      | User                         |
      | TSS L1 Investigator          |
      | TSS L1 Trainee               |
      | TSS L2 Investigator          |
      | TSS L2 Trainee               |
      | TSS L3 Sanction Investigator |
      | TSS L3 Fraud Investigator    |
      | TSS L3 Sanction Trainee      |
      | TSS L3 Fraud Trainee         |

  @EBE000320-1652
    Examples:
      | User                                          |
      | TSS L1 Investigator DK group                  |
      | TSS L1 Trainee DK group                       |
      | TSS L2 Investigator DK group                  |
      | TSS L2 Trainee DK group                       |
      | Sanctions Response Unit Investigator DK group |
      | Fraud Response Unit Investigator DK group     |
      | TSS L3 Sanction Trainee DK group              |
      | TSS L3 Fraud Trainee DK group                 |
      | International Units Investigator GB group     |
      | International Units Investigator CN group     |
    
  @ignore
  @49-5
  @WLM
  @Screens
  @BasePlat
  @Positive
  @NetReveal
  @Permissions
  @P1
  Scenario Outline: Verify that <User> see only <Options> org units options on All Cases screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that I see only "<Options>" options in org unit dropdown on All Cases screen
    And I am on Main Menu
    And I log out

  @EBE000320-1652
    Examples:
      | User                                          | Options                                                       |
      | TSS L1 Investigator DK group                  | Nordea Bank Denmark,Shared                                    |
      | TSS L1 Trainee DK group                       | Nordea Bank Denmark,Shared                                    |
      | TSS L2 Investigator DK group                  | Nordea Bank Denmark,Shared                                    |
      | TSS L2 Trainee DK group                       | Nordea Bank Denmark,Shared                                    |
      | Sanctions Response Unit Investigator DK group | Nordea Bank Denmark,Shared                                    |
      | Fraud Response Unit Investigator DK group     | Nordea Bank Denmark,Shared                                    |
      | TSS L3 Sanction Trainee DK group              | Nordea Bank Denmark,Shared                                    |
      | TSS L3 Fraud Trainee DK group                 | Nordea Bank Denmark,Shared                                    |
      | International Units Investigator GB group     | Nordea Bank London,Nordea Bank London - Wholesale,Shared      |
      | International Units Investigator CN group     | Nordea Bank Shanghai, Nordea Bank Shanghai - Wholesale,Shared |
