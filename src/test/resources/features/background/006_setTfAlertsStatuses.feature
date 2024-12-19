#mvn clean verify -Dcucumber.filter.tags="@setTfAlertsStatuses" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Author: Bartosz Galazka (Poznan Office)

@Background
@SetAlertsStatuses
@SetTfAlertsStatuses

Feature: Workflow Actions to move Transaction Filtering alerts into required status in QA

  Background:
    Given I open NetReveal Environment

  @AlertBlockRequested
  Scenario Outline: Switching Transaction Filtering Alert from Status "New" to "Block Requested"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Transaction Filtering" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Request Block"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Block Requested" on Alert Details Page

    Examples:
      | source        |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |

  @AlertBlocked
  Scenario Outline: Switching Transaction Filtering Alert from Status "Block Requested" to "Blocked"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Block Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Transaction Filtering" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Block"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Blocked" on Alert Details Page

    Examples:
      | source        |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |

  @AlertReviewRequested
  Scenario Outline: Switching Transaction Filtering Alert from Status "New" to "Review Requested"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Transaction Filtering" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Request Review"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Review Requested" on Alert Details Page

    Examples:
      | source        |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |

  @AlertReviewCompleted
  Scenario Outline: Switching Transaction Filtering Alert from Status "Review Requested" to "Review Completed"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Review Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Transaction Filtering" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Review Complete"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Review Completed" on Alert Details Page

    Examples:
      | source        |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |

  @AlertReleased
  Scenario Outline: Switching Transaction Filtering Alert from Status "New" to "Released"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Transaction Filtering" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Release"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Released" on Alert Details Page

    Examples:
      | source        |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |

  @AlertLinked
  Scenario Outline: Switching Transaction Filtering Alert from Status "Released" to "Linked"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Released" from dropdown list with name: "STATUS_ID"
    And I select value: "Transaction Filtering" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Link to New Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    And I enter value: "Test" to text field: "CASE_NAME"
    And I enter value: "Test" to text field: "CASE_DESCRIPTION"
    And I click button with label: "Continue"
    And I enter value: "08/08/2030" to text field: "DUE_DATE"
    And I click button with label: "Save"
    And I select the first available alert on Case Details Page
    Then I assert that Alert status is "Linked" on Alert Details Page

    Examples:
      | source        |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |

  @AlertUnlinked
  Scenario Outline: Switching Transaction Filtering Alert from Status "Linked" to "Unlinked"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Linked" from dropdown list with name: "STATUS_ID"
    And I select value: "Transaction Filtering" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Unlink"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Unlinked" on Alert Details Page

    Examples:
      | source        |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |

  @AlertLinkedClosed
  Scenario Outline: Switching Transaction Filtering Alert from Status "Released" to "Linked Closed" (case action affects alert)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Released" from dropdown list with name: "STATUS_ID"
    And I select value: "Transaction Filtering" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I click button with label: "Link to New Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    And I enter value: "Test" to text field: "CASE_NAME"
    And I enter value: "Test" to text field: "CASE_DESCRIPTION"
    And I click button with label: "Continue"
    And I enter value: "08/08/2030" to text field: "DUE_DATE"
    And I click button with label: "Save"
    And I hove over Key Actions button
    And I click button with label: "Close"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I select the first available alert on Case Details Page
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Linked Closed" on Alert Details Page

    Examples:
      | source        |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |
      | Single Lookup |


