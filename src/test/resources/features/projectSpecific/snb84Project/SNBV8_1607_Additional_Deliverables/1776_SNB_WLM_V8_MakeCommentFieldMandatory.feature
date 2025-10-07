#mvn clean verify -Dcucumber.filter.tags=@SNBv8_1776_MakeCommentFieldMandatory -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=

@SNBv8_1607_AdditionalDeliverables
@SNBv8_1776_MakeCommentFieldMandatory

Feature: SNBV8-1776 - Make comment field mandatory

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Mandatory comment field test for Request to Match workflow action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I wait here for: "1" seconds
    And I assign one of alerts to me on All Alerts screen
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I select key action type: "Assign"
    And I search and select for "<username>" user in "<group>" group on the Search EIM User Page
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I select key action type: "Request to Match"
    And I search and select for "<username_sup>" user in "<group_sup>" group on the Search EIM User Page Supervisor Only
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    And I see success containing message: "CFG-20009 - Workflow action completed."
    Then I logout

    Examples:
      | user            | username        | group                          | username_sup          | group_sup                    |
      | opsinvestigator | SNB Ops Invest* | Operations Investigation Group | SNB Operations Super* | Operations Supervisory Group |

  Scenario Outline: Mandatory comment field test for Request to Close workflow action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I wait here for: "1" seconds
    And I assign one of alerts to me on All Alerts screen
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I select key action type: "Request to Close"
    And I search and select for "<username_sup>" user in "<group_sup>" group on the Search EIM User Page Supervisor Only
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    And I see success containing message: "CFG-20009 - Workflow action completed."
    Then I logout

    Examples:
      | user            | username_sup          | group_sup                    |
      | opsinvestigator | SNB Operations Super* | Operations Supervisory Group |

  Scenario Outline: Mandatory comment field test for Request Info workflow action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I wait here for: "1" seconds
    And I assign one of alerts to me on All Alerts screen
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I select key action type: "Request Info"
    And I search and select for "<username>" user in "<group>" group on the Search EIM User Page Investigator Only
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I select key action type: "Info Received"
    And I search and select for "<username>" user in "<group>" group on the Search EIM User Page Investigator Only
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    And I see success containing message: "CFG-20009 - Workflow action completed."
    Then I logout

    Examples:
      | user            | username        | group                          |
      | opsinvestigator | SNB Ops Invest* | Operations Investigation Group |

  Scenario Outline: Alerts preparation for Ops Supervisor user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Assignment Status | Unassigned     |
      | Type/Sub-Type     | Operations WLM |
      | Active/Inactive   | Active         |
      | Status            | New            |
    And I wait here for: "1" seconds
    And I assign one of alerts to me on All Alerts screen
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I select key action type: "Request to Match"
    And I search and select for "<username_sup>" user in "<group_sup>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait here for: "1" seconds
    And I assign one of alerts to me on All Alerts screen
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I select key action type: "Request to Match"
    And I search and select for "<username_sup>" user in "<group_sup>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait here for: "1" seconds
    And I assign one of alerts to me on All Alerts screen
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I select key action type: "Request to Close"
    And I search and select for "<username_sup>" user in "<group_sup>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  | username_sup          | group_sup                    |
      #| admin | SNB Operations Super* | Operations Supervisory Group |
      | opsinvestigator | SNB Operations Super* | Operations Supervisory Group |


  Scenario Outline: Mandatory comment field test for workflow actions from alert status 'Match Requested'
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                               |
      | Date From       | 01/05/2025                          |
      | Assigned To     | SNB Operations Supervisor Test User |
      | Active/Inactive | Active                              |
      | Status          | Match Requested                     |
    And I wait here for: "1" seconds
    And I select the first not locked alert on All Alerts Page without reset results
    And I select key action type: "Assign"
    And I search and select for "<username>" user in "<group>" group on the Search EIM User Page
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait here for: "1" seconds
    And I select the first not locked alert on All Alerts Page without reset results
    And I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "<username_sanc>" user in "<group_sanc>" group on the Search EIM User Page
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I select the first not locked alert on All Alerts Page without reset results
    And I hove over Key Actions button
    And I select key action type: "Investigation Required"
    And I search and select for "<username>" user in "<group>" group on the Search EIM User Page Investigator Only
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user          | username        | group                          | username_sanc         | group_sanc                    |
      | opssupervisor | SNB Ops Invest* | Operations Investigation Group | SNB Sanctions Invest* | Sanctions Investigation Group |

    Scenario Outline: Mandatory comment field test for workflow actions from alert status 'Close Requested'
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                               |
      | Date From       | 01/05/2025                          |
      | Assigned To     | SNB Operations Supervisor Test User |
      | Active/Inactive | Active                              |
      | Status          | Close Requested                     |
    And I wait here for: "1" seconds
    And I select the first not locked alert on All Alerts Page without reset results
    And I select key action type: "Assign"
    And I search and select for "<username>" user in "<group>" group on the Search EIM User Page
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait here for: "1" seconds
    And I select the first not locked alert on All Alerts Page without reset results
    And I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "<username_sanc>" user in "<group_sanc>" group on the Search EIM User Page
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I select the first not locked alert on All Alerts Page without reset results
    And I select key action type: "Close Without Exclusion"
    And I click button with label: "Confirm"
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I wait here for: "1" seconds
    And I select the first not locked alert on All Alerts Page without reset results
    And I hove over Key Actions button
    And I select key action type: "Investigation Required"
    And I search and select for "<username>" user in "<group>" group on the Search EIM User Page Investigator Only
    And I click button with label: "Save"
    Then I see warning containing message: "SNBMSG003 - A comment must be provided for Operations users"
    When I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user          | username        | group                          | username_sanc         | group_sanc                    |
      | opssupervisor | SNB Ops Invest* | Operations Investigation Group | SNB Sanctions Invest* | Sanctions Investigation Group |
