#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1857_2_FixAlertStatusInAwaitingInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1900_MakeReportedMatchedAndClosedStatusOfWLMAlertInactive

Feature: Make Reported, Matched and Closed status of WLM alert Inactive

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Prepare alert with status: Closed Requested
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Type/Sub-Type     | Operations WLM |
      | Date From         | 01/01/2000     |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Assignment Status | Unassigned     |
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Close" on Alert Details Page
    And I search and select for "<assignedToUsername>" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Close Requested" on Alert Details Page

    Examples:
      | user  | assignedToUsername         |
      | admin | SNB Operations Supervisor* |

  Scenario Outline: Perform Close without Exclusion action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I select the first available alert on All Alerts Page
    And I select key action "Close Without Exclusion" on Alert Details Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Closed" on Alert Details Page

    Examples:
      | user          |
      | opssupervisor |

  Scenario Outline: Make Matched status of WLM alert Inactive
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value          |
      | Date From       | 01/01/2000     |
      | Active/Inactive | Active         |
      | Status          | Match Requested       |
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I logout
    
    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Match" on Alert Details Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Matched" on Alert Details Page
    And I navigate to Alert Management on Alert Details Page
    And I do not see field: "Assign"
    And I logout

    Examples:
      | user1              | user2             | username2                     | group2                       |
      | opsinvestigator    | opssupervisor     | SNB Operations Supervisor*    | Operations Supervisory Group |

  Scenario Outline: Make Reported status of WLM alert Inactive
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value          |
      | Date From       | 01/01/2000     |
      | Active/Inactive | Active         |
      | Status          | Match Requested       |
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Report" on Alert Details Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Reported" on Alert Details Page
    And I navigate to Alert Management on Alert Details Page
    And I do not see field: "Assign"
    And I logout

    Examples:
      | user1              | user2             | username2                     | group2                       |
      | opsinvestigator    | opssupervisor     | SNB Operations Supervisor*    | Operations Supervisory Group |
