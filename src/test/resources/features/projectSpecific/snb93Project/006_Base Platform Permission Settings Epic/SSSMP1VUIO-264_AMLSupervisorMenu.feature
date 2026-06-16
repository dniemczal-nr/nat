#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-264 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-264
@snb_apps_93_1.8.0
@snb_apps_93_006
@list_permission
@2098-test-evidence

Feature: SSSMP1VUIO-264-AML Supervisor Menu permissions
  
  Background:
    Given I open NetReveal Environment
  
  Scenario Outline: Verify if AML Supervisor can navigate to all required menu items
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
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I see page with title: "Standard List Manager"
    Then I see the following values in field-value pairs in Lists section
      | Expected Key                            | Expected Value |
      | AML Monitoring Exclusion List-SARIE     | Generic List   |
      | AML Monitoring Exclusion List-SWIFT     | Generic List   |
      | AML Monitoring Exclusion List-MoneyGram | Generic List   |
      | AML Monitoring Exclusion List-QuickPay  | Generic List   |
      | AML Monitoring List - SARIE             | Generic List   |
      | AML Monitoring List - SWIFT             | Generic List   |
      | AML Monitoring List-MoneyGram           | Generic List   |
      | AML Monitoring List-QuickPay            | Generic List   |
      | AML Restricted Clients List             | Generic List   |
#Check HomePage and Get Next Alert
    And I am on Main Menu
    And I assert that menu item: "My Work->Home" "is" available
    And I open menu item: "My Work->Home"
    And I am on Main Menu
    And I assert that menu item: "My Work->Get Next Alert" "is" available
    Then I am logging out
    
    Examples:
      | users          |
      | aml_supervisor |
  
  Scenario Outline: Verify if AML Supervisor does not see unpermitted menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I assert that menu item: "My Work->Get Next TF Alert" "is not" available
    And I open menu item: "My Work->Home"
    And I am on Main Menu
    And I assert that menu item: "My Work->Get Next SP Alert" "is not" available
    And I open menu item: "My Work->Home"
    And I am on Main Menu
    And I assert that menu item: "My Work->My Cases" "is not" available
    And I open menu item: "My Work->Home"
    And I am on Main Menu
    And I assert that menu item: "My Work->My Minor Groups" "is not" available
    And I open menu item: "My Work->Home"
    And I am on Main Menu
    And I assert that menu item: "Group Work->All Cases" "is not" available
    And I open menu item: "Group Work->All Alerts"
    And I am on Main Menu
    And I assert that menu item: "Group Work->Query Team Alert Search" "is not" available
    And I open menu item: "Group Work->All Alerts"
    And I am on Main Menu
    And I assert that menu item: "Group Work->Hibernated Alerts" "is not" available
    And I open menu item: "Group Work->All Alerts"
    And I am on Main Menu
    And I assert that menu item: "Group Work->Alerting Subjects" "is not" available
    And I open menu item: "Group Work->All Alerts"
    And I am on Main Menu
    And I assert that menu item: "Group Work->All Minor Groups" "is not" available
    And I open menu item: "Group Work->All Alerts"
    And I am on Main Menu
    And I assert that menu item: "Group Work->All E-Files" "is not" available
    And I open menu item: "Group Work->All Alerts"
    And I am on Main Menu
    And I assert that menu item: "Group Work->All Screening Batches" "is not" available
    And I open menu item: "Group Work->All Alerts"
    And I am on Main Menu
    And I assert that menu item: "Back Office" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Administration" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Application Builder" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Workflow Configurator" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Scenario Manager - IETWLMTF" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Scenario Manager - IETWLMSP" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Services Manager" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Command And Control" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Compliance Simulation" "is not" available
    Then I am logging out
    
    Examples:
      | users          |
      | aml_supervisor |
