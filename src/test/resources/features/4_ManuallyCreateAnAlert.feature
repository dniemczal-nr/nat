#mvn clean verify -Dtags="@4" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@4
@Alerts
@ManualAlert
@Screens
@EIM

Feature: 4 Manually create an alert

  Background:
    Given I open NetReveal Environment

  @ignore
  @4-1
  @NetReveal
  @P1
  @AML
  @AMLSuspActivity
  @EBE000320-1036
  Scenario: 4-1 Manually create an AML - Suspicious Activity alert
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    Then I assert that I see multiple Organization Unit on Create Alert screen:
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
    When I provide and submit following values on Create Alert screen:
      | field             | value                     |
      | Description       | [AUTOTEST] Testing        |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Shared                    |
      | Alert Reason      | Money Laundering          |
      | Score             | 1                         |
    Then I assert that I see successfully created Manual Alert with alert ID, status and description
    And I am on Main Menu
    And I log out

  @4-2
  @NetRevealSanity
  @Alerts
  @MyWork
  @MyAlerts
  @ManualAlert
  @Positive
  @OpenJDK
  @CreateAlert
  @Functional
  @NetReveal
  @P2
  @EBE000320-978
  Scenario: 4-2 Verify possibility of manually creating an alert in EIM from My Alerts and linking it to an existing case
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    When I provide and submit following values on Create Alert screen:
      | field             | value                     |
      | Description       | [AUTOTEST] Testing        |
      | Type/Sub-Type     | AML                       |
      | Organization Unit | Nordea Bank Denmark - CBB |
      | Alert Reason      | Money Laundering          |
      | Score             | 120                       |
    And I note down opened alertID on Alert Details screen
    And I go to EIM: screen by clicking on "Link to Existing Case" button on Alert Details screen
    And I search for cases with following data on Eim Search Cases screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    And I select first case and save it's identifier on Eim Search Cases screen
    And I get case name by case identifier from Database
    And I add comment in Action Comment Section and click Save button
    Then I assert that I can see selected case name on Manual Alert Details screen
    And I assert that I see alert in status "Linked" on Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @4-3
  @Positive
  @CreateAlert
  @Functional
  @NetReveal
  @P2
  @EBE000320-1520
  Scenario Outline: 4-3 Verify that for the <Type/Sub-Type> domain, all required alert sub-categories are available on the Create Alert screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I provide and submit the following values in the first step on the Create Alert screen:
      | field             | value               |
      | Description       | [AUTOTEST] Testing  |
      | Type/Sub-Type     | <Type/Sub-Type>     |
      | Organization Unit | Nordea Bank Denmark |
    And I select the "Cash" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Large cash deposit amount(s)    |
      | Large cash withdrawal amount(s) |
      | Large volume of cash deposits   |
      | Multiple cash deposits          |
      | Multiple cash withdrawals       |
      | Unusual foreign exchange        |
    When I select the "Cheque" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Large cheque transaction amount(s)      |
      | Large volume of cheque transactions     |
      | Multiple cheques from different sources |
    When I select the "Deposits" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Deposit(s) from high risk country |
      | Multiple Branches                 |
      | Unusually high deposit volume     |
      | Unusually high deposit amount(s)  |
      | Unusual safe deposit box activity |
    When I select the "Other" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Intended Use breach |
      | Tip off             |
    When I select the "Suspicious Presentation" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Branch distant from customer address         |
      | Customer reluctant to provide information    |
      | Identification concerns                      |
      | Incomplete/Inconsistent customer information |
      | Suspicious behaviour                         |
    And I am on Main Menu
    And I log out

    Examples:
      | Type/Sub-Type             |
      | AML                       |
      | AML - Suspicious Activity |

  @ignore
  @4-4
  @Positive
  @CreateAlert
  @OrganizationUnit
  @Functional
  @NetReveal
  @P2
  @EBE000320-1520
  Scenario: 4-4 Verify that all required Organization Units are available in the Organization Unit dropdown on the Create Alert screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    Then I assert that the following values are present in the Organization Unit dropdown on the Create Alert screen:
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
    When I provide and submit the following values in the first step on the Create Alert screen:
      | field             | value               |
      | Description       | [AUTOTEST] Testing  |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Denmark |
    Then I assert that the following values are present in the Organization Unit dropdown on the Create Alert screen:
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
  @4-5
  @negative
  Scenario Outline: 4-5 Logged user with <User Role> cannot manually create alert
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    Then I assert that I see a message that I cannot create an alert because of missing permissions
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
      | User Role             |
      | AML Supervisor        |
  @EBE000320-1036
  @EBE000320-1922
    Examples:
      | User Role             |
      | Group CRO Role        |