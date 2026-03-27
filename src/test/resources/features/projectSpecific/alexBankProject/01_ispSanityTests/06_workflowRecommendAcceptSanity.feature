#mvn clean verify -Dcucumber.filter.tags="@IspOdd" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@AbSanity
@AbWorkflow
@06AbSanity

Feature: 06 ODD Workflow Sanity

  Background:
    Given I open NetReveal Environment
    And I wait for alerts to be generated for customers with id containing: "WRKFLW"

  Scenario: CDD - 002 - User can perform key action Recommend to accept
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I wait here for: "15" seconds
    When I am providing and submitting a search criteria on All Alerts:
      | field                  | value               |
      | Alert ID               | C%                  |
      | Active/Inactive        | Active              |
      | Status                 | Under Investigation |
      | Type/Sub-Type          | CDD - ODD           |
      | Customer Source Ref Id | WRKFLW%             |
    And I select the first available alert on All Alerts Page
    And I select key action "Recommend to Accept" on CDD Alert Details Page
    And I delete records from ENTITY_LOCKS table
    And I add and save comment and additional comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page