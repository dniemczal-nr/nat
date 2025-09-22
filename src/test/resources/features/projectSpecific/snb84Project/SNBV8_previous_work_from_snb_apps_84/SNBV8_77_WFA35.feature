#mvn clean verify -Dcucumber.filter.tags=@SNBV8_77_35 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_77
@SNBV8_77_35

Feature: SNBV8-77 - SNB Workflow Actions - Escalate to Sanctions (Close Requested) and Ops Investigation Required (Close Requested)

  Background:
    Given I open NetReveal Environment

    @SNBV8_77_35a
  Scenario Outline: WFA - Escalate to Sanctions (Close Requested) and Ops Investigation Required (Close Requested) - Real Time alerts
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Assignment Status | Unassigned     |
      | Source            | Real Time      |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Type/Sub-Type     | Operations WLM |
    And I wait here for: "1" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Close"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Investigation Needed | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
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
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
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
    And I select key action type: "Ops Investigation Required (Close Requested)"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Close Requested"
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I logout

    Examples:
      | user1           | user2         | user3             |
      | opsinvestigator | opssupervisor | sanctinvestigator |

  @SNBV8_77_35b
  Scenario Outline: WFA - Escalate to Sanctions (Close Requested) and Ops Investigation Required (Close Requested) - Single Lookup alerts
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Assignment Status | Unassigned     |
      | Source            | Single Lookup  |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Type/Sub-Type     | Operations WLM |
    And I wait here for: "1" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Close"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Investigation Needed | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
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
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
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
    And I select key action type: "Ops Investigation Required (Close Requested)"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Close Requested"
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I logout

    Examples:
      | user1           | user2         | user3             |
      | opsinvestigator | opssupervisor | sanctinvestigator |

  @SNBV8_77_35c
  Scenario Outline: WFA - Escalate to Sanctions (Close Requested) and Ops Investigation Required (Close Requested) - Batch alerts
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Assignment Status | Unassigned     |
      | Source            | Batch          |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Type/Sub-Type     | Operations WLM |
    And I wait here for: "1" seconds
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I scroll to element with id: "outerSectionSNB_WLM_AlertsSearchResults"
    And I click on Assign To Me link on the All Alerts Page
    And I select key action type: "Request to Close"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Investigation Needed | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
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
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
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
    And I select key action type: "Ops Investigation Required (Close Requested)"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Additional Investigation Required | REASON_CODE         |
      | Other                             | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Close Requested"
    When I navigate to Alert Management on Alert Details Page
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47"
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "SNB Sanctions Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I logout

    Examples:
      | user1           | user2         | user3             |
      | opsinvestigator | opssupervisor | sanctinvestigator |