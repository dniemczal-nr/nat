#mvn clean verify -Dtags="@WFA_SINGLE" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
#@BP @Positive_Scenario @JIRA-VSAML-506 @Visa_Regression

Feature: Verify availability of custom Organization Units

  Background:
    Given I open NetReveal Environment

  Scenario: Validate the availability of "Group" Organization Units
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value |
      | Organization Unit | Group |
    Then I should see only alerts of type "Group" orgUnit on All Alerts Page

  Scenario: Validate the availability of "Shared" Organization Units
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value  |
      | Organization Unit | Shared |
    Then I should see only alerts of type "Shared" orgUnit on All Alerts Page

  @BP @Positive_Scenario @JIRA-VSAML-506 @Visa_Regression
  Scenario: Validate the availability of "B2BC" Organization Units
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value |
      | Organization Unit | B2BC  |
    Then I should see only alerts of type "B2BC" orgUnit on All Alerts Page

  Scenario: Validate the availability of "VPL" Organization Units
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value |
      | Organization Unit | VPL   |
    Then I should see only alerts of type "VPL" orgUnit on All Alerts Page

  Scenario: Validate the availability of "CC" Organization Units
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value |
      | Organization Unit | CC    |
    Then I should see only alerts of type "CC" orgUnit on All Alerts Page