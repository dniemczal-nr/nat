#mvn clean verify -Dtags="@51" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@51
@BasePlat
@Permissions
@CreateCaseScreen
@NetReveal

Feature: 51 Create Case Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @51-1
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
  Scenario: 51-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the Create Case screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    Then I assert that the following values are present in the Organization Unit dropdown on the Create Case screen:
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
    When I provide and submit the following values in the first step on the Create Case screen:
      | field             | value               |
      | Name              | [AUTOTEST] Testing  |
      | Description       | [AUTOTEST] Testing  |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Denmark |
    Then I assert that the following values are present in the Organization Unit dropdown on the Create Case screen:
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
      | User Role                  |
      | AML Read-Only Role         |
      | AML Quality Assurance Role |
  @EBE000320-1036
  @EBE000320-1923
    Examples:
      | User Role           |
      | AML Supervisor Role |
  @EBE000320-1036
  @EBE000320-1922
    Examples:
      | User Role |
      | Group CRO |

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
      | User                          | Case Name                          | Type/Sub-Type          | Org Unit            |
      | L1 Investigator Role          | L1 Investigator Role Case          | Filtering Transactions | Nordea Bank Denmark |
      | L1 Trainee Role               | L1 Trainee Role Case               | Filtering Transactions | Nordea Bank Denmark |
      | L2 Investigator Role          | L2 Investigator Role Case          | Filtering Transactions | Nordea Bank Denmark |
      | L2 Trainee Role               | L2 Trainee Role Case               | Filtering Transactions | Nordea Bank Denmark |
      | L3 Sanction Investigator Role | L3 Sanction Investigator Role Case | Filtering Transactions | Nordea Bank Denmark |
      | L3 Fraud Investigator Role    | L3 Fraud Investigator Role Case    | Filtering Transactions | Nordea Bank Denmark |
      | L3 Sanction Trainee Role      | L3 Sanction Trainee Role Case      | Filtering Transactions | Nordea Bank Denmark |
      | L3 Fraud Trainee Role         | L3 Fraud Trainee Role Case         | Filtering Transactions | Nordea Bank Denmark |

  @EBE000320-1652
    Examples:
      | User                                             | Case Name                                    | Type/Sub-Type          | Org Unit             |
      | L1 TSS Investigator DK group                     | L1 TSS Investigator Case                     | Filtering Transactions | Nordea Bank Denmark  |
      | L1 TSS Trainee DK group                          | L1 TSS Trainee DK group Case                 | Filtering Transactions | Nordea Bank Denmark  |
      | L2 TSS Investigator DK group                     | L2 TSS Investigator DK Case                  | Filtering Transactions | Nordea Bank Denmark  |
      | L2 TSS Trainee DK group                          | L2 TSS Trainee DK Case                       | Filtering Transactions | Nordea Bank Denmark  |
      | L3 TSS Sanction Investigator DK group            | Sanctions Response Unit Investigator DK Case | Filtering Transactions | Nordea Bank Denmark  |
      | L3 TSS Fraud Investigator DK group               | Fraud Response Unit Investigator DK Case     | Filtering Transactions | Nordea Bank Denmark  |
      | L3 TSS Sanction Trainee DK group                 | L3 TSS Sanction Trainee DK Case              | Filtering Transactions | Nordea Bank Denmark  |
      | L3 TSS Fraud Trainee DK group                    | L3 TSS Fraud Trainee DK Case                 | Filtering Transactions | Nordea Bank Denmark  |
      | L3 TSS International Units Investigator GB group | International Units Investigator GB Case     | Filtering Transactions | Nordea Bank London   |
      | L3 TSS International Units Investigator CN group | International Units Investigator CN Case     | Filtering Transactions | Nordea Bank Shanghai |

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
      | User                                             | Options                |
      | L1 TSS Investigator DK group                     | Filtering Transactions |
      | L1 TSS Trainee DK group                          | Filtering Transactions |
      | L2 TSS Investigator DK group                     | Filtering Transactions |
      | L2 TSS Trainee DK group                          | Filtering Transactions |
      | L3 TSS Sanction Investigator DK group            | Filtering Transactions |
      | L3 TSS Fraud Investigator DK group               | Filtering Transactions |
      | L3 TSS Sanction Trainee DK group                 | Filtering Transactions |
      | L3 TSS Fraud Trainee DK group                    | Filtering Transactions |
      | L3 TSS International Units Investigator GB group | Filtering Transactions |
      | L3 TSS International Units Investigator CN group | Filtering Transactions |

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
      | User                                             | Options                                                      |
      | L1 TSS Investigator DK group                     | Nordea Bank Denmark,Shared                                   |
      | L1 TSS Trainee DK group                          | Nordea Bank Denmark,Shared                                   |
      | L2 TSS Investigator DK group                     | Nordea Bank Denmark,Shared                                   |
      | L2 TSS Trainee DK group                          | Nordea Bank Denmark,Shared                                   |
      | L3 TSS Sanction Investigator DK group            | Nordea Bank Denmark,Shared                                   |
      | L3 TSS Fraud Investigator DK group               | Nordea Bank Denmark,Shared                                   |
      | L3 TSS Sanction Trainee DK group                 | Nordea Bank Denmark,Shared                                   |
      | L3 TSS Fraud Trainee DK group                    | Nordea Bank Denmark,Shared                                   |
      | L3 TSS International Units Investigator GB group | Nordea Bank London,Nordea Bank London - Wholesale,Shared     |
      | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai,Nordea Bank Shanghai - Wholesale,Shared |
