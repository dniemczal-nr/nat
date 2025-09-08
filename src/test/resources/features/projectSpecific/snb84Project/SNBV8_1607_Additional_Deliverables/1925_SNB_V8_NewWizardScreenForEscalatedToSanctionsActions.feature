#mvn clean verify -Dcucumber.filter.tags="@SNBV8-1925_SNB_V8_NewWizardScreenForEscalatedToSanctionsActions" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBv8_1607_AdditionalDeliverables
@SNBV8-1925_SNB_V8_NewWizardScreenForEscalatedToSanctionsActions

Feature: SNBV8-1774 - Enable Pop up when Ops Supervisor click on Escalated To Sanctions alert action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check new wizard screen Escalated To Sanctions from Match Requested
    When I log into NetReveal as "<user1>"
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
    And I scroll screen down
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Match"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Escalate To Sanctions"
    And I click button with label: "Cancel"
    Then I assert that Alert status is exactly "Match Requested" on Alert Details Page
    When I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."

    Examples:
      | user1           | user2         |
      | opsinvestigator | opssupervisor |

  Scenario Outline: Check new wizard screen Escalated To Sanctions from Close Requested
    When I log into NetReveal as "<user1>"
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
    And I scroll screen down
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Close"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Escalate To Sanctions"
    And I click button with label: "Cancel"
    Then I assert that Alert status is exactly "Close Requested" on Alert Details Page
    When I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."

    Examples:
      | user1           | user2         |
      | opsinvestigator | opssupervisor |