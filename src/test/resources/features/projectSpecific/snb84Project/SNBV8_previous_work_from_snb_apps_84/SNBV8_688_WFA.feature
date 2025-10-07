#mvn clean verify -Dcucumber.filter.tags=@SNBV8_688b -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_688
@SNBV8_688b

Feature: SNBV8-688 - Add new role - Sanctions Supervisor - WFA

  Background:
    Given I open NetReveal Environment

  @SNBV8_688_WFA1
  Scenario Outline: WFA - Investigation Required / Close Requested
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
    And I select key action type: "Investigation Required"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page Investigator Only
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "New" on Alert Details Page
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | user2         | user3             | user4           | source        |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Real Time     |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Single Lookup |

  @SNBV8_688_WFA2
  Scenario Outline: WFA - Close and WFA - Reopen / Close Requested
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
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I select key action type: "Reopen"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page Investigator Only
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Reopened" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | user2         | user3             | user4           | source        |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Real Time     |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Single Lookup |

  @SNBV8_688_WFA3
  Scenario Outline: WFA - Investigation Required / Match Requested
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
    And I select key action type: "Investigation Required"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page Investigator Only
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "New" on Alert Details Page
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | user2         | user3             | user4           | source        |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Real Time     |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Single Lookup |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Batch         |

  @SNBV8_688_WFA4
  Scenario Outline: WFA - Match and WFA - Reopen / Match Requested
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
    And I select key action type: "Match"
    And I click button with label: "Confirm"
    Then I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Other | REASON_CODE         |
    When I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__PEP"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__RCA"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    Then I assert that Alert status is "Matched" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I select key action type: "Reopen"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page Investigator Only
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Reopened" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | user2         | user3             | user4           | source        |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Real Time     |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Single Lookup |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Batch         |

  @SNBV8_688_WFA5
  Scenario Outline: WFA - Report and WFA - Feedback Received / Match Requested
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
    And I select key action type: "Report"
    And I click button with label: "Confirm"
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__PEP"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__RCA"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    Then I assert that Alert status is "Reported" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I select key action type: "Feedback Received"
    Then I see following values in dropdown field
      | VALUE              | DROPDOWN FIELD NAME |
      | Reporting Required | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Matched" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | user2         | user3             | user4           | source        |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Real Time     |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Single Lookup |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Batch         |

  @SNBV8_688_WFA6
  Scenario Outline: WFA - Report and WFA - Reopen / Match Requested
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
    And I select key action type: "Report"
    And I click button with label: "Confirm"
    And I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__PEP"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__RCA"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    Then I assert that Alert status is "Reported" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I select key action type: "Reopen"
    And I search and select for "SNB Sanctions Invest*" user in "Sanctions Investigation Group" group on the Search EIM User Page Investigator Only
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Reopened" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Sanctions Supervisor Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | user2         | user3             | user4           | source        |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Real Time     |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Single Lookup |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | Batch         |