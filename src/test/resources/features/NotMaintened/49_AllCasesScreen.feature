#mvn clean verify -Dtags="@49" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@49
@BasePlat
@Permissions
@AllCasesScreen
@NetReveal

Feature: 49 All Cases Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @49-1
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
  Scenario: 49-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the All Cases screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the following values are present in the Organization Unit dropdown on the All Cases screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank FCIIA                  |
      | Nordea Bank FCIIA - Employee       |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - Employee     |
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
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - Employee      |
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
  @P3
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
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank FCIIA                  |
      | Nordea Bank FCIIA - Employee       |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - Employee     |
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
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - Employee      |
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
      | User                          | Options                |
      | L1 Investigator Role          | Filtering Transactions |
      | L1 Trainee Role               | Filtering Transactions |
      | L2 Investigator Role          | Filtering Transactions |
      | L2 Trainee Role               | Filtering Transactions |
      | L3 Fraud Investigator Role    | Filtering Transactions |
      | L3 Sanction Investigator Role | Filtering Transactions |
      | L3 Fraud Trainee Role         | Filtering Transactions |
      | L3 Sanction Trainee Role      | Filtering Transactions |

  @EBE000320-1652
    Examples:
      | User                                          | Options                |
      | L1 TSS Investigator DK group                  | Filtering Transactions |
      | L1 TSS Trainee DK group                       | Filtering Transactions |
      | L2 TSS Investigator DK group                  | Filtering Transactions |
      | L2 TSS Trainee DK group                       | Filtering Transactions |
      | L3 TSS Fraud Investigator DK group            | Filtering Transactions |
      | L3 TSS Sanction Investigator DK group         | Filtering Transactions |
      | L3 TSS Fraud Trainee                          | Filtering Transactions |
      | L3 TSS Sanction Trainee                       | Filtering Transactions |
    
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
      | User                          |
      | L1 Investigator Role          |
      | L1 Trainee Role               |
      | L2 Investigator Role          |
      | L2 Trainee Role               |
      | L3 Sanction Investigator Role |
      | L3 Fraud Investigator Role    |
      | L3 Sanction Trainee Role      |
      | L3 Fraud Trainee Role         |

  @EBE000320-1652
    Examples:
      | User                                             |
      | L1 TSS Investigator DK group                     |
      | L1 TSS Trainee DK group                          |
      | L2 TSS Investigator DK group                     |
      | L2 TSS Trainee DK group                          |
      | L3 TSS Sanction Investigator DK group            |
      | L3 TSS Fraud Investigator DK group               |
      | L3 TSS Sanction Trainee DK group                 |
      | L3 TSS Fraud Trainee DK group                    |
      | L3 TSS International Units Investigator GB group |
      | L3 TSS International Units Investigator CN group |
    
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
      | User                                             | Options                                                       |
      | L1 TSS Investigator DK group                     | Nordea Bank Denmark,Shared                                    |
      | L1 TSS Trainee DK group                          | Nordea Bank Denmark,Shared                                    |
      | L2 TSS Investigator DK group                     | Nordea Bank Denmark,Shared                                    |
      | L2 TSS Trainee DK group                          | Nordea Bank Denmark,Shared                                    |
      | L3 TSS Sanction Investigator DK group            | Nordea Bank Denmark,Shared                                    |
      | L3 TSS Fraud Investigator DK group               | Nordea Bank Denmark,Shared                                    |
      | L3 TSS Sanction Trainee DK group                 | Nordea Bank Denmark,Shared                                    |
      | L3 TSS Fraud Trainee DK group                    | Nordea Bank Denmark,Shared                                    |
      | L3 TSS International Units Investigator GB group | Nordea Bank London,Nordea Bank London - Wholesale,Shared      |
      | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai, Nordea Bank Shanghai - Wholesale,Shared |
