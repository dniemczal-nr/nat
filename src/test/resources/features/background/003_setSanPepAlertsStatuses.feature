#mvn clean verify -Dcucumber.filter.tags="@setSanPepAlertsStatuses" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Author: Bartosz Galazka (Poznan Office)

@Background
@SetAlertsStatuses
@SetSanPepAlertsStatuses

Feature: Workflow Actions to move San & PEP alerts into required status in QA

  Background:
    Given I open NetReveal Environment

  @AlertReferred
  Scenario Outline: Switching San & PEP Alert from Status "New" to "Referred"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Refer"
    And I enter value: "System%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Referred" on Alert Details Page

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

  @AlertDisproved
  Scenario Outline: Switching San & PEP Alert from Status "New" to "Disproved"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Disprove"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Disproved" on Alert Details Page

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

  @AlertReopened
  Scenario Outline: Switching San & PEP Alert from Status "Disproved" to "Reopened"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Disproved" from dropdown list with name: "STATUS_ID"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Reopen"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Reopened" on Alert Details Page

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

  @AlertAwaitingInformation
  Scenario Outline: Switching San & PEP Alert from Status "Referred" to "Awaiting Information"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Referred" from dropdown list with name: "STATUS_ID"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Request Info"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Awaiting Information" on Alert Details Page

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

  @AlertSuspected
  Scenario Outline: Switching San & PEP Alert from Status "New" to "Suspected"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Match"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Suspected" on Alert Details Page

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

  @AlertConfirmed
  Scenario Outline: Switching San & PEP Alert from Status "Suspected" to "Confirmed"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Suspected" from dropdown list with name: "STATUS_ID"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Confirm"
    And I enter value: "Test" to text field: "COMMENT"
    And I click element by text: "On PEP List"
    And I click element by text: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Alert status is "Confirmed" on Alert Details Page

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