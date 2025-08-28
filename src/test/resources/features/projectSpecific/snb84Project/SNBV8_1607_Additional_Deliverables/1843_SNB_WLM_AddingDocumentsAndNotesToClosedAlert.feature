#mvn clean verify -Dcucumber.filter.tags=@SNBv8_1843_SNB_WLM_AddingDocumentsAndNotesToClosedAlert -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=

@SNBv8_1607_AdditionalDeliverables
@SNBv8_1843_SNB_WLM_AddingDocumentsAndNotesToClosedAlert

Feature: SNBV8-2075 - Non-accessible Close workflow actions should not be visible to Ops Investigator

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check for "<domain>" domain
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
    And I hove over Key Actions button
    And I select key action type: "Request to Close"
    And I search and select for "<select_user>" user in "<group>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I wait here for: "2" seconds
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
    And I click element by id: "WLM_ArchivedDocuments_New_EimInt_v47tab"
    And I click button with label: "Add Document"
    And I attach document with name "test.doc" on Alert Details Page
    And I click element by id: "WLM_AlertNotes_EimInt_v47tab"
    Then I add a note on Alert Details Page

    Examples:
      | user             | domain         | select_user         | group                        | user2          |
      #| opsinvestigator  | Operations WLM | SNB Operations Sup* | Operations Supervisory Group | opssupervisor  |
      #| samainvestigator | SAMA WLM       | SNB SAMA Sup*       | SAMA Supervisory Group       | samasupervisor |
      #| ssuinvestigator  | SSU WLM        | SSU Supervisor*     | SSU Supervisory Group        | ssusupervisor  |

  Scenario Outline: Check for Sanction domain
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Type/Sub-Type     | <domain>   |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I wait here for: "1" seconds
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Match" on Alert Details Page
    And I search and select for "<select_user>" user in "<group>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select first not locked Alert checkbox on All Alerts Page
    And I assign alert to user "SNB Operations Supervisor*" from user group "Operations Supervisory Group" using Mass Action Assign on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Escalate To Sanctions" on Alert Details Page
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Investigator*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I logout

    #And I wait here for: "2" seconds
    #And I select key action "Escalate To Sanctions" on Alert Details Page
    #And I search and select for "<select_user>" user in "<group2>" group on the Search EIM User Page
    #And I add and save comment on the Reason and Comment page
    #And I am clearing search criteria on All Alerts Page
    #And I am providing and submitting a search criteria on All Alerts:
    #  | field             | value      |
    #  | Date From         | 01/05/2025 |
    #  | Assignment Status | Assigned   |
    #And I scroll screen down
    #And I am searching for an alert with a remembered id on All Alerts Page
    #And I select the first available alert on All Alerts Page
    #And I hove over Key Actions button
    #And I select key action type: "Request to Close"
    #And I search and select for "<select_user>" user in "<group3>" group on the Search EIM User Page Supervisor Only
    #And I add and save comment on the Reason and Comment page
    #And I select key action type: "Close Without Exclusion"
    #And I add and save comment on the Reason and Comment page
    #And I wait here for: "1" seconds
    #Then I logout

    When I log into NetReveal as "<sanct_user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      #| Type/Sub-Type   | <domain2>  |
      | Date From       | 01/05/2025 |
      | Assignment Status | Assigned   |
      #| Active/Inactive | Inactive   |
      #| Status          | Closed     |
    And I wait here for: "1" seconds
    #And I filter results by "Type/Sub-Type" column with "<domain2>" value
    And I scroll screen down
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first available alert on All Alerts Page
    #And I select the first not locked alert on All Alerts Page
    And I click element by id: "WLM_ArchivedDocuments_New_EimInt_v47tab"
    And I click button with label: "Add Document"
    And I attach document with name "test.doc" on Alert Details Page
    And I click element by id: "WLM_AlertNotes_EimInt_v47tab"
    Then I add a note on Alert Details Page

    Examples:
      | user1  | user2 | domain         | select_user | group                        | group2                        | group3                      | sanct_user      | domain2       |
      #| admin | Operations WLM | System User | Operations Supervisory Group | Sanctions Investigation Group | Sanctions Supervisory Group | sanctsupervisor | Sanctions WLM |
      | opsinvestigator | opssupervisor | Operations WLM | SNB Operations Super* | Operations Supervisory Group | Sanctions Investigation Group | Sanctions Supervisory Group | sanctsupervisor | Sanctions WLM |
