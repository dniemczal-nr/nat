#mvn clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=
#snb_dev2 -Dcucumber.filter.tags=@SNBv8_GeneratingAlertsWithStatusClosed

@SNBv8_GeneratingAlertsWithStatusClosed

Feature: Generating alerts with status Closed

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Prepare alert with status: Closed for "<type>"
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Type/Sub-Type     | <type>     |
      | Date From         | 01/05/2025 |
      | Active/Inactive   | Active     |
      | Status            | New        |
      | Assignment Status | Unassigned |
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Close" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Close Requested" on Alert Details Page
    And I logout
  
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    Then I select the first available alert on All Alerts Page

    When I select all checkboxes in All Matches tab on Alert Details Page
    And I click button with label: "Close"
    And I select value: "Other" from dropdown list with name: "REASON_OUTCOME_ID_MASS"
    And I enter value: "Test" to text field with Id: "SNB_WLM_OutcomeActionFromAllMatches__WLM_Outcome_CommentMass"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save" in popup
    And I wait here for: "3" seconds
    And I click button with label: "Confirm"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is exactly "Closed" on Alert Details Page

    Examples:
      | user1            | user2           | username1                  | group1                       | type           |
      | ssuinvestigator  | ssusupervisor   | SSU Supervisor*            | SSU Supervisory Group        | SSU WLM        |
      | samainvestigator | samasupervisor  | SNB SAMA Supervisor*       | SAMA Supervisory Group       | SAMA WLM       |
      | ssuinvestigator  | ssusupervisor   | SSU Supervisor*            | SSU Supervisory Group        | SSU WLM        |
      | samainvestigator | samasupervisor  | SNB SAMA Supervisor*       | SAMA Supervisory Group       | SAMA WLM       |
      | ssuinvestigator  | ssusupervisor   | SSU Supervisor*            | SSU Supervisory Group        | SSU WLM        |
      | samainvestigator | samasupervisor  | SNB SAMA Supervisor*       | SAMA Supervisory Group       | SAMA WLM       |

  Scenario Outline: Prepare alert with status: Closed for "<type>"
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Type/Sub-Type     | <type>     |
      | Date From         | 01/05/2025 |
      | Active/Inactive   | Active     |
      | Status            | New        |
      | Assignment Status | Unassigned |
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Close" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Close Requested" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I select the first available alert on All Alerts Page
    And I select key action "Escalate To Sanctions" on Alert Details Page
    And I click button with label: "Confirm"
    And I search and select for "<assignedToUser2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I logout

    When I log into NetReveal as "<user3>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Request to Close" on Alert Details Page
    And I search and select for "<assignedToUser3>" user in "<group3>" group on the Search EIM User Page Supervisor Only
    Then I add and save comment on the Reason and Comment page
    And I logout

    When I log into NetReveal as "<user4>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I click button with label: "Close"
    And I select value: "Other" from dropdown list with name: "REASON_OUTCOME_ID_MASS"
    And I enter value: "Test" to text field with Id: "SNB_WLM_OutcomeActionFromAllMatches__WLM_Outcome_CommentMass"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save" in popup
    And I wait here for: "3" seconds
    And I click button with label: "Confirm"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is exactly "Closed" on Alert Details Page

    Examples:
      | user1            | user2           | user3             | user4           | username1                  | group1                       | assignedToUser2             | username2          | group2                        | username3                 | assignedToUser3           | group3                     | type           |
      | opsinvestigator  | opssupervisor   | sanctinvestigator | sanctsupervisor | SNB Operations Supervisor* | Operations Supervisory Group | SNB Sanctions Investigator* | SNB Sanctions Inv* | Sanctions Investigation Group | SNB Sanctions Supervisor* | SNB Sanctions Supervisor* | Sanctions Supervisory Group | Operations WLM |
      | opsinvestigator  | opssupervisor   | sanctinvestigator | sanctsupervisor | SNB Operations Supervisor* | Operations Supervisory Group | SNB Sanctions Investigator* | SNB Sanctions Inv* | Sanctions Investigation Group | SNB Sanctions Supervisor* | SNB Sanctions Supervisor* | Sanctions Supervisory Group | Operations WLM |
      | opsinvestigator  | opssupervisor   | sanctinvestigator | sanctsupervisor | SNB Operations Supervisor* | Operations Supervisory Group | SNB Sanctions Investigator* | SNB Sanctions Inv* | Sanctions Investigation Group | SNB Sanctions Supervisor* | SNB Sanctions Supervisor* | Sanctions Supervisory Group | Operations WLM |
