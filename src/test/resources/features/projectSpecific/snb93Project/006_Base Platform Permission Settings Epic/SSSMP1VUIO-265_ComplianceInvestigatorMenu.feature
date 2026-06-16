#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-265Menu -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-265Menu
@snb_apps_93_1.3.0
@snb_apps_93_006
@2098-test-evidence

Feature: SSSMP1VUIO-265-Compliance Investigator Menu permissions
  
  Background:
    Given I open NetReveal Environment
  
  Scenario Outline: Verify if Compliance Investigator can navigate to all required menu items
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
    And I am on Main Menu
    And I assert that menu item: "My Work->Home" "is" available
    And I open menu item: "My Work->Home"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work->Home              | True | False |
      | My Work->Get Next Alert    | True | False |
    And I open menu item: "My Work->Home"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I am logging out
    
    
    
    Examples:
      | users                   |
      | compliance_investigator |
  
  Scenario Outline: Verify if Compliance Investigator does not see unpermitted menu items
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
      | Watchlist Manager                   | False | False |
      | Scenario Manager - IETWLMTF         | False | False |
      | Scenario Manager - IETWLMSP         | False | False |
      | Services Manager                    | False | False |
      | Command And Control                 | False | False |
      | Compliance Simulation               | False | False |
    Then I am logging out
    
    Examples:
      | users                   |
      | compliance_investigator |
