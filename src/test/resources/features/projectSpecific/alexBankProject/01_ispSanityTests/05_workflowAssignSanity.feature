#mvn clean verify -Dcucumber.filter.tags="@05AssignSanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@AlexBankSanity
@AlexBankWorkflow
@05AbSanity
@AbTest1

Feature: 05 ODD Workflow Sanity

  Background:
    Given I open NetReveal Environment
    And I wait for alerts to be generated for customers with id containing: "WRKFLW"

  Scenario: CDD - 001 - User can perform key action assign
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                  | value     |
      | Alert ID               | C%        |
      | Active/Inactive        | Active    |
      | Status                 | New       |
      | Type/Sub-Type          | CDD - ODD |
      | Customer Source Ref Id | WRKFLW%   |
    And I wait here for: "15" seconds
    And I click on Assign To Me link on the All Alerts Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
