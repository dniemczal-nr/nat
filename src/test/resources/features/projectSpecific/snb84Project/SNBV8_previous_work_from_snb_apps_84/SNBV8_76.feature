#mvn clean verify -Dcucumber.filter.tags=@SNBV8_76 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_76

Feature: SNBV8-76 - Rename existing workflow statuses

  Background:
    Given I open NetReveal Environment

    @SNBV8_76_a
  Scenario Outline: CONF - Rename existing workflow statuses - check on Alert search screen

    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
    Then I see following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME |
      | Close Requested | STATUS_ID           |
      | Match Requested | STATUS_ID           |
    And I do not see value: "Referred" in dropdown field: "STATUS_ID"
    And I do not see value: "Suspected" in dropdown field: "STATUS_ID"
    And I enter value: "Close Requested" to filter field: "Status"
    And I enter value: "Match Requested" to filter field: "Status"
    When I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I click button with label: "Search"
    Then I see following values in dropdown field
      | VALUE   | DROPDOWN FIELD NAME |
      | Closed  | STATUS_ID           |
      | Matched | STATUS_ID           |
    And I do not see value: "Confirmed" in dropdown field: "STATUS_ID"
    And I do not see value: "Disproved" in dropdown field: "STATUS_ID"
    And I enter value: "Matched" to filter field: "Status"
    And I enter value: "Closed" to filter field: "Status"

    Examples:
      | user1             |
      | sanctinvestigator |

  @SNBV8_76_b
  Scenario Outline: CONF - Rename existing workflow statuses - workflow check
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Assignment Status | Unassigned     |
      | Source            | <source>       |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Type/Sub-Type     | Operations WLM |
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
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
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Investigator*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    When I log into NetReveal as "<user3>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Request to Match"
    And I search and select for "SNB Sanctions Super*" user in "Sanctions Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    When I log into NetReveal as "<user4>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Match"
    And I click button with label: "Confirm"
    And I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I select key action type: "Reopen"
    And I search and select for "SNB Sanctions Investigator*" user in "Sanctions Investigation Group" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    When I log into NetReveal as "<user3>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Request to Close"
    And I search and select for "SNB Sanctions Super*" user in "Sanctions Supervisory Group" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    When I log into NetReveal as "<user4>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I click button with label: "Close"
    And I click radio button with label: "Stay on this alert"
    And I click element by id: "SNB_WLM_OutcomeActionFromAllMatchesWLM_SaveOutcomeActionFromAllMatches5"
    And I click button with label: "Confirm"
    Then I assert that Alert status is "Closed"

    Examples:
      | user1           | user2         | user3             | user4           | source        |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Real Time     |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Single Lookup |