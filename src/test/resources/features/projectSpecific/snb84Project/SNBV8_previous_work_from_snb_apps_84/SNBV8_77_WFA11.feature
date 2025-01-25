#mvn clean verify -Dcucumber.filter.tags=@SNBV8_77_WFA11 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_77
@SNBV8_77_WFA11

Feature: SNBV8-77 - SNB Workflow Actions - Feedback Received

  Background:
    Given I open NetReveal Environment

  Scenario Outline: SNB Workflow Actions - Reopen (from Reported)
    And I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am clearing search criteria on All Alerts Page
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Sanctions WLM" from dropdown list with name: "DOMAIN_ID"
    When I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test User"
    And I enter value: "Assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    And I click button with label: "Save"
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    And I select key action type: "Request to Match"
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I enter value: "SNB*" to text field with Id: "SNB_EIM_WLM_searchEIMUser_Common__EIM_searchEIMUser_userName_Common"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Supervisor Test User"
    And I enter value: "Assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    And I click button with label: "Save"
    And I am getting Alert ID from main content on Alert Details Page
    And I logout
    And I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    And I wait here for: "3" seconds
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    When I click button with label: "Report"
    And I enter value: "test" to text field with Id: "WLM__ReasonCommentFlags__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Feedback Received"
    And I enter value: "test" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Matched"

    Examples:
      | user1             | user2           | Source        |
      | sanctinvestigator | sanctsupervisor | Real Time     |
      | sanctinvestigator | sanctsupervisor | Single Lookup |
