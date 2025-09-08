#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2186_SNB_V8_OpsInvestigatorReassignConstraints" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBv8_1607_AdditionalDeliverables
@SNBV8-2186_SNB_V8_OpsInvestigatorReassignConstraints

Feature: SNBV8-2173 - Operations Investigator group user should not be able to perform reassignment

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Re-assign action - check for Operation Investigator user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Assignment Status | Unassigned     |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Type/Sub-Type     | Operations WLM |
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I search and select for "<assignuser>" user in "<group>" group on the Search EIM User Page
    Then I add and save comment on the Reason and Comment page
    When I select key action type: "Assign"
    Then I see warning containing message: "SNBMSG005 - Operations Investigator Users are not able to Assign Alerts already assigned to Operations Supervisory Users"
    And I logout

    Examples:
      | user            | assignuser          | group                        |
      | opsinvestigator | SNB Operations Sup* | Operations Supervisory Group |

  Scenario Outline: Re-assign action - check for Operation Supervisor user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2025          |
      | Assigned To     | SNB Operations Sup* |
      | Assigned By     | SNB Ops Invest*     |
      | Active/Inactive | Active              |
      | Status          | New                 |
      | Type/Sub-Type   | Operations WLM      |
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I search and select for "<assignuser>" user in "<group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user          | assignuser      | group                          |
      | opssupervisor | SNB Ops Invest* | Operations Investigation Group |