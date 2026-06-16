#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1362Menu -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1362Menu
@snb_apps_93_2.03.0
@snb_apps_93_006
@list_permission
@2098-test-evidence

Feature: SSSML1VUIO-1362-PreScreening Supervisor Menu permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if PreScreening Supervisor can navigate to all required menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
#Access Group Work All Alerts
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I see page with title: "Search Alerts - WLM View"
#Home button, My Alerts button, My Tasks button and My Notification buttons
    And I assert that I can see any element with the following ids
      | EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1688_button60_spanicon |
      | EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1689_button10_spanicon |
      | EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1685_button70_spanicon |
      | EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1690_button80_spanicon |
#Access Group Work Transaction Worklist
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I see page with title: "Transaction Worklist"
#Access Group Work Transaction Secondary Status
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Secondary Status"
    And I see page with title: "Transaction Secondary Status"
#Access My Work > My Active Alerts
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I see page with title: "My Alerts - WLM View"
#Access My Tasks
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I see page with title: "My Tasks - Daily View"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I see page with title: "My Tasks - Weekly View"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I see page with title: "My Tasks - Overdue View"
#Access My Delegated Tasks
    And I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Daily View"
    And I see page with title: "My Delegated Tasks - Daily View"
    And I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Weekly View"
    And I see page with title: "My Delegated Tasks - Weekly View"
    And I am on Main Menu
    And I open menu item: "My Work->My Delegated Tasks->Overdue"
    And I see page with title: "My Delegated Tasks - Overdue View"
#Access My Notifictions
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I see page with title: "Notifications - Inbox"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Sent Items"
    And I see page with title: "Notifications - Sent Items"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Deleted Items"
    And I see page with title: "Notifications - Deleted Items"
#Access Dashboards
    And I am on Main Menu
    And I open menu item: "Dashboards->Alerts Dashboard"
    And I see page with title: "Alerts Dashboard"
    And I am on Main Menu
    And I open menu item: "Dashboards->Transaction Filtering MIS"
    And I see page with title: "MIS Report: Transaction Filtering"
    And I am on Main Menu
    And I open menu item: "Dashboards->Transaction Filtering MIS Alerts"
    And I see page with title: "MIS Alerts Report: Transaction Filtering"
#Access Watchlist Manager
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I see page with title: "Worldcheck List Manager"
    And I filter results by "List Name" column with "OFAC_LISTS_PRE_SCREEN" value
    And I click on link with text: "OFAC_LISTS_PRE_SCREEN"
    And I filter results by "List Name" column with "EU_LISTS_PRE_SCREEN" value
    And I click on link with text: "EU_LISTS_PRE_SCREEN"
    And I filter results by "List Name" column with "SAMOI" value
    And I click on link with text: "SAMOI"
    And I filter results by "List Name" column with "UK_LISTS_PRE_SCREEN" value
    And I click on link with text: "UK_LISTS_PRE_SCREEN"
    And I filter results by "List Name" column with "UN_LISTS_PRE_SCREEN" value
    And I click on link with text: "UN_LISTS_PRE_SCREEN"

#Check HomePage and Get Next Alert
    And I am on Main Menu
    And I assert that menu item: "My Work->Home" "is" available
    And I open menu item: "My Work->Home"
    And I am on Main Menu
    And I assert that menu item: "My Work->Get Next Alert" "is" available
    Then I am logging out

    Examples:
      | users                   |
      | prescreening_supervisor |

  Scenario Outline: Verify if PreScreening Supervisor does not see unpermitted menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work->Get Next TF Alert          | False | False |
      | My Work->Get Next SP Alert          | False | False |
      | My Work->My Cases                   | False | False |
      | My Work->My Minor Groups            | False | False |
      | Group Work->All Cases               | False | False |
      | Group Work->Query Team Alert Search | False | False |
      | Group Work->Hibernated Alerts       | False | False |
      | Group Work->Alerting Subjects       | False | False |
      | Group Work->All Minor Groups        | False | False |
      | Group Work->All E-Files             | False | False |
      | Group Work->All Screening Batches   | False | False |
      | Back Office                         | False | False |
      | Administration                      | False | False |
      | Application Builder                 | False | False |
      | Workflow Configurator               | False | False |
      | Scenario Manager - IETWLMTF         | False | False |
      | Scenario Manager - IETWLMSP         | False | False |
      | Services Manager                    | False | False |
      | Command And Control                 | False | False |
      | Compliance Simulation               | False | False |
    Then I am logging out
    Examples:
      | users                   |
      | prescreening_supervisor |
