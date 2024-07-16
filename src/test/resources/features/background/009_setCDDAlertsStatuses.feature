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
    Then I assert that I am on the "Generic" screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value               |
      | Created Between/From | 01/01/2020          |
      | Active/Inactive      | Active              |
      | Type/Sub-Type        | <Sub-type>          |
      | Status               | Under Investigation |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Recommend to Reject" on CDD Alert Details Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page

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
    Then I assert that I am on the "Generic" screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value               |
      | Created Between/From | 01/01/2020          |
      | Active/Inactive      | Active              |
      | Type/Sub-Type        | <Sub-type>          |
      | Status               | Under Investigation |
    Then I assert that first alert status is "Under Investigation" on the All Alerts Page
    And I select the first not locked CDD Alert on the All Alerts Page
    And I select key action "Recommend to Accept" on CDD Alert Details Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page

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
    Then I assert that I am on the "Generic" screen on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value               |
      | Type/Sub-Type   | <Sub-type>          |
      | Date From       | 01/01/2000          |
      | Active/Inactive | Active              |
      | Status          | Recommend to Reject |
    And I select the first available alert on All Alerts Page
    And I select key action "Close Reject" on CDD Alert Details Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Alert status is "Closed - Rejected"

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
    Then I assert that I am on the "Generic" screen on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value             |
      | Type/Sub-Type   | <Sub-type>        |
      | Date From       | 01/01/2000        |
      | Active/Inactive | Inactive          |
      | Status          | Closed - Rejected |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Link to New Case" on CDD Alert Details Page
    And I continue linking to new Case action with action on save "stay on this alert" on CDD Alert Details Page
    Then I assert that Alert status is "Linked"

    Examples:
      | Sub-type  |
      | CDD - ODD |
      | CDD - ODD |
      | CDD - ODD |