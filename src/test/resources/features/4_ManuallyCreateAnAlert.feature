#mvn clean verify -Dtags="@4" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@4

Feature: 4 Manually create an alert

  Background:
    Given I open NetReveal Environment

  @4-2
    @Sanity
    @Sanity4-2
    @AML
    @EIM
    @Alerts
    @ManualAlert
    @BasePlat
    @Positive
    @EBE000320-978
    @Sanity94
    @Sanity95
    @Sanity95_AML
  Scenario Outline: 4-2 Verify possibility of manually creating an alert in EIM from My Alerts and linking it to an existing case
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    When I provide and submit following values on Create Alert screen:
      | field             | value               |
      | Description       | [AUTOTEST] Testing  |
      | Type/Sub-Type     | <Type/Sub-Type>     |
      | Organization Unit | Nordea Bank Denmark |
      | Alert Reason      | Money Laundering    |
      | Score             | 120                 |
    And I note down opened alertID on Alert Details screen
    And I go to EIM: screen by clicking on "Link to Existing Case" button on Alert Details screen
    And I search for cases with following data on Eim Search Cases screen:
      | field         | value           |
      | Type/Sub-Type | <Type/Sub-Type> |
    And I select first case and save it's identifier on Eim Search Cases screen
    And I get case name by case identifier from Database
    And I add comment in Action Comment Section and click Save button
    Then I assert that I can see selected case name on Manual Alert Details screen
    And I assert that I see alert in status "Linked" on Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Type/Sub-Type             |
      | AML - Suspicious Activity |
      | AML - Capital Markets     |
      | AML - Trade Finance       |
      | AML                       |