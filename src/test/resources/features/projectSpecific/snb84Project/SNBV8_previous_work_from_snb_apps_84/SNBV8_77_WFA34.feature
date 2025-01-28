#mvn clean verify -Dcucumber.filter.tags=@SNBV8_77_34 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_77
@SNBV8_77_34

Feature: SNBV8-77 - SNB Workflow Actions - Escalate to Sanctions (Match Requested) and Ops Investigation Required (Match Requested)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: SNB Workflow Actions - Escalate to Sanctions (Match Requested)
    And I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am clearing search criteria on All Alerts Page
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Operations WLM" from dropdown list with name: "DOMAIN_ID"
    When I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Operations WLM" to filter field: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Ops Investigator Test User"
    And I enter value: "Assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    And I click button with label: "Save"
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    And I select key action type: "Request to Close"
    And I enter value: "Assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    And I click button with label: "Save"
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I enter value: "SNB*" to text field with Id: "SNB_EIM_WLM_searchEIMUser_Common__EIM_searchEIMUser_userName_Common"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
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
    When I click button with label: "Close Without Exclusion"
    And I enter value: "Assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    And I click button with label: "Save"
    And I select value: "Sanctions Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Supervisor Test User"
    And I enter value: "Assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    And I click button with label: "Save"
    And I logout
    And I log into NetReveal as "<user3>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click button with label: "Select View"
    When I click on link with text: "Watch List Manager"
    And I wait here for: "3" seconds
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    Then I assert that Alert status is "New"
    And I logout

    Examples:
      | user1           | user2         | Source        | user3           |
      | opsinvestigator | opssupervisor | Real Time     | sanctsupervisor |
      | opsinvestigator | opssupervisor | Single Lookup | sanctsupervisor |

    @SNBV8_77_34a
    Scenario Outline: SNB Workflow Actions - Investigation Required (Match Requested)
    And I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am clearing search criteria on All Alerts Page
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Operations WLM" from dropdown list with name: "DOMAIN_ID"
    When I select value: "<Source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I enter value: "Operations WLM" to filter field: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Ops Investigator Test User"
    And I enter value: "Assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    And I click button with label: "Save"
    And I hove over Key Actions button
    And I wait here for: "3" seconds
    And I select key action type: "Request to Match"
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I enter value: "SNB*" to text field with Id: "SNB_EIM_WLM_searchEIMUser_Common__EIM_searchEIMUser_userName_Common"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Operations Supervisor Test User"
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
    When I click button with label: "Investigation Required"
    And I enter value: "Assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "New"
    And I logout

    Examples:
      | user1           | user2         | Source        |
      | opsinvestigator | opssupervisor | Real Time     |
      | opsinvestigator | opssupervisor | Single Lookup |
