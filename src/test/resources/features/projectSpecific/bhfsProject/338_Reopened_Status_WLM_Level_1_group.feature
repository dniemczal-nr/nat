#mvn clean verify -Dcucumber.filter.tags="@338_Reopened_Status_WLM_Level_1_group" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@338_Reopened_Status_WLM_Level_1_group
@BHFS-4454
@screenshot
  @WIP

Feature: Project Specific - 336 - Check if configuration is as expected

  Background:
    Given I open NetReveal Environment

  @BHFS-4545
  Scenario Outline: Check if alerts are displaying and available
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    And I select value: "BHFS Alert" from dropdown list with name: "CM_ENTITY_ID"
    And I click element by id: "Search_spanicon"
    And I click element by text: "WLM L1 Group"
    Then I see queue config
    And I see selected value: "WLML1QueuePriority" in dropdown with id: "wqr_define_sort_order_section__CM_ENTITY_FIELD_ID__0"
    And I see selected value: "Ascending" in dropdown with id: "wqr_define_sort_order_section__SORT_DIRECTION__0"
    And I see text: "1" in: "wqr_define_sort_order_section__wqr_queue_sort_order_field__0"
    And I see selected value: "EventDate" in dropdown with id: "wqr_define_sort_order_section__CM_ENTITY_FIELD_ID__1"
    And I see selected value: "Ascending" in dropdown with id: "wqr_define_sort_order_section__SORT_DIRECTION__1"
    And I see text: "3" in: "wqr_define_sort_order_section__wqr_queue_sort_order_field__1"

    Examples:
      | user   |
      | admin  |

  Scenario Outline: Check if alerts are displaying and available
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I select value: "WLM Investigation Group" from dropdown list with name: "USER_GROUP"
    And I enter value: "wlm%" to text field with Id: "wqr_search_for_users_section__wqr_user_name_field"
    And I click element by id: "Search_spanicon"
    And I click element by text: "wlm investigator"
    And I am logging out
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I get Alert ID from main content on Alert Details Page
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I get Alert ID from main content on Alert Details Page
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I get Alert ID from main content on Alert Details Page

    Examples:
      | user                  |
      | test-wlminvestigator  |