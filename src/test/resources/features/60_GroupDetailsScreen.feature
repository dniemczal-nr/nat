#mvn clean verify -Dtags="@60" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@60
@GroupDetailsScreen
@NetReveal

Feature: 60 Group Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @60-1
  @OrganizationUnit
  @Positive
  @Functional
  @P2
  @EBE000320-1520
  Scenario: 60-1 Verify that all required Organization Units are available in the Organization Unit dropdown in the Add New Role form on the Group Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select the first Group from the Groups list on the Groups screen
    Then I assert that the following values are present in the Org Unit dropdown in the Add New Role form on the Group Details screen:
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

# 60-2 TEMPORARILY NOT FOR TESTING DUE TO LACK OF TEST DATA
  @ignore
  @60-2
  @BasePlat
  @Screens
  @Visibility
  @OrganizationUnit
  @Positive
  @Functional
  @P2
  @EBE000320-1520
  Scenario: 60-2 Verify that filtering by given Organization Unit works correctly in the Roles tab on the Group Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "AML Investigation Group" on the Groups screen
    Then I filter the search results by given Organization Unit and I see corresponding roles on the Group Details screen:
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
  @60-3
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P2
  @EBE000320-1520
  Scenario: 60-3 Verify that the "Administrator - Nordea Group Level" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "Administrator - Nordea Group Level" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role                                   | Domain    | Organization Unit |
      | AML Scenario Manager                   | AML       | Nordea Group      |
      | Command And Control Administrator      | Top Level | Nordea Group      |
      | Enterprise Investigation Administrator | Top Level | Nordea Group      |
      | Queuing and Routing Administrator      | Top Level | Nordea Group      |
      | System Administration                  | Top Level | Nordea Group      |
      | User Administration                    | Top Level | Nordea Group      |
      | WLM Administration                     | Top Level | Nordea Group      |
      | SNA_search_search                      | Top Level | Nordea Group      |
    And I am on Main Menu
    And I log out

  @ignore
  @60-4
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P2
  @EBE000320-1520
  @EBE000320-1903
  Scenario Outline: 60-4 Verify that the "AML Investigator - Nordea Bank <Code>" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "AML Investigator - Nordea Bank <Code>" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role                                   | Domain | Organization Unit         |
      | AML Investigator                       | AML    | Nordea Bank <Description> |
      | AML Manual Alert/Case                  | AML    | Nordea Bank <Description> |
      | EIM Alert Case Interface               | AML    | Nordea Bank <Description> |
      | EIM Alert Investigator                 | AML    | Nordea Bank <Description> |
      | EIM Associated Party Read Only         | AML    | Nordea Bank <Description> |
      | EIM Case Investigator                  | AML    | Nordea Bank <Description> |
      | Enterprise Investigation Administrator | AML    | Nordea Bank <Description> |
      | Queue Subscriber                       | AML    | Nordea Bank <Description> |
      | SNA_search_search                      | AML    | Nordea Bank <Description> |
    And I am on Main Menu
    And I log out

    Examples:
      | Code  | Description |
      | DK    | Denmark     |
      | FCIIA | FCIIA       |
      | FI    | Finland     |
      | DE    | Frankfurt   |
      | GB    | London      |
      | LU    | Luxembourg  |
      | NO    | Norway      |
      | PL    | Poland      |
      | CN    | Shanghai    |
      | SG    | Singapore   |
      | SE    | Sweden      |

  @ignore
  @60-5
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3738
  Scenario Outline: 60-5 Verify that the "AML Supervisor - Nordea Bank <Code>" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "AML Supervisor - Nordea Bank <Code>" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role              | Domain | Organization Unit         |
      | AML Supervisor    | AML    | Nordea Bank <Description> |
      | EIM Case QA       | AML    | Nordea Bank <Description> |
      | EIM Supervisor    | AML    | Nordea Bank <Description> |
      | SNA_search_search | AML    | Nordea Bank <Description> |
    And I am on Main Menu
    And I log out

    Examples:
      | Code  | Description |
      | DK    | Denmark     |
      | FCIIA | FCIIA       |
      | FI    | Finland     |
      | DE    | Frankfurt   |
      | GB    | London      |
      | LU    | Luxembourg  |
      | NO    | Norway      |
      | PL    | Poland      |
      | CN    | Shanghai    |
      | SG    | Singapore   |
      | SE    | Sweden      |

  @ignore
  @60-6
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P2
  @EBE000320-1520
  @EBE000320-1903
  Scenario Outline: 60-6 Verify that the "Local Administrator - Nordea Bank <Code>" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "Local Administrator - Nordea Bank <Code>" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role                                   | Domain    | Organization Unit         |
      | Nordea Local Administrator             | AML       | Nordea Bank <Description> |
      | Nordea Local Administrator             | WLM       | Nordea Bank <Description> |
      | Scenario Manager Lists - <Description> | AML       | Nordea Bank <Description> |
      | SNA_search_search                      | Top Level | Nordea Bank <Description> |
    And I am on Main Menu
    And I log out

    Examples:
      | Code  | Description |
      | DK    | Denmark     |
      | FCIIA | FCIIA       |
      | FI    | Finland     |
      | DE    | Frankfurt   |
      | GB    | London      |
      | LU    | Luxembourg  |
      | NO    | Norway      |
      | PL    | Poland      |
      | CN    | Shanghai    |
      | SG    | Singapore   |
      | SE    | Sweden      |

  @ignore
  @60-7
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P2
  @EBE000320-1520
  @EBE000320-1903
  @EBE000320-3737
  Scenario Outline: 60-7 Verify that the "AML Read-Only - Nordea Bank <Code>" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "AML Read-Only - Nordea Bank <Code>" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role              | Domain | Organization Unit         |
      | AML Read-Only     | AML    | Nordea Bank <Description> |
      | SNA_search_search | AML    | Nordea Bank <Description> |
    And I am on Main Menu
    And I log out

    Examples:
      | Code  | Description |
      | DK    | Denmark     |
      | FCIIA | FCIIA       |
      | FI    | Finland     |
      | DE    | Frankfurt   |
      | GB    | London      |
      | LU    | Luxembourg  |
      | NO    | Norway      |
      | PL    | Poland      |
      | CN    | Shanghai    |
      | SG    | Singapore   |
      | SE    | Sweden      |

  @ignore
  @60-8
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P2
  @EBE000320-1520
  Scenario: 60-8 Verify that the "Command & Control Administration - Nordea Group" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "Command & Control Administration - Nordea Group" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role                              | Domain | Organization Unit |
      | Command And Control Administrator | AML    | Nordea Group      |
    And I am on Main Menu
    And I log out

  @ignore
  @60-9
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P2
  @EBE000320-1520
  Scenario: 60-9 Verify that the "Command & Control Reports - Nordea Group" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "Command & Control Reports - Nordea Group" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role                               | Domain | Organization Unit |
      | Command And Control Report Builder | AML    | Nordea Group      |
    And I am on Main Menu
    And I log out

  @ignore
  @60-10
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P2
  @EBE000320-1520
  Scenario: 60-10 Verify that the "Command & Control Administration - Nordic Group" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "Command & Control Administration - Nordic Group" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role                              | Domain | Organization Unit   |
      | Command And Control Administrator | AML    | Nordea Bank Denmark |
      | Command And Control Administrator | AML    | Nordea Bank Finland |
      | Command And Control Administrator | AML    | Nordea Bank Norway  |
      | Command And Control Administrator | AML    | Nordea Bank Sweden  |
    And I am on Main Menu
    And I log out

  @ignore
  @60-11
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P2
  @EBE000320-1520
  Scenario: 60-11 Verify that the "Command & Control Reports - Nordic Group" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "Command & Control Reports - Nordic Group" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role                               | Domain | Organization Unit   |
      | Command And Control Report Builder | AML    | Nordea Bank Denmark |
      | Command And Control Report Builder | AML    | Nordea Bank Finland |
      | Command And Control Report Builder | AML    | Nordea Bank Norway  |
      | Command And Control Report Builder | AML    | Nordea Bank Sweden  |
    And I am on Main Menu
    And I log out

  @ignore
  @60-12
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3430
  @EBE000320-3477
  Scenario: 60-12 Verify that the "FACP Admin and Support" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "FACP Admin and Support" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role                                   | Domain                 | Organization Unit      |
      | AML Investigator                       | AML                    | Nordea Group           |
      | AML Manual Alert/Case                  | AML                    | Nordea Group           |
      | AML Scenario Manager                   | AML                    | Nordea Group           |
      | AML Supervisor                         | AML                    | Nordea Group           |
      | Command And Control Administrator      | Top Level              | Nordea Group           |
      | Command And Control Report Builder     | Top Level              | Nordea Group           |
      | EIM Alert Case Interface               | AML                    | Nordea Group           |
      | EIM Alert Investigator                 | AML                    | Nordea Group           |
      | EIM Associated Party Read Only         | AML                    | Nordea Group           |
      | EIM Case Investigator                  | AML                    | Nordea Group           |
      | Enterprise Investigation Administrator | Top Level              | Nordea Group           |
      | L1 Supervisor                          | Filtering Transactions | Nordea Group           |
      | L2 Supervisor                          | Filtering Transactions | Nordea Group           |
      | L3 Supervisor                          | Filtering Transactions | Nordea Group           |
      | Queuing and Routing Administrator      | Top Level              | Nordea Group           |
      | SNA_search_search                      | Top Level              | Nordea Group           |
      | Scenario Manager Lists - Denmark       | AML                    | Nordea Bank Denmark    |
      | Scenario Manager Lists - FCIIA         | AML                    | Nordea Bank FCIIA      |
      | Scenario Manager Lists - Finland       | AML                    | Nordea Bank Finland    |
      | Scenario Manager Lists - Frankfurt     | AML                    | Nordea Bank Frankfurt  |
      | Scenario Manager Lists - London        | AML                    | Nordea Bank London     |
      | Scenario Manager Lists - Luxembourg    | AML                    | Nordea Bank Luxembourg |
      | Scenario Manager Lists - Norway        | AML                    | Nordea Bank Norway     |
      | Scenario Manager Lists - Poland        | AML                    | Nordea Bank Poland     |
      | Scenario Manager Lists - Shanghai      | AML                    | Nordea Bank Shanghai   |
      | Scenario Manager Lists - Singapore     | AML                    | Nordea Bank Singapore  |
      | Scenario Manager Lists - Sweden        | AML                    | Nordea Bank Sweden     |
      | System Administration                  | Top Level              | Nordea Group           |
      | User Administration                    | Top Level              | Nordea Group           |
      | WLM Administration                     | WLM                    | Nordea Group           |
    And I am on Main Menu
    And I log out

  @ignore
  @60-13
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P2
  @EBE000320-1652
  @EBE000320-2387Regression
  Scenario Outline: 60-13 Verify that the SEPA related groups contains all required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "<Group>" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role   | Domain   | Organization Unit   |
      | <Role> | <Domain> | <Organization Unit> |
    And I am on Main Menu
    And I log out

    Examples:
      | Group                               | Role                     | Domain                 | Organization Unit     |
      | L1 TSS Investigator DK              | L1 Investigator          | Filtering Transactions | Nordea Bank Denmark   |
      | L1 TSS Supervisor DK                | L1 Supervisor            | Filtering Transactions | Nordea Bank Denmark   |
      | L1 TSS Trainee DK                   | L1 Trainee               | Filtering Transactions | Nordea Bank Denmark   |
      | L2 TSS Investigator DK              | L2 Investigator          | Filtering Transactions | Nordea Bank Denmark   |
      | L2 TSS Supervisor DK                | L2 Supervisor            | Filtering Transactions | Nordea Bank Denmark   |
      | L2 TSS Trainee DK                   | L2 Trainee               | Filtering Transactions | Nordea Bank Denmark   |
      | L3 TSS Supervisor DK                | L3 Supervisor            | Filtering Transactions | Nordea Bank Denmark   |
      | L3 TSS Fraud Trainee DK             | L3 Fraud Trainee         | Filtering Transactions | Nordea Bank Denmark   |
      | L3 TSS Sanction Trainee DK          | L3 Sanction Trainee      | Filtering Transactions | Nordea Bank Denmark   |
      | L3 TSS Sanction Investigator DK     | L3 Sanction Investigator | Filtering Transactions | Nordea Bank Denmark   |
      | L3 TSS Fraud Investigator DK        | L3 Fraud Investigator    | Filtering Transactions | Nordea Bank Denmark   |
      | L1 TSS Investigator FI              | L1 Investigator          | Filtering Transactions | Nordea Bank Finland   |
      | L1 TSS Supervisor FI                | L1 Supervisor            | Filtering Transactions | Nordea Bank Finland   |
      | L1 TSS Trainee FI                   | L1 Trainee               | Filtering Transactions | Nordea Bank Finland   |
      | L2 TSS Investigator FI              | L2 Investigator          | Filtering Transactions | Nordea Bank Finland   |
      | L2 TSS Supervisor FI                | L2 Supervisor            | Filtering Transactions | Nordea Bank Finland   |
      | L2 TSS Trainee FI                   | L2 Trainee               | Filtering Transactions | Nordea Bank Finland   |
      | L3 TSS Supervisor FI                | L3 Supervisor            | Filtering Transactions | Nordea Bank Finland   |
      | L3 TSS Fraud Trainee FI             | L3 Fraud Trainee         | Filtering Transactions | Nordea Bank Finland   |
      | L3 TSS Sanction Trainee FI          | L3 Sanction Trainee      | Filtering Transactions | Nordea Bank Finland   |
      | L3 TSS Sanction Investigator FI     | L3 Sanction Investigator | Filtering Transactions | Nordea Bank Finland   |
      | L3 TSS Fraud Investigator FI        | L3 Fraud Investigator    | Filtering Transactions | Nordea Bank Finland   |
      | L1 TSS Investigator NO              | L1 Investigator          | Filtering Transactions | Nordea Bank Norway    |
      | L1 TSS Supervisor NO                | L1 Supervisor            | Filtering Transactions | Nordea Bank Norway    |
      | L1 TSS Trainee NO                   | L1 Trainee               | Filtering Transactions | Nordea Bank Norway    |
      | L2 TSS Investigator NO              | L2 Investigator          | Filtering Transactions | Nordea Bank Norway    |
      | L2 TSS Supervisor NO                | L2 Supervisor            | Filtering Transactions | Nordea Bank Norway    |
      | L2 TSS Trainee NO                   | L2 Trainee               | Filtering Transactions | Nordea Bank Norway    |
      | L3 TSS Sanction Investigator NO     | L3 Sanction Investigator | Filtering Transactions | Nordea Bank Norway    |
      | L3 TSS Supervisor NO                | L3 Supervisor            | Filtering Transactions | Nordea Bank Norway    |
      | L3 TSS Fraud Trainee NO             | L3 Fraud Trainee         | Filtering Transactions | Nordea Bank Norway    |
      | L3 TSS Sanction Trainee NO          | L3 Sanction Trainee      | Filtering Transactions | Nordea Bank Norway    |
      | L3 TSS Sanction Investigator NO     | L3 Sanction Investigator | Filtering Transactions | Nordea Bank Norway    |
      | L3 TSS Fraud Investigator NO        | L3 Fraud Investigator    | Filtering Transactions | Nordea Bank Norway    |
      | L1 TSS Investigator SE              | L1 Investigator          | Filtering Transactions | Nordea Bank Sweden    |
      | L1 TSS Supervisor SE                | L1 Supervisor            | Filtering Transactions | Nordea Bank Sweden    |
      | L1 TSS Trainee SE                   | L1 Trainee               | Filtering Transactions | Nordea Bank Sweden    |
      | L2 TSS Investigator SE              | L2 Investigator          | Filtering Transactions | Nordea Bank Sweden    |
      | L2 TSS Supervisor SE                | L2 Supervisor            | Filtering Transactions | Nordea Bank Sweden    |
      | L2 TSS Trainee SE                   | L2 Trainee               | Filtering Transactions | Nordea Bank Sweden    |
      | L3 TSS Supervisor SE                | L3 Supervisor            | Filtering Transactions | Nordea Bank Sweden    |
      | L3 TSS Fraud Trainee SE             | L3 Fraud Trainee         | Filtering Transactions | Nordea Bank Sweden    |
      | L3 TSS Sanction Trainee SE          | L3 Sanction Trainee      | Filtering Transactions | Nordea Bank Sweden    |
      | L3 TSS Sanction Investigator SE     | L3 Sanction Investigator | Filtering Transactions | Nordea Bank Sweden    |
      | L3 TSS Fraud Investigator SE        | L3 Fraud Investigator    | Filtering Transactions | Nordea Bank Sweden    |
