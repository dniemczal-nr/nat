#mvn clean verify -Dcucumber.filter.tags=@SNBV8_686b -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_686
@SNBV8_686b

Feature: SNBV8-686 - Add new role - Operations Investigator - WFA

  Background:
    Given I open NetReveal Environment

  @SNBV8_686_WFA1
  Scenario Outline: WFA Request Info (from New) and  Info Received / Real Time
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
    And I select key action type: "Request Info"
    And I search and select for "SNB Ops Investigator*" user in "Operations Investigation Group" group on the Search EIM User Page Investigator Only
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Information Required | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I navigate to Alert Management on Alert Details Page
    And I assert that Alert status is "Awaiting Information" on Alert Details Page
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I select key action type: "Info Received"
    And I search and select for "SNB Ops Investigator*" user in "Operations Investigation Group" group on the Search EIM User Page Investigator Only
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Information Received | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I navigate to Alert Management on Alert Details Page
    And I assert that Alert status is "New" on Alert Details Page
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | source    |
      | opsinvestigator | Real Time |

  @SNBV8_686_WFA2
  Scenario Outline: WFA Request To Match (from New) / Real Time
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
    Then I see following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME |
      | Suspected Match | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | source    |
      | opsinvestigator | Real Time |

  @SNBV8_686_WFA3
  Scenario Outline: WFA Request to Close (from New) / Real Time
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
    And I select key action type: "Request to Close"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Investigation Needed | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "Close Requested" on Alert Details Page
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | source    |
      | opsinvestigator | Real Time |

  @SNBV8_686_WFA4
  Scenario Outline: WFA Request Info (from New) and Info Received / Single Lookup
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
    And I select key action type: "Request Info"
    And I search and select for "SNB Ops Investigator*" user in "Operations Investigation Group" group on the Search EIM User Page Investigator Only
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Information Required | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I navigate to Alert Management on Alert Details Page
    And I assert that Alert status is "Awaiting Information" on Alert Details Page
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I select key action type: "Info Received"
    And I search and select for "SNB Ops Investigator*" user in "Operations Investigation Group" group on the Search EIM User Page Investigator Only
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Information Received | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    Then I navigate to Alert Management on Alert Details Page
    And I assert that Alert status is "New" on Alert Details Page
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | source        |
      | opsinvestigator | Single Lookup |

  @SNBV8_686_WFA5
  Scenario Outline: WFA Request To Match (from New) / Single Lookup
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
    Then I see following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME |
      | Suspected Match | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | source        |
      | opsinvestigator | Single Lookup |

  @SNBV8_686_WFA6
  Scenario Outline: WFA Request to Close (from New) / Single Lookup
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
    And I select key action type: "Request to Close"
    And I search and select for "SNB Operations Super*" user in "Operations Supervisory Group" group on the Search EIM User Page Supervisor Only
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Investigation Needed | REASON_CODE         |
    When I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "Close Requested" on Alert Details Page
    And I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

    Examples:
      | user1           | source        |
      | opsinvestigator | Single Lookup |