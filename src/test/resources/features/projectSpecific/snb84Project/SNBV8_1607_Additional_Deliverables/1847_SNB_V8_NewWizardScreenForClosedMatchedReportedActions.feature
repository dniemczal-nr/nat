#mvn clean verify -Dcucumber.filter.tags="@SNBV8-1847_SNB_V8_NewWizardScreenForClosedMatchedReportedActions" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBv8_1607_AdditionalDeliverables
@SNBV8-1847_SNB_V8_NewWizardScreenForClosedMatchedReportedActions

Feature: SNBV8-1775 - Enable pop ups for final action on workflows - Closed, Matched or Reported

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check new wizard screen on Operations Alert
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Assignment Status | Unassigned     |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Type/Sub-Type     | Operations WLM |
    And I scroll screen down
    And I assign one of alerts to me on All Alerts screen
    And I select key action type: "Request to Close"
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
    And I select key action type: "Close Without Exclusion"
    And I click button with label: "Cancel"
    Then I assert that Alert status is exactly "Close Requested" on Alert Details Page
    When I select key action type: "Close Without Exclusion"
    And I click button with label: "Confirm"
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Closed" on Alert Details Page

    Examples:
      | user1           | user2         |
      | opsinvestigator | opssupervisor |

  Scenario Outline: Check new wizard screen on Sanctions Alert - report action
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Assignment Status | Unassigned     |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Type/Sub-Type     | Operations WLM |
    And I wait here for: "1" seconds
    And I scroll screen down
    And I assign one of alerts to me on All Alerts screen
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
    And I click button with label: "Cancel"
    Then I assert that Alert status is exactly "Match Requested" on Alert Details Page
    When I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page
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
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user4>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Report"
    And I click button with label: "Cancel"
    Then I assert that Alert status is exactly "Match Requested" on Alert Details Page
    When I select key action type: "Report"
    And I click button with label: "Confirm"
    And I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__PEP"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__RCA"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    Then I assert that Alert status is exactly "Reported" on Alert Details Page

    Examples:
      | user1           | user2         | user3             | user4           |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor |

  Scenario Outline: Check new wizard screen on Sanctions Alert - match action
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Assignment Status | Unassigned     |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Type/Sub-Type     | Operations WLM |
    And I wait here for: "1" seconds
    And I scroll screen down
    And I assign one of alerts to me on All Alerts screen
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
    And I click button with label: "Cancel"
    Then I assert that Alert status is exactly "Match Requested" on Alert Details Page
    When I select key action type: "Escalate To Sanctions"
    And I click button with label: "Confirm"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page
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
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user4>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Match"
    And I click button with label: "Cancel"
    Then I assert that Alert status is exactly "Match Requested" on Alert Details Page
    When I select key action type: "Match"
    And I click button with label: "Confirm"
    And I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__PEP"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__RCA"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    Then I assert that Alert status is exactly "Matched" on Alert Details Page

    Examples:
      | user1           | user2         | user3             | user4           |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor |

  Scenario Outline: Check new wizard screen on SAMA Alert - report action
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I scroll screen down
    And I assign one of alerts to me on All Alerts screen
    And I hove over Key Actions button
    And I select key action type: "Request to Match"
    And I search and select for "SNB SAMA Super*" user in "SAMA Supervisory Group" group on the Search EIM User Page Supervisor Only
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
    And I select key action type: "Report"
    And I click button with label: "Cancel"
    Then I assert that Alert status is exactly "Match Requested" on Alert Details Page
    When I select key action type: "Report"
    And I click button with label: "Confirm"
    And I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__PEP"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__RCA"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    Then I assert that Alert status is exactly "Reported" on Alert Details Page

    Examples:
      | user1            | user2          |
      | samainvestigator | samasupervisor |

  Scenario Outline: Check new wizard screen on SAMA Alert - match action
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I scroll screen down
    And I assign one of alerts to me on All Alerts screen
    And I hove over Key Actions button
    And I select key action type: "Request to Match"
    And I search and select for "SNB SAMA Super*" user in "SAMA Supervisory Group" group on the Search EIM User Page Supervisor Only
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
    And I select key action type: "Match"
    And I click button with label: "Cancel"
    Then I assert that Alert status is exactly "Match Requested" on Alert Details Page
    When I select key action type: "Match"
    And I click button with label: "Confirm"
    And I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__PEP"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__RCA"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    Then I assert that Alert status is exactly "Matched" on Alert Details Page

    Examples:
      | user1            | user2          |
      | samainvestigator | samasupervisor |