#      | L1 TSS Investigator EE              | L1 Investigator          | Filtering Transactions | Nordea Bank Estonia   |
#      | L1 TSS Supervisor EE                | L1 Supervisor            | Filtering Transactions | Nordea Bank Estonia   |
#      | L1 TSS Trainee EE                   | L1 Trainee               | Filtering Transactions | Nordea Bank Estonia   |
#      | L2 TSS Investigator EE              | L2 Investigator          | Filtering Transactions | Nordea Bank Estonia   |
#      | L2 TSS Supervisor EE                | L2 Supervisor            | Filtering Transactions | Nordea Bank Estonia   |
#      | L2 TSS Trainee EE                   | L2 Trainee               | Filtering Transactions | Nordea Bank Estonia   |
#      | L3 TSS Supervisor EE                | L3 Supervisor            | Filtering Transactions | Nordea Bank Estonia   |
#      | L3 TSS Fraud Trainee EE             | L3 Fraud Trainee         | Filtering Transactions | Nordea Bank Estonia   |
#      | L3 TSS Sanction Trainee EE          | L3 Sanction Trainee      | Filtering Transactions | Nordea Bank Estonia   |
#      | L3 TSS Sanction Investigator EE     | L3 Sanction Investigator | Filtering Transactions | Nordea Bank Estonia   |
#      | L3 TSS Fraud Investigator EE        | L3 Fraud Investigator    | Filtering Transactions | Nordea Bank Estonia   |
#      | L1 TSS Investigator DE              | L1 Investigator          | Filtering Transactions | Nordea Bank Frankfurt |
#      | L1 TSS Supervisor DE                | L1 Supervisor            | Filtering Transactions | Nordea Bank Frankfurt |
#      | L1 TSS Trainee DE                   | L1 Trainee               | Filtering Transactions | Nordea Bank Frankfurt |
#      | L2 TSS Investigator DE              | L2 Investigator          | Filtering Transactions | Nordea Bank Frankfurt |
#      | L2 TSS Supervisor DE                | L2 Supervisor            | Filtering Transactions | Nordea Bank Frankfurt |
#      | L2 TSS Trainee DE                   | L2 Trainee               | Filtering Transactions | Nordea Bank Frankfurt |
#      | L3 TSS Supervisor DE                | L3 Supervisor            | Filtering Transactions | Nordea Bank Frankfurt |
#      | L3 TSS Fraud Trainee DE             | L3 Fraud Trainee         | Filtering Transactions | Nordea Bank Frankfurt |
#      | L3 TSS Sanction Trainee DE          | L3 Sanction Trainee      | Filtering Transactions | Nordea Bank Frankfurt |
#      | L3 TSS Sanction Investigator DE     | L3 Sanction Investigator | Filtering Transactions | Nordea Bank Frankfurt |
#      | L3 TSS Fraud Investigator DE        | L3 Fraud Investigator    | Filtering Transactions | Nordea Bank Frankfurt |
#      | L1 TSS Investigator PL              | L1 Investigator          | Filtering Transactions | Nordea Bank Poland    |
#      | L1 TSS Supervisor PL                | L1 Supervisor            | Filtering Transactions | Nordea Bank Poland    |
#      | L1 TSS Trainee PL                   | L1 Trainee               | Filtering Transactions | Nordea Bank Poland    |
#      | L2 TSS Investigator PL              | L2 Investigator          | Filtering Transactions | Nordea Bank Poland    |
#      | L2 TSS Supervisor PL                | L2 Supervisor            | Filtering Transactions | Nordea Bank Poland    |
#      | L2 TSS Trainee PL                   | L2 Trainee               | Filtering Transactions | Nordea Bank Poland    |
#      | L3 TSS Supervisor PL                | L3 Supervisor            | Filtering Transactions | Nordea Bank Poland    |
#      | L3 TSS Fraud Trainee PL             | L3 Fraud Trainee         | Filtering Transactions | Nordea Bank Poland    |
#      | L3 TSS Sanction Trainee PL          | L3 Sanction Trainee      | Filtering Transactions | Nordea Bank Poland    |
#      | L3 TSS Sanction Investigator PL     | L3 Sanction Investigator | Filtering Transactions | Nordea Bank Poland    |
#      | L3 TSS Fraud Investigator PL        | L3 Fraud Investigator    | Filtering Transactions | Nordea Bank Poland    |
      | International Units Investigator CN | L3 Fraud Investigator    | Filtering Transactions | Nordea Bank Shanghai  |
      | International Units Investigator CN | L3 Sanction Investigator | Filtering Transactions | Nordea Bank Shanghai  |
      | International Units Investigator CN | L3 Supervisor            | Filtering Transactions | Nordea Bank Shanghai  |
      | International Units Investigator GB | L3 Fraud Investigator    | Filtering Transactions | Nordea Bank London    |
      | International Units Investigator GB | L3 Sanction Investigator | Filtering Transactions | Nordea Bank London    |
      | International Units Investigator GB | L3 Supervisor            | Filtering Transactions | Nordea Bank London    |

  @ignore
  @60-14
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P2
  Scenario Outline: 60-14 Verify that SEPA R1 admin related groups contains all required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "<Group>" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role   | Domain   | Organization Unit   |
      | <Role> | <Domain> | <Organization Unit> |
    And I am on Main Menu
    And I log out

  @EBE000320-2389
    Examples:
      | Group                                 | Role                                  | Domain | Organization Unit    |
      | WLM Manual Screening DK               | WLM Manual Screening Role             | WLM    | Nordea Bank Denmark  |
      | WLM Manual Screening SE               | WLM Manual Screening Role             | WLM    | Nordea Bank Sweden   |
      | WLM Manual Screening NO               | WLM Manual Screening Role             | WLM    | Nordea Bank Norway   |
      | WLM Manual Screening FI               | WLM Manual Screening Role             | WLM    | Nordea Bank Finland  |
      | WLM Manual Screening GB               | WLM Manual Screening Role             | WLM    | Nordea Bank London   |
      | WLM Manual Screening CN               | WLM Manual Screening Role             | WLM    | Nordea Bank Shanghai |
      | Watchlist Administrator               | Watchlist Administrator               | WLM    | Nordea Group         |
      | Watchlist Administrator               | CPL Administrator                     | WLM    | Nordea Group         |
      | Match Exclusion Administrator         | Match Exclusion Administrator         | WLM    | Nordea Group         |
      | WLM Screening Administrator           | WLM Screening Administrator           | WLM    | Nordea Group         |
      | WLM Alert Investigation Administrator | WLM Alert Investigation Administrator | WLM    | Nordea Group         |
      | WLM User Administrator                | WLM User Administrator                | WLM    | Nordea Group         |

  @ignore
  @60-15
  @BasePlat
  @Groups
  @Roles
  @Positive
  @Functional
  @P3
  @EBE000320-2654
  @EBE000320-3430
  Scenario: 60-15 Verify that the "FACP Application Support" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "FACP Applications Support" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role                                   | Domain    | Organization Unit      |
      | AML Scenario Manager                   | AML       | Nordea Group           |
      | Command And Control Administrator      | Top Level | Nordea Group           |
      | Command And Control Report Builder     | Top Level | Nordea Group           |
      | Enterprise Investigation Administrator | Top Level | Nordea Group           |
      | SNA_search_search                      | Top Level | Nordea Group           |
      | Scenario Manager Lists - Denmark       | AML       | Nordea Bank Denmark    |
      | Scenario Manager Lists - FCIIA         | AML       | Nordea Bank FCIIA      |
      | Scenario Manager Lists - Finland       | AML       | Nordea Bank Finland    |
      | Scenario Manager Lists - Frankfurt     | AML       | Nordea Bank Frankfurt  |
      | Scenario Manager Lists - London        | AML       | Nordea Bank London     |
      | Scenario Manager Lists - Luxembourg    | AML       | Nordea Bank Luxembourg |
      | Scenario Manager Lists - Norway        | AML       | Nordea Bank Norway     |
      | Scenario Manager Lists - Poland        | AML       | Nordea Bank Poland     |
      | Scenario Manager Lists - Shanghai      | AML       | Nordea Bank Shanghai   |
      | Scenario Manager Lists - Singapore     | AML       | Nordea Bank Singapore  |
      | Scenario Manager Lists - Sweden        | AML       | Nordea Bank Sweden     |
      | System Administration                  | Top Level | Nordea Group           |
      | User Administration                    | Top Level | Nordea Group           |
      | WLM Administration                     | WLM       | Nordea Group           |
      | WLM Reporting Administrator            | WLM       | Nordea Group           |
      | WLM Reporting Role                     | WLM       | Nordea Group           |
    And I am on Main Menu
    And I log out

  @60-16
  @ignore
  @P3
  @Functional
  @Positive
  @BasePlat
  @Groups
  @Roles
  @EBE000320-3439
  @EBE000320-3738
  Scenario: 60-16 Verify that the "MLRO" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "MLRO" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role              | Domain | Organization Unit |
      | AML Supervisor    | AML    | Nordea Group      |
      | EIM Case QA       | AML    | Nordea Group      |
      | EIM Supervisor    | AML    | Nordea Group      |
      | SNA_search_search | AML    | Nordea Group      |
    And I am on Main Menu
    And I log out

  @60-17
  @ignore
  @P3
  @Functional
  @Positive
  @BasePlat
  @Groups
  @Roles
  @EBE000320-3476
  @EBE000320-3738
  Scenario Outline: 60-17 Verify that the "AML Employee <Code>" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "AML Employee <Code>" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role                                   | Domain | Organization Unit                    |
      | AML Investigator                       | AML    | Nordea Bank <Description> - Employee |
      | AML Manual Alert/Case                  | AML    | Nordea Bank <Description> - Employee |
      | AML Supervisor                         | AML    | Nordea Bank <Description> - Employee |
      | EIM Alert Case Interface               | AML    | Nordea Bank <Description> - Employee |
      | EIM Alert Investigator                 | AML    | Nordea Bank <Description> - Employee |
      | EIM Associated Party Read Only         | AML    | Nordea Bank <Description> - Employee |
      | EIM Case Investigator                  | AML    | Nordea Bank <Description> - Employee |
      | Enterprise Investigation Administrator | AML    | Nordea Bank <Description> - Employee |
      | Queue Subscriber                       | AML    | Nordea Bank <Description> - Employee |
      | SNA_search_search                      | AML    | Nordea Bank <Description> - Employee |
    And I am on Main Menu
    And I log out

    Examples:
      | Code  | Description |
      | DK    | Denmark     |
      | FCIIA | FCIIA       |
      | FI    | Finland     |
      | NO    | Norway      |
      | PL    | Poland      |
      | SE    | Sweden      |

  @60-18
  @ignore
  @P3
  @Functional
  @Positive
  @BasePlat
  @Groups
  @Roles
  @EBE000320-3738
  Scenario: 60-18 Verify that the "AML Queue Supervisor" group contains only required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "AML Queue Supervisor" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role             | Domain | Organization Unit |
      | Queue Supervisor | AML    | Nordea Group      |
    And I am on Main Menu
    And I log out