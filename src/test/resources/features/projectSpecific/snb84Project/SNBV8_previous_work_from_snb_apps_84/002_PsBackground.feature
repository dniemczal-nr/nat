#mvn clean verify -Dcucumber.filter.tags="@SNBV8_sanctionswlm" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_workflowactions
@SNBV8_sanctionswlm

Feature: SNB Workflow Actions - Sanctions WLM

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Escalate To Sanctions - WLMView
    When I log into NetReveal as "opsinvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Ops Investigator Test User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I hove over Key Actions button
    And I click button with label: "Request to Match"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I logout
    And I log into NetReveal as "opssupervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Match Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Operations Supervisor Test User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    When I click button with label: "Escalate To Sanctions"
    And I enter value: "snb *" to text field: "USER_NAME"
    And I select value: "Sanctions Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "Select User: SNB Sanctions Investigator Test Users"
    When I enter value: "Test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"

    Examples:
      | domain         | source        |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Single Lookup |
      | Operations WLM | Single Lookup |
      | Operations WLM | Real Time     |
      | Operations WLM | Real Time     |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
      | Operations WLM | Batch         |
