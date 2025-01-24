#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=
#snb_dev2 -Dcucumber.filter.tags=@SNBv8_GeneratingAlertsWithStatusClosed

@SNBv8_GeneratingAlertsWithStatusClosed

Feature: Generating alerts with status Closed

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Prepare alert with status: Closed Requested
    When I log into NetReveal as "<user1>"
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
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page Supervisor Only
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Close Requested" on Alert Details Page
    And I logout
    #When I select key action "Close Without Exclusion" on Alert Details Page
    #And I add and save comment on the Reason and Comment page
    #Then I assert that Alert status is exactly "Closed" on Alert Details Page

    Examples:
      | user1           | user2         |  username2                 | assignedToUser2                     | group2                       |
      | opsinvestigator | opssupervisor | SNB Operations Supervisor* | SNB Operations Supervisor Test User | Operations Supervisory Group |

    #Examples:
     # | user  | assignedToUsername |
     # | opsinvestigator | SNB Operations Supervisor* |
      #| admin | System User        |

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
