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
  @EBE000320-1036
  Scenario Outline: 51-2 User logged with <User Role> cannot manually create case
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    Then I assert that I see a message that I cannot create a case because of missing permissions
    And I am on Main Menu
    And I log out

    Examples:
      | User Role             |
      | Group CRO Role        |
      | AML Read-Only         |
      | AML Quality Assurance |
      | AML Supervisor        |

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
      | field             | value               |
      | Name              | <Case Name>         |
      | Description       | Description         |
      | Type/Sub-Type     | <Type/Sub-Type>     |
      | Organization Unit | Nordea Bank Denmark |
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User             | Case Name             | Type/Sub-Type             |
      | AML Investigator | AML Investigator Case | AML - Suspicious Activity |

  @EBE000320-1630
    Examples:
      | User                            | Case Name                          | Type/Sub-Type |
      | TSS L1 Investigator             | TSS L1 Investigator Case           | WLM           |
      | TSS L1 Trainee                  | TSS L1 Trainee Case                | WLM           |
      | TSS L2 Investigator             | TSS L2 Investigator Case           | WLM           |
      | TSS L2 Trainee                  | TSS L2 Trainee Case                | WLM           |
      | [TSS L3 Sanctions Investigator] | TSS L3 Sanctions Investigator Case | WLM           |
      | TSS L3 Fraud Investigator       | TSS L3 Fraud Investigator Case     | WLM           |
      | [TSS L3 Sanctions Trainee]      | TSS L3 Sanctions Trainee Case      | WLM           |
      | TSS L3 Fraud Trainee            | TSS L3 Fraud Trainee Case          | WLM           |

  @EBE000320-1652
    Examples:
      | User                                      | Case Name                                    | Type/Sub-Type |
      | [TSS L1 Investigator DK group]            | TSS L1 Investigator Case                     | WLM           |
      | [TSS L1 Trainee DK group]                 | TSS L1 Trainee DK group Case                 | WLM           |
      | [TSS L2 Investigator DK group]            | TSS L2 Investigator DK Case                  | WLM           |
      | [TSS L2 Trainee DK group]                 | TSS L2 Trainee DK Case                       | WLM           |
      | [Sanctions Response Unit Investigator DK] | Sanctions Response Unit Investigator DK Case | WLM           |
      | [Fraud Investigations Investigator DK]    | Fraud Response Unit Investigator DK Case     | WLM           |
      | [TSS L3 Sanction Trainee DK group]        | TSS L3 Sanction Trainee DK Case              | WLM           |
      | [TSS L3 Fraud Trainee DK group]           | TSS L3 Fraud Trainee DK Case                 | WLM           |
      | [International Units Investigator GB]     | International Units Investigator GB Case     | WLM           |
      | [International Units Investigator CN]     | International Units Investigator CN Case     | WLM           |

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
      | TSS L1 Investigator             | WLM,Sanctions & PEP,Filtering Transactions |
      | TSS L1 Trainee                  | WLM,Sanctions & PEP,Filtering Transactions |
      | TSS L2 Investigator             | WLM,Sanctions & PEP,Filtering Transactions |
      | TSS L2 Trainee                  | WLM,Sanctions & PEP,Filtering Transactions |
      | TSS L3 Fraud Investigator       | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Sanctions Investigator] | WLM,Sanctions & PEP,Filtering Transactions |
      | TSS L3 Fraud Trainee            | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Sanctions Trainee]      | WLM,Sanctions & PEP,Filtering Transactions |

  @EBE000320-1652
    Examples:
      | User                         | Options                                    |
      | [TSSL1Investigator]          | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSSL1Trainee]               | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSSL2Investigator]          | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSSL2Trainee]               | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSSL3FraudInvestigator]     | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSSL3SanctionsInvestigator] | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSSL3FraudTrainee]          | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSSL3SanctionsTrainee]      | WLM,Sanctions & PEP,Filtering Transactions |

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
      | User                                      | Options             |
      | [TSS L1 Investigator DK group]            | Nordea Bank Denmark |
      | [TSS L1 Trainee DK group]                 | Nordea Bank Denmark |
      | [TSS L2 Investigator DK group]            | Nordea Bank Denmark |
      | [TSS L2 Trainee DK group]                 | Nordea Bank Denmark |
      | [Sanctions Response Unit Investigator DK] | Nordea Bank Denmark |
      | [Fraud Investigations Investigator DK]    | Nordea Bank Denmark |
      | [TSS L3 Sanctions Trainee DK group]       | Nordea Bank Denmark |
      | [TSS L3 Fraud Trainee DK group]           | Nordea Bank Denmark |
      | [International Units Investigator GB]     | Nordea Bank Denmark |
      | [International Units Investigator CN]     | Nordea Bank Denmark |
