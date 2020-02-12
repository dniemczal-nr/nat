#mvn clean verify -Dtags="@ExternalAlertGeneration" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@BGL
@AlertDecoration
@ExternalAlertGeneration
@BGL
@WORKFLOWS

Feature: External Alerts - Batch Bridge

  Background:
    Given I open NetReveal Environment

  Scenario: External alerts
    When Prepare external alerts data file
    And I start generation of external alerts
    Then I wait for files to be processed
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I am on All Alerts Page and I search for proceeded External Alert
    And I am on Main Menu
    And I am logging out

  Scenario: External alerts - alert properties check
    When Prepare external alerts data file
    And I start generation of external alerts
    Then I wait for files to be processed
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I am on All Alerts Page and I search for proceeded External Alert
    And I assert that the alert properties are correct:
      | status        | Escalated            |
      | type/sub-type | UAR - Escalated BH   |
      | category      | Métiers              |
      | assigned to   | Tech L2 Investigator |
    And I am on Main Menu
    And I am logging out

  Scenario: External Alerts - visibility on New Escalated Alerts L2 Section
    And I find in database alert:
      | Assigned to                           | Tech L2 Investigator |
      | Org Unit                              | Commercial           |
      | Source                                | External             |
      | Status                                | Escalated            |
      | If user has made any actions on alert | No                   |
    When I log into NetReveal as "l2_investigator_commercial"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Visible |
    And I am on Main Menu
    And I am logging out