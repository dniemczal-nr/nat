#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa1 -Dcucumber.filter.tags="@SNBv8_1744_SNB_WLM_RemoveAssignActionAfterEscalateToSanction"

@SNBv8_1620_C1DeliveryDefects
@SNBv8_2028_SNB_WLM_FixAuditLogsToReflectPEPType

Feature: SNBV8-2028 - Fix audit logs to reflect PEP type

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verification of audit logs for Operation WLM Alerts
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value           |
      | Type/Sub-Type     | Operations WLM  |
      | Date From         | 28/04/2025      |
      | Assignment Status | Unassigned      |
      | Subject Name      | Chantal Laporte |
      | Active/Inactive   | Active          |
      | Status            | New             |
    And I will remember First Available Alert Id on All Alerts Page
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I select key action "Request to Match" on Alert Details Page
    And I search and select for "<assignToUser1>" user in "<group1>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I logout
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Escalate To Sanctions"
    And I search and select for "<assignToUser2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I logout
    When I log into NetReveal as "<user3>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Request to Match" on Alert Details Page
    And I search and select for "<assignToUser3>" user in "<group3>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    And I logout
    When I log into NetReveal as "<user4>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Report" on Alert Details Page
    And I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__PEP"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__RCA"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    Then I see value: "<comment>" in cell: "<cellNo>" in row: "<rowNo>" in section id: "<section>"

    Examples:
      | user1           | user2         | user3             | user4           | assignToUser1          | group1                       | assignToUser2         | group2                        | assignToUser3         | group3                      | comment                                                                                                                                                                                                                                                                  | cellNo | rowNo | section                      |
      | opsinvestigator | opssupervisor | sanctinvestigator | sanctsupervisor | SNB Operations Superv* | Operations Supervisory Group | SNB Sanctions Invest* | Sanctions Investigation Group | SNB Sanctions Superv* | Sanctions Supervisory Group | Customer flags updated. Values before action: On Sanctions List - Y, On PEP List - N, On Other Watch List - Y, RCA flag - N, PEP Type - FOREIGN. Values after action: On Sanctions List - Y, On PEP List - Y, On Other Watch List - Y, RCA flag - Y, PEP Type - DOMESTIC | 7      | 1     | WLM_AuditLogs_New_EimInt_v47 |

  Scenario Outline: Verification of audit logs for SSU Alerts
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/01/2000     |
      | Assignment Status | Unassigned     |
      | Subject Name      | Brooke Holland |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Type/Sub-Type     | SSU WLM        |
    And I will remember First Available Alert Id on All Alerts Page
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I select key action "Request to Match" on Alert Details Page
    And I search and select for "<assignToUser>" user in "<group>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    Then I logout
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action "Match" on Alert Details Page
    And I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__PEP"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__RCA"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    Then I see value: "<comment>" in cell: "<cellNo>" in row: "<rowNo>" in section id: "<section>"

    Examples:
      | user1           | user2         | assignToUser             | group                 | comment                                                                                                                                                                                                                                                                  | cellNo | rowNo | section                      |
      | ssuinvestigator | ssusupervisor | SSU Supervisor Test User | SSU Supervisory Group | Customer flags updated. Values before action: On Sanctions List - Y, On PEP List - N, On Other Watch List - Y, RCA flag - N, PEP Type - FOREIGN. Values after action: On Sanctions List - Y, On PEP List - Y, On Other Watch List - Y, RCA flag - Y, PEP Type - DOMESTIC | 7      | 1     | WLM_AuditLogs_New_EimInt_v47 |

  Scenario Outline: Verification of audit logs for SAMA Alerts
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 01/01/2000 |
      | Assignment Status | Unassigned |
      | Subject Name      | Grace MUGABE |
      | Active/Inactive   | Active     |
      | Status            | New        |
      | Type/Sub-Type     | SAMA WLM   |
    And I will remember First Available Alert Id on All Alerts Page
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I select key action "Request to Match" on Alert Details Page
    And I search and select for "<assignToUser>" user in "<group>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I logout
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action "Match" on Alert Details Page
    And I select value: "Domestic" from dropdown list with name: "PEP_TYPE"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__Sanctioned"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__PEP"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__RCA"
    And I click on checkbox with Id: "checkbox_WLM__ReasonCommentFlags__WLM__OnOtherWatchList"
    And I enter value: "Autotest comment" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click element by id: "WLM_AuditLogs_New_EimInt_v47tab"
    Then I see value: "<comment>" in cell: "<cellNo>" in row: "<rowNo>" in section id: "<section>"

    Examples:
      | user1            | user2          | assignToUser                  | group                  | comment                                                                                                                                                                                                                                                                  | cellNo | rowNo | section                      |
      | samainvestigator | samasupervisor | SNB SAMA Supervisor Test User | SAMA Supervisory Group | Customer flags updated. Values before action: On Sanctions List - Y, On PEP List - N, On Other Watch List - Y, RCA flag - N, PEP Type - FOREIGN. Values after action: On Sanctions List - Y, On PEP List - Y, On Other Watch List - Y, RCA flag - Y, PEP Type - DOMESTIC | 7      | 1     | WLM_AuditLogs_New_EimInt_v47 |
