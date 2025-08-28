#mvn clean verify -Dcucumber.filter.tags=@SNBv8_1637_SNB_WLM__uCloseWithoutExclusion -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=

@SNBv8_1607_AdditionalDeliverables
@SNBv8_1637_OperationsSupervisorPermissions
@SNBv8_1637_SNB_WLM__uCloseWithoutExclusion

Feature: SNBV8-1637 - Check if Operation Supervisor is able to perform workflow action SNB_WLM__uCloseWithoutExclusion

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Prepare alert with status: Closed Requested
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Type/Sub-Type     | Operations WLM |
      | Date From         | 01/05/2025     |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Assignment Status | Unassigned     |
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Close" on Alert Details Page
    And I search and select for "<assignedToUsername>" user in "<group>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Close Requested" on Alert Details Page

    Examples:
      | user            | assignedToUsername         | group                        |
      | opsinvestigator | SNB Operations Supervisor* | Operations Supervisory Group |

  Scenario Outline: Perform Close without Exclusion action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I select the first available alert on All Alerts Page
    And I select key action "Close Without Exclusion" on Alert Details Page
    And I click button with label: "Confirm"
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Closed" on Alert Details Page

    Examples:
      | user          |
      | opssupervisor |
