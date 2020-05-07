#mvn clean verify -Dtags="@4" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@4
@Alerts
@ManualAlert
@Screens
@EIM

Feature: 4 Manually create an alert

  Background:
    Given I open NetReveal Environment

  @4-1
  @NetReveal
  @P1
  @AML
  @AMLSuspActivity
  Scenario: 4-1 Manually create an AML - Suspicious Activity alert
    When I log into NetReveal as "amlinvestigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    Then I see multiple Organization Unit on Create Alert screen:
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
    Then I see successfully created Manual Alert with alert ID, status and description
    And I am on Main Menu
    And I log out

  @4-2
  @ignore
  @NetRevealSanity
  @Positive
  @OpenJDK
  @CreateAlert
  @Functional
  @NetReveal
  @P2
  Scenario: Verify possibility of manually creating an alert in EIM from My Alerts 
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
    And I note down opened alertID
    And I go to EIM: screen by clicking on "Link to Existing Case" button
    And I search for cases with following data on Eim Search Cases screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
      | Case Name     | %[%                    |
    And I select first case and save it's identifier on Eim Search Cases screen
    And I get case name by case identifier from Database
    And I add comment in Action Comment Section and click Save button
    Then I can see selected case name on Manual Alert Details screen
    And I see alert in status "Linked" on Alert Details screen
    And I am on Main Menu
    And I log out
