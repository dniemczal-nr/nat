#mvn clean verify -Dcucumber.filter.tags="@IspOdd" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@AbSanity
@AbWorkflow
@07AbSanity

Feature: 07 ODD Workflow Sanity

  Background:
    Given I open NetReveal Environment
    And I wait for alerts to be generated for customers with id containing: "WRKFLW"

  Scenario: CDD - 003 - User can perform key action Close accept
    When I log into NetReveal as "odd_aml_fx_user"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I wait here for: "10" seconds
    When I am providing and submitting a search criteria on All Alerts:
      | field                  | value               |
      | Alert ID               | C%                  |
      | Active/Inactive        | Active              |
      | Status                 | Recommend to Accept |
      | Type/Sub-Type          | CDD - ODD           |
      | Customer Source Ref Id | WRKFLW%             |
    And I select the first available alert on All Alerts Page
    And I select key action "Close Accept" on CDD Alert Details Page
    And I add and save comment and additional comment on the Reason and Comment page staying on the current Alert
    And I assert that Workflow completion success message is visible on Alert Details Page