#mvn clean verify -Dtags="@50" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@50
@BasePlat
@Permissions
@MyCasesScreen
@NetReveal

Feature: 50 My Cases Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @50-1
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
  Scenario: 50-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the My Cases screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    Then I assert that the following values are present in the Organization Unit dropdown on the My Cases screen:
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
  @50-2
  @BasePlat
  @Screens
  @Visibility
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P3
  @EBE000320-1520
  Scenario: 50-2 Verify that filtering by given Organization Unit works correctly in the My Cases section on the My Cases screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    Then I filter the search results by given Organization Unit and I see corresponding cases on the My Cases screen:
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
      | L3 TSS Fraud Trainee DK group                 | Filtering Transactions |
      | L3 TSS Sanction Trainee DK group              | Filtering Transactions |

  @ignore
  @50-4
  @Screens
  @Visibility
  @Positive
  @Functional
  @NetReveal
  @P2
  Scenario Outline: Verify that <User> can open case from My Cases screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value                  |
      | Name              | [Test Case]            |
      | Description       | Description            |
      | Type/Sub-Type     | Filtering Transactions |
      | Organization Unit | <Org unit>             |
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I open the first not locked case from the search results list on My Cases screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @EBE000320-1630
    Examples:
      | User                          | Org unit            |
      | L1 Investigator Role          | Nordea Bank Denmark |
      | L1 Trainee Role               | Nordea Bank Denmark |
      | L2 Investigator Role          | Nordea Bank Denmark |
      | L2 Trainee Role               | Nordea Bank Denmark |
      | L3 Sanction Investigator Role | Nordea Bank Denmark |
      | L3 Fraud Investigator Role    | Nordea Bank Denmark |
      | L3 Sanction Trainee Role      | Nordea Bank Denmark |
      | L3 Fraud Trainee Role         | Nordea Bank Denmark |

  @EBE000320-1652
    Examples:
      | User                                             | Org unit             |
      | L1 TSS Investigator DK group                     | Nordea Bank Denmark  |
      | L1 TSS Trainee DK group                          | Nordea Bank Denmark  |
      | L2 TSS Investigator DK group                     | Nordea Bank Denmark  |
      | L2 TSS Trainee DK group                          | Nordea Bank Denmark  |
      | L3 TSS Sanction Investigator DK group            | Nordea Bank Denmark  |
      | L3 TSS Fraud Investigator DK group               | Nordea Bank Denmark  |
      | L3 TSS Sanction Trainee DK group                 | Nordea Bank Denmark  |
      | L3 TSS Fraud Trainee DK group                    | Nordea Bank Denmark  |
      | L3 TSS International Units Investigator GB group | Nordea Bank London   |
      | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai |
