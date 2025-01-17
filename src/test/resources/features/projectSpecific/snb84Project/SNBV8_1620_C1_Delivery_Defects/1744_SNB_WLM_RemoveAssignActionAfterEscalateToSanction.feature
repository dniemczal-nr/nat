#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa1 -Dcucumber.filter.tags="@SNBv8_1744_SNB_WLM_RemoveAssignActionAfterEscalateToSanction"

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1744_SNB_WLM_RemoveAssignActionAfterEscalateToSanction

Feature: SNBV8-1744 - Remove Assign action after Escalate to Sanction is performed by Ops supervisor

  Background:
    Given I open NetReveal Environment

  @MStag
  Scenario Outline: Performing action Request to Match and assigning to supervisor
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Type/Sub-Type     | Operations WLM |
      | Date From         | 01/01/2000     |
      | Assignment Status | Unassigned     |
      | Active/Inactive   | Active         |
      | Status            | New            |
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Match" on Alert Details Page
    And I enter value: "<assignToUser>" to text field: "USER_NAME"
    And I select value: "<group>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SNB_EIM_AlertUserNameResults" in section id: "SNB_EIM_MatchingUserResults_2"
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    When I select key action "Assign" on Alert Details Page
    And I search and select for "<assignedToUserToSearch>" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser>" on Alert Details Page
    And I logout

    Examples:
      | user            | assignedToUserToSearch     | assignedToUser                      | assignToUser | group                        |
      | opsinvestigator | SNB Operations Supervisor* | SNB Operations Supervisor Test User | System User  | Operations Supervisory Group |


  Scenario Outline: Escalating to sanctions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Escalate To Sanctions" on Alert Details Page
    And I search and select for "SNB Sanctions Investigator*" user in "Sanctions Investigation Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    Then I assert that icon "Go back to Alert" is not displayed on All Alerts Page
    And I see text: "No records found" in : "dataTables_empty"

    Examples:
      | user          |
      | opssupervisor |

  Scenario Outline: Veryfing the alert status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert status is "New" on Alert Details Page

    Examples:
      | user              |
      | sanctinvestigator |

