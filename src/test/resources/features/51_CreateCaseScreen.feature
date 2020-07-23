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
    And I provide and submit the following values in the first step on the Create Case screen:
      | field             | value               |
      | Name              | [AUTOTEST] Testing  |
      | Description       | [AUTOTEST] Testing  |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Denmark |
    Then I assert that I see a message that I cannot create a case because of missing permissions
    And I am on Main Menu
    And I log out

  @EBE000320-1923
    Examples:
      | User Role             |
      | AML Supervisor        |

  @EBE000320-1922
    Examples:
      | User Role             |
      | Group CRO Role        |
#      | AML Read-Only         |
#      | AML Quality Assurance |

  @ignore
  @51-3
  @P2
  @AML
  @Permissions
  @Functional
  @Negative
  @EBE000320-1036
  Scenario Outline: 51-3 User logged with <User Role> can manually create case
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value                     |
      | Name              | AmlInvCreateCase          |
      | Description       | AmlInvCreateCase          |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Denmark       |
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    Examples:
      | User Role        |
      | AML Investigator |