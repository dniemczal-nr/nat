#mvn clean verify -Dtags="@51" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@51
@BasePlat
@Permissions
@CreateCaseScreen

Feature: 51 Create Case Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @51-1
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1520
  Scenario: 51-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the Create Case screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    Then I assert that the following values are present in the Organization Unit dropdown on the Create Case screen:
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
    When I provide and submit the following values in the first step on the Create Case screen:
      | field             | value               |
      | Name              | [AUTOTEST] Testing  |
      | Description       | [AUTOTEST] Testing  |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Denmark |
    Then I assert that the following values are present in the Organization Unit dropdown on the Create Case screen:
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
  @51-2
  @P2
  @AML
  @Permissions
  @Functional
  @Negative
  Scenario Outline: 51-2 User logged with <User Role> cannot manually create case
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I provide and submit the following values in the first step on the Create Case screen:
      | field             | value               |
      | Name              | [AUTOTEST] Testing  |
      | Description       | [AUTOTEST] Testing  |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Denmark |
    Then I assert that I see a message that I cannot create a case because of missing permissions
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User Role             |
      | AML Read-Only         |
      | AML Quality Assurance |
  @EBE000320-1036
  @EBE000320-1923
    Examples:
      | User Role      |
      | AML Supervisor |
  @EBE000320-1036
  @EBE000320-1922
    Examples:
      | User Role          |
      | AML Group CRO Role |

  @ignore
  @51-3
  @P2
  @AML
  @Permissions
  @Functional
  @Negative
  Scenario Outline: 51-3 User logged with <User> can manually create case
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value           |
      | Name              | <Case Name>     |
      | Description       | Description     |
      | Type/Sub-Type     | <Type/Sub-Type> |
      | Organization Unit | <Org Unit>      |
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User             | Case Name             | Type/Sub-Type             | Org Unit            |
      | AML Investigator | AML Investigator Case | AML - Suspicious Activity | Nordea Bank Denmark |

  @EBE000320-1630
    Examples:
      | User                         | Case Name                         | Type/Sub-Type          | Org Unit            |
      | TSS L1 Investigator          | TSS L1 Investigator Case          | Filtering Transactions | Nordea Bank Denmark |
      | TSS L1 Trainee               | TSS L1 Trainee Case               | Filtering Transactions | Nordea Bank Denmark |
      | TSS L2 Investigator          | TSS L2 Investigator Case          | Filtering Transactions | Nordea Bank Denmark |
      | TSS L2 Trainee               | TSS L2 Trainee Case               | Filtering Transactions | Nordea Bank Denmark |
      | TSS L3 Sanction Investigator | TSS L3 Sanction Investigator Case | Filtering Transactions | Nordea Bank Denmark |
      | TSS L3 Fraud Investigator    | TSS L3 Fraud Investigator Case    | Filtering Transactions | Nordea Bank Denmark |
      | TSS L3 Sanction Trainee      | TSS L3 Sanction Trainee Case      | Filtering Transactions | Nordea Bank Denmark |
      | TSS L3 Fraud Trainee         | TSS L3 Fraud Trainee Case         | Filtering Transactions | Nordea Bank Denmark |

  @EBE000320-1652
    Examples:
      | User                                          | Case Name                                    | Type/Sub-Type          | Org Unit             |
      | TSS L1 Investigator DK group                  | TSS L1 Investigator Case                     | Filtering Transactions | Nordea Bank Denmark  |
      | TSS L1 Trainee DK group                       | TSS L1 Trainee DK group Case                 | Filtering Transactions | Nordea Bank Denmark  |
      | TSS L2 Investigator DK group                  | TSS L2 Investigator DK Case                  | Filtering Transactions | Nordea Bank Denmark  |
      | TSS L2 Trainee DK group                       | TSS L2 Trainee DK Case                       | Filtering Transactions | Nordea Bank Denmark  |
      | Sanctions Response Unit Investigator DK group | Sanctions Response Unit Investigator DK Case | Filtering Transactions | Nordea Bank Denmark  |
      | Fraud Response Unit Investigator DK group     | Fraud Response Unit Investigator DK Case     | Filtering Transactions | Nordea Bank Denmark  |
      | TSS L3 Sanction Trainee DK group              | TSS L3 Sanction Trainee DK Case              | Filtering Transactions | Nordea Bank Denmark  |
      | TSS L3 Fraud Trainee DK group                 | TSS L3 Fraud Trainee DK Case                 | Filtering Transactions | Nordea Bank Denmark  |
      | International Units Investigator GB group     | International Units Investigator GB Case     | Filtering Transactions | Nordea Bank London   |
      | International Units Investigator CN group     | International Units Investigator CN Case     | Filtering Transactions | Nordea Bank Shanghai |

  @ignore
  @51-4
  @Positive
  @ignore
  @NetReveal
  @P1
  Scenario Outline: 51-4 Verify that <User> can see only <Options> in Type/Subtype dropdown on Create Case screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    Then I assert that "<Options>" options are available on Type/Sub-Type dropdown on Create Case screen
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
      | Sanctions Response Unit Investigator DK group | Filtering Transactions |
      | Fraud Response Unit Investigator DK group     | Filtering Transactions |
      | TSS L3 Sanction Trainee DK group              | Filtering Transactions |
      | TSS L3 Fraud Trainee DK group                 | Filtering Transactions |
      | International Units Investigator GB group     | Filtering Transactions |
      | International Units Investigator CN group     | Filtering Transactions |

  @ignore
  @51-5
  @Screens
  @BasePlat
  @Positive
  @NetReveal
  @Permissions
  @P1
  Scenario Outline: Verify that <User> see only <Options> org units options on Create Case screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    Then I assert that I see only "<Options>" options in org unit dropdown on Create Case screen
    And I am on Main Menu
    And I log out

  @EBE000320-1652
    Examples:
      | User                                          | Options                                                      |
      | TSS L1 Investigator DK group                  | Nordea Bank Denmark,Shared                                   |
      | TSS L1 Trainee DK group                       | Nordea Bank Denmark,Shared                                   |
      | TSS L2 Investigator DK group                  | Nordea Bank Denmark,Shared                                   |
      | TSS L2 Trainee DK group                       | Nordea Bank Denmark,Shared                                   |
      | Sanctions Response Unit Investigator DK group | Nordea Bank Denmark,Shared                                   |
      | Fraud Response Unit Investigator DK group     | Nordea Bank Denmark,Shared                                   |
      | TSS L3 Sanction Trainee DK group              | Nordea Bank Denmark,Shared                                   |
      | TSS L3 Fraud Trainee DK group                 | Nordea Bank Denmark,Shared                                   |
      | International Units Investigator GB group     | Nordea Bank London,Nordea Bank London - Wholesale,Shared     |
      | International Units Investigator CN group     | Nordea Bank Shanghai,Nordea Bank Shanghai - Wholesale,Shared |
