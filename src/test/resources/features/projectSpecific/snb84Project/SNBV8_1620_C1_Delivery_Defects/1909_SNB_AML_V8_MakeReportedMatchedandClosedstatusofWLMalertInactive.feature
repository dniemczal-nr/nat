#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1909_MakeReportedMatchedAndClosedStatusOfWLMAlertInactive" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1909_MakeReportedMatchedAndClosedStatusOfWLMAlertInactive

Feature: SNBV8-1909 - Make Reported, Matched and Closed status of WLM alert Inactive

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Make Reported, Matched and Closed status of WLM alert Inactive for "<type>"
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Date From         | 01/05/2025     |
      | Type/Sub Type     | Operations WLM |
      | Assignment Status | Unassigned     |
      | Active/Inactive   | Active         |
      | Status            | New            |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Close" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Close Requested" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser2>" on Alert Details Page
    When I am getting Alert ID from main content on Alert Details Page
    When I select key action "Close without Exclusion" on Alert Details Page
    And I click button with label: "Confirm"
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Closed" on Alert Details Page
    And I logout

    Examples:
      | user1           | user2         | username1             | username2                  | assignedToUser2                     | group1                         | group2                       | type    |
      | opsinvestigator | opssupervisor | SNB Ops Investigator* | SNB Operations Supervisor* | SNB Operations Supervisor Test User | Operations Investigation Group | Operations Supervisory Group | OPS WLM |

  @SNBv8_1900_MakeReportedMatchedAndClosedStatusOfWLMAlertInactiveMatched
  Scenario Outline: Make Reported, Matched and Closed status of WLM alert Inactive for "<type>"
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2025 |
      | Type/Sub Type   | SSU WLM    |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Match" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser2>" on Alert Details Page
    When I am getting Alert ID from main content on Alert Details Page
    And I select key action "Match" on Alert Details Page
    And I click button with label: "Confirm"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Matched" on Alert Details Page
    And I logout

    Examples:
      | user1           | user2         | username1             | username2       | assignedToUser2          | group1                  | group2                | type    |
      | ssuinvestigator | ssusupervisor | SNB SSU Investigator* | SSU Supervisor* | SSU Supervisor Test User | SSU Investigation Group | SSU Supervisory Group | SSU WLM |

  @SNBv8_1900_MakeReportedMatchedAndClosedStatusOfWLMAlertInactiveReported
  Scenario Outline: Make Reported, Matched and Closed status of WLM alert Inactive for "<type>"
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2025 |
      | Type/Sub Type   | SSU WLM    |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Match" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser2>" on Alert Details Page
    When I am getting Alert ID from main content on Alert Details Page
    And I select key action "Report" on Alert Details Page
    And I click button with label: "Confirm"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Reported" on Alert Details Page
    And I logout

    Examples:
      | user1            | user2          | username1              | username2            | assignedToUser2               | group1                   | group2                 | type     |
      | samainvestigator | samasupervisor | SNB SAMA Investigator* | SNB SAMA Supervisor* | SNB SAMA Supervisor Test User | SAMA Investigation Group | SAMA Supervisory Group | SAMA WLM |
