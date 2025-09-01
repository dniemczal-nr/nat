#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1857_FixAlertStatusInAwaitingInformationFromReopened" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1857_FixAlertStatusInAwaitingInformationFromReopened

Feature: SNBV8-1857 - Fix alert status in Awaiting Information From Reopened

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Fix alert status in Awaiting Information test for "<type>"
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2025 |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I am getting Alert ID from main content on Alert Details Page
    When I select key action "Request to Match" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    When I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Match" on Alert Details Page
    And I click button with label: "Confirm"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Matched" on Alert Details Page
    When I select key action "Reopen" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Reopened" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I am getting Alert ID from main content on Alert Details Page
    When I select key action "Request Info" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Awaiting Information" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser2>" on Alert Details Page
    When I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser1>" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Info Received" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Reopened" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I logout

    Examples:
      | user1           | user2         | username1                      | assignedToUser1                | username2                | assignedToUser2          | group1                  | group2                | type    |
      | ssuinvestigator | ssusupervisor | SNB SSU Investigator Test User | SNB SSU Investigator Test User | SSU Supervisor Test User | SSU Supervisor Test User | SSU Investigation Group | SSU Supervisory Group | SSU WLM |

  Scenario Outline: Fix alert status in Awaiting Information test for "<type>"
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2025 |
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
    When I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Match" on Alert Details Page
    And I click button with label: "Confirm"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Matched" on Alert Details Page
    When I select key action "Reopen" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Reopened" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I am getting Alert ID from main content on Alert Details Page
    When I select key action "Request Info" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Awaiting Information" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser2>" on Alert Details Page
    When I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser1>" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Info Received" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Reopened" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I logout

    Examples:
      | user1            | user2          | username1                       | assignedToUser1                 | username2                     | assignedToUser2               | group1                   | group2                 | type     |
      | samainvestigator | samasupervisor | SNB SAMA Investigator Test User | SNB SAMA Investigator Test User | SNB SAMA Supervisor Test User | SNB SAMA Supervisor Test User | SAMA Investigation Group | SAMA Supervisory Group | SAMA WLM |

  Scenario Outline: Fix alert status in Awaiting Information test for "<type>"
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value          |
      | Date From       | 01/05/2025     |
      | Type/Sub Type   | Operations WLM |
      | Active/Inactive | Active         |
      | Status          | Reopened       |
    And I wait here for: "1" seconds
    And I enter value: "<type>" to filter field: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    Then I am getting Alert ID from main content on Alert Details Page
    When I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I select key action "Request Info" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Awaiting Information" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    Then I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser2>" on Alert Details Page
    When I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser1>" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Info Received" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page Investigator Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Reopened" on Alert Details Page
    When I navigate to Alert Management on Alert Details Page
    And I logout

    Examples:
      | user1             | user2           | username1                   | assignedToUser1                      | username2                 | assignedToUser2                    | group1                        | group2                      | type          |
      | sanctinvestigator | sanctsupervisor | SNB Sanctions Investigator* | SNB Sanctions Investigator Test User | SNB Sanctions Supervisor* | SNB Sanctions Supervisor Test User | Sanctions Investigation Group | Sanctions Supervisory Group | Sanctions WLM |
