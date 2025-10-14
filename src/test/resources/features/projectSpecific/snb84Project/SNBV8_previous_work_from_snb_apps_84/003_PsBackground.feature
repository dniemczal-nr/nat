#mvn clean verify -Dcucumber.filter.tags="@SNBV8_statusflip" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_workflowactions
@SNBV8_statusflip

Feature: SNBV8 SNB Workflow Actions to move alerts into required status in QA

  @QAWFA_1
  Scenario Outline: Switching Alerts from Status New to Match Requested of domains OPS_WLM and Source "<source>"
    Given I open NetReveal Environment
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
      | Type/Sub-Type     | <type>     |
      | Source            | <source>   |
    And I reset results to default view
    And I wait here for: "1" seconds
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I select key action type: "Assign"
    And I search and select for "<assignedToUser1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I select key action type: "Request to Match"
    And I search and select for "<assignedToUser2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page

    Examples:
      | source        | user1           | assignedToUser1       | assignedToUser2            | group1                         | group2                       | type           |
      | Real Time     | opsinvestigator | SNB Ops Investigator* | SNB Operations Supervisor* | Operations Investigation Group | Operations Supervisory Group | Operations WLM |
      | Single Lookup | opsinvestigator | SNB Ops Investigator* | SNB Operations Supervisor* | Operations Investigation Group | Operations Supervisory Group | Operations WLM |

  @QAWFA_1a
  Scenario Outline: Switching Alerts from Status New to Match Requested of domains SANC_WLM and Source "<source>"
    Given I open NetReveal Environment
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value         |
      | Date From       | 01/05/2025    |
      | Active/Inactive | Active        |
      | Status          | New           |
      | Type/Sub-Type   | Sanctions WLM |
      | Source          | <source>      |
    And I reset results to default view
    And I wait here for: "1" seconds
    And I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    And I wait here for: "1" seconds
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I select key action type: "Assign"
    And I search and select for "<assignedToUser1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I select key action type: "Request to Match"
    And I search and select for "<assignedToUser2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page

    Examples:
      | source        | user1             | assignedToUser1             | assignedToUser2           | group1                        | group2                      |
      | Single Lookup | sanctinvestigator | SNB Sanctions Investigator* | SNB Sanctions Supervisor* | Sanctions Investigation Group | Sanctions Supervisory Group |
      | Real Time     | sanctinvestigator | SNB Sanctions Investigator* | SNB Sanctions Supervisor* | Sanctions Investigation Group | Sanctions Supervisory Group |

  @QAWFA_2
  Scenario Outline: Switching Alerts from Status New to Close Requested of domains OPS_WLM and Source "<source>"
    Given I open NetReveal Environment
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
      | Type/Sub-Type     | <type>     |
      | Source            | <source>   |
    And I reset results to default view
    And I wait here for: "1" seconds
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I select key action type: "Assign"
    And I search and select for "<assignedToUser1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I select key action type: "Request to Close"
    And I search and select for "<assignedToUser2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Close Requested" on Alert Details Page

    Examples:
      | source        | user1           | assignedToUser1       | assignedToUser2            | group1                         | group2                       | type           |
      | Real Time     | opsinvestigator | SNB Ops Investigator* | SNB Operations Supervisor* | Operations Investigation Group | Operations Supervisory Group | Operations WLM |
      | Single Lookup | opsinvestigator | SNB Ops Investigator* | SNB Operations Supervisor* | Operations Investigation Group | Operations Supervisory Group | Operations WLM |

  @QAWFA_2a
  Scenario Outline: Switching Alerts from Status New to Close Requested of domains SANC_WLM and Source "<source>"
    Given I open NetReveal Environment
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value         |
      | Date From       | 01/05/2025    |
      | Active/Inactive | Active        |
      | Status          | New           |
      | Type/Sub-Type   | Sanctions WLM |
      | Source          | <source>      |
    And I reset results to default view
    And I wait here for: "1" seconds
    And I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I select key action type: "Assign"
    And I search and select for "<assignedToUser1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I select key action type: "Request to Close"
    And I search and select for "<assignedToUser2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Close Requested" on Alert Details Page

    Examples:
      | source        | user1             | assignedToUser1             | assignedToUser2           | group1                        | group2                      |
      | Real Time     | sanctinvestigator | SNB Sanctions Investigator* | SNB Sanctions Supervisor* | Sanctions Investigation Group | Sanctions Supervisory Group |
      | Single Lookup | sanctinvestigator | SNB Sanctions Investigator* | SNB Sanctions Supervisor* | Sanctions Investigation Group | Sanctions Supervisory Group |

  @QAWFA_2b
  Scenario Outline: Switching Alerts from Status New to Close Requested of domains SSU_WLM and Source "<source>"
    Given I open NetReveal Environment
    And I log into NetReveal as "ssuinvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2025 |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Type/Sub-Type   | SSU WLM    |
      | Source          | <source>   |
    And I reset results to default view
    And I wait here for: "1" seconds
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I select key action type: "Assign"
    And I search and select for "<assignedToUser1>" user in "<group1>" group on the Search EIM User Page
    Then I add and save comment on the Reason and Comment page
    When I hove over Key Actions button
    And I select key action type: "Request to Close"
    And I search and select for "<assignedToUser2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    Then I add and save comment on the Reason and Comment page

    Examples:
      | source        | assignedToUser1       | group1                  | assignedToUser2 | group2                |
      | Real Time     | SNB SSU Investigator* | SSU Investigation Group | SSU Supervisor* | SSU Supervisory Group |
      | Single Lookup | SNB SSU Investigator* | SSU Investigation Group | SSU Supervisor* | SSU Supervisory Group |

    @QAWFA_3
  Scenario Outline: Switching Alerts from Status New to Reopened of domains Sanction_WLM and WLMView
    Given I open NetReveal Environment
    And I log into NetReveal as "sanctinvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2025 |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Source          | <source>   |
    And I reset results to default view
    And I wait here for: "1" seconds
    And I enter value: "Sanctions WLM" to filter field: "Type/Sub-Type"
    Then I select the first not locked alert on All Alerts Page
    When I hove over Key Actions button
    And I select key action type: "Assign"
    And I search and select for "<assignedToUser1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I get Alert ID from main content on WLM Alert Details Page
    When I hove over Key Actions button
    And I select key action type: "Request to Match"
    And I search and select for "<assignedToUser2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I logout
    And I log into NetReveal as "sanctsupervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    Then I search remembered Alert on All Alerts Page
    Then I select the first not locked alert on All Alerts Page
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
    When I click button with label: "Reopen"
    And I search and select for "<assignedToUser1>" user in "<group1>" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Reopened" on Alert Details Page

    Examples:
      | source        | assignedToUser1             | group1                        | assignedToUser2      | group2                      |
      | Real Time     | SNB Sanctions Investigator* | Sanctions Investigation Group | SNB Sanctions Super* | Sanctions Supervisory Group |
      | Single Lookup | SNB Sanctions Investigator* | Sanctions Investigation Group | SNB Sanctions Super* | Sanctions Supervisory Group |