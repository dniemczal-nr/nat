#mvn clean verify -Dcucumber.filter.tags="@setCDDStatuses" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@SetAlertsStatuses
@SetCDDAlertsStatuses

Feature: Workflow Actions to move CDD alerts into required status in QA

  Background:
    Given I open NetReveal Environment

  @AlertUnderInvestigation
  Scenario Outline: Switching CDD Alert from Status "New" to "Under Investigation"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I enter value: "08/08/2010" to text field: "CREATION_TIMESTAMP_FROM"
    And I select value: "<Sub-type>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I enter value: "System%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Under Investigation" on Alert Details Page

    Examples:
      | Sub-type  |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |

  @AlertRecommendToReject
  Scenario Outline: Switching CDD Alert from Status "Under Investigation" to "Recommend to Reject"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I enter value: "08/08/2010" to text field: "CREATION_TIMESTAMP_FROM"
    And I filter results by "Status" column with "Under Investigation" value
    And I select value: "<Sub-type>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Recommend to Reject"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Recommend to Reject" on Alert Details Page

    Examples:
      | Sub-type  |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |

  @RecommendToAccept
  Scenario Outline: Switching CDD Alert from Status "Under Investigation" to "Recommend to Accept"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I enter value: "08/08/2010" to text field: "CREATION_TIMESTAMP_FROM"
    And I filter results by "Status" column with "Under Investigation" value
    And I select value: "<Sub-type>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Recommend to Accept"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Recommend to Accept" on Alert Details Page

    Examples:
      | Sub-type  |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |

  @AlertClosedRejected
  Scenario Outline: Switching CDD Alert from Status "Recommend to Reject" to "Closed-Rejected"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I enter value: "08/08/2010" to text field: "CREATION_TIMESTAMP_FROM"
    And I filter results by "Status" column with "Recommend to Reject" value
    And I select value: "<Sub-type>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Close Reject"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Closed - Rejected" on Alert Details Page

    Examples:
      | Sub-type  |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |

  @AlertLinkedClosed
  Scenario Outline: Switching CDD Alert from Status "Closed-Rejected" to "Linked"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I enter value: "08/08/2010" to text field: "CREATION_TIMESTAMP_FROM"
    And I filter results by "Status" column with "Closed - Rejected" value
    And I select value: "<Sub-type>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Link to New Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I enter unique value including: "Test" to text field: "CASE_NAME"
    And I enter value: "Test" to text field: "CASE_NAME"
    And I enter value: "Test" to text field: "CASE_DESCRIPTION"
    And I click button with label: "Continue"
    And I wait here for: "2" seconds
    And I enter value: "08/08/2030" to text field: "DUE_DATE"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Linked" on Alert Details Page

    Examples:
      | Sub-type  |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |