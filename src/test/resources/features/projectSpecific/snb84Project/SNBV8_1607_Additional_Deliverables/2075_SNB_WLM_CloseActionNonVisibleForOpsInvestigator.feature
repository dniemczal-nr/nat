#mvn clean verify -Dcucumber.filter.tags=@SNBv8_2075_SNB_WLM_CloseActionNonVisibleForOpsInvestigator -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=

@SNBv8_1607_AdditionalDeliverables
@SNBv8_2075_SNB_WLM_CloseActionNonVisibleForOpsInvestigator

Feature: SNBV8-2075 - Non-accessible Close workflow actions should not be visible to Ops Investigator

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check for "<domain>" user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Type/Sub-Type     | <domain>   |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I wait here for: "1" seconds
    And I scroll screen down
    And I assign one of alerts to me on All Alerts screen
    And I select key action type: "Request to Close"
    And I search and select for "<select_user>" user in "<group>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I wait here for: "1" seconds
    And I do not see element with id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47SNB_WLM_OutcomeActionFromAllMatches15"
    And I do not see element with id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47SNB_WLM_OutcomeFromIndividualScore10"
    Then I logout
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | <domain>        |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Close Requested |
    And I wait here for: "1" seconds
    And I scroll screen down
    And I select the first not locked alert on All Alerts Page
    And I do not see element with id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47SNB_WLM_OutcomeActionFromAllMatches15"
    And I do not see element with id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47SNB_WLM_OutcomeFromIndividualScore10"

    Examples:
      | user            | domain         | select_user         | group                        | user2         |
      | opsinvestigator | Operations WLM | SNB Operations Sup* | Operations Supervisory Group | opssupervisor |

  Scenario Outline: Check for "<domain>" user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Type/Sub-Type     | <domain>   |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I wait here for: "1" seconds
    And I scroll screen down
    And I assign one of alerts to me on All Alerts screen
    And I select key action type: "Request to Close"
    And I search and select for "<select_user>" user in "<group>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I wait here for: "1" seconds
    And I do not see element with id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47SNB_WLM_OutcomeActionFromAllMatches15"
    And I do not see element with id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47SNB_WLM_OutcomeFromIndividualScore10"
    Then I logout
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | <domain>        |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Close Requested |
    And I wait here for: "1" seconds
    And I scroll screen down
    And I select the first not locked alert on All Alerts Page
    And I see element with id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47SNB_WLM_OutcomeActionFromAllMatches15"
    And I see element with id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47SNB_WLM_OutcomeFromIndividualScore10"

    Examples:
      | user             | domain   | select_user     | group                  | user2          |
      | samainvestigator | SAMA WLM | SNB SAMA Sup*   | SAMA Supervisory Group | samasupervisor |
      | ssuinvestigator  | SSU WLM  | SSU Supervisor* | SSU Supervisory Group  | ssusupervisor  |

  Scenario Outline: Check for "<domain>" user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I click button with label: "Clear"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | <domain>              |
      | Date From       | 01/05/2025            |
      | Assigned To     | SNB Sanctions Invest% |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I wait here for: "1" seconds
    And I scroll screen down
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Request to Close"
    And I search and select for "<select_user>" user in "<group>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I wait here for: "1" seconds
    And I do not see element with id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47SNB_WLM_OutcomeActionFromAllMatches15"
    And I do not see element with id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47SNB_WLM_OutcomeFromIndividualScore10"
    Then I logout
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | <domain>        |
      | Date From       | 01/05/2025      |
      | Active/Inactive | Active          |
      | Status          | Close Requested |
    And I wait here for: "1" seconds
    And I scroll screen down
    And I select the first not locked alert on All Alerts Page
    And I see element with id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47SNB_WLM_OutcomeActionFromAllMatches15"
    And I see element with id: "WLM_AlertKeyInformation_ScoreDetails_EimInt_v47SNB_WLM_OutcomeFromIndividualScore10"

    Examples:
      | user              | domain        | select_user          | group                       | user2           |
      | sanctinvestigator | Sanctions WLM | SNB Sanctions Super* | Sanctions Supervisory Group | sanctsupervisor |
