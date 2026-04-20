#mvn clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SNB_AdminMenuAllOptions -Dheadless=false

@snb_apps_93
@SNB_AdminMenuAllOptions
@snb_apps_93_006
@smoketesting

Feature: SNB Admin - Consolidated Menu Options Smoke Test
  Covers all menu permission tests from:
  SSSML1VUIO-213, 237, 263, 264, 1362, 1639, 1641, 1643, 1644, 1645, 1646, 1649, 1650
  SSSMP1VUIO-229, 262, 265, 266, 267, 268, 269, 270, 271, 272, 1361, 1635, 1636, 1637, 1638, 1640, 1642, 1647, 1650
  Single admin login replaces ~30 separate per-user logins.

  Background:
    Given I open NetReveal Environment

  # ==========================================================================
  # MY WORK
  # Referenced in: SSSML1VUIO-263, 264, 213, 237, 1649, 1650, SSSMP1VUIO-229,
  #                262, 265, 266, 267, 1361, 1362, 1635, 1636, 1637, 1638, 1640,
  #                1641, 1642, 1643, 1644, 1645, 1646, 1647, 1650
  # ==========================================================================
  Scenario: Verify ALL My Work menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    And I assert that menu item: "My Work->Home" "is" available
    And I open menu item: "My Work->Home"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Alerts->My Active Alerts" "is" available
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I see page with title: "My Alerts"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Alerts->Create Alert" "is" available
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I see page with title: "Create Alert"
    And I click button with label: "Cancel"
    And I am on Main Menu

    And I assert that menu item: "My Work->Get Next SP Alert" "is" available
    And I am on Main Menu

    And I assert that menu item: "My Work->Get Next TF Alert" "is" available
    And I am on Main Menu

    And I assert that menu item: "My Work->My Cases->My Active Cases" "is" available
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I see page with title: "My Cases"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Cases->Create Case" "is" available
    And I open menu item: "My Work->My Cases->Create Case"
    And I see page with title: "Create Case"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Minor Groups->My Minor Groups" "is" available
    And I open menu item: "My Work->My Minor Groups->My Minor Groups"
    And I see page with title: "My Minor Groups"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Minor Groups->Create Minor Group" "is" available
    And I open menu item: "My Work->My Minor Groups->Create Minor Group"
    And I see page with title: "Create Minor Group"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Tasks->Daily View" "is" available
    And I open menu item: "My Work->My Tasks->Daily View"
    And I see page with title: "My Tasks - Daily View"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Tasks->Weekly View" "is" available
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I see page with title: "My Tasks - Weekly View"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Tasks->Overdue" "is" available
    And I open menu item: "My Work->My Tasks->Overdue"
    And I see page with title: "My Tasks - Overdue View"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Delegated Tasks->Daily View" "is" available
    And I open menu item: "My Work->My Delegated Tasks->Daily View"
    And I see page with title: "My Delegated Tasks - Daily View"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Delegated Tasks->Weekly View" "is" available
    And I open menu item: "My Work->My Delegated Tasks->Weekly View"
    And I see page with title: "My Delegated Tasks - Weekly View"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Delegated Tasks->Overdue" "is" available
    And I open menu item: "My Work->My Delegated Tasks->Overdue"
    And I see page with title: "My Delegated Tasks - Overdue View"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Notifications->Inbox" "is" available
    And I open menu item: "My Work->My Notifications->Inbox"
    And I see page with title: "Notifications - Inbox"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Notifications->Sent Items" "is" available
    And I open menu item: "My Work->My Notifications->Sent Items"
    And I see page with title: "Notifications - Sent Items"
    And I am on Main Menu

    And I assert that menu item: "My Work->My Notifications->Deleted Items" "is" available
    And I open menu item: "My Work->My Notifications->Deleted Items"
    And I see page with title: "Notifications - Deleted Items"
    And I am on Main Menu

  # ==========================================================================
  # GROUP WORK
  # Referenced in: SSSML1VUIO-263, 264, 213, 237, 1649, 1650, SSSMP1VUIO-229,
  #                262, 265, 266, 267, 1361, 1362, 1635, 1636, 1637, 1638, 1640,
  #                1641, 1642, 1643, 1644, 1645, 1646, 1647, 1650
  # ==========================================================================
  Scenario: Verify ALL Group Work menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    And I assert that menu item: "Group Work->All Alerts" "is" available
    And I open menu item: "Group Work->All Alerts"
    And I see page with title: "Search Alerts"
    And I am on Main Menu

    And I assert that menu item: "Group Work->Transaction Worklist" "is" available
    And I open menu item: "Group Work->Transaction Worklist"
    And I see page with title: "Transaction Worklist"
    And I am on Main Menu

    And I assert that menu item: "Group Work->All Cases" "is" available
    And I open menu item: "Group Work->All Cases"
    And I see page with title: "Search All Cases"
    And I am on Main Menu

    And I assert that menu item: "Group Work->All Minor Groups" "is" available
    And I open menu item: "Group Work->All Minor Groups"
    And I see page with title: "Search Minor Groups"
    And I am on Main Menu

    And I assert that menu item: "Group Work->All Screening Batches" "is" available
    And I open menu item: "Group Work->All Screening Batches"
    And I see page with title: "All Screening Batches"
    And I am on Main Menu

    And I assert that menu item: "Group Work->Alerting Subjects" "is" available
    And I open menu item: "Group Work->Alerting Subjects"
    And I see page with title: "Alerting Subjects"
    And I am on Main Menu

    # Query Team menu item - SSSMP1VUIO-267
    And I assert that menu item: "Group Work->Query Team Alert Search" "is" available
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am on Main Menu

  # ==========================================================================
  # BACK OFFICE
  # Referenced in: SSSML1VUIO-263, 264, 213, 237, SSSMP1VUIO-229, 262, 265, 266
  # (all non-admin users do NOT have access - admin does)
  # ==========================================================================
  Scenario: Verify ALL Back Office menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    And I assert that menu item: "Back Office->Subjects->Customers" "is" available
    And I open menu item: "Back Office->Subjects->Customers"
    And I see page with title: "Search Subjects"
    And I am on Main Menu

    And I assert that menu item: "Back Office->Subjects->Associated Parties" "is" available
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I see page with title: "Search Subjects"
    And I am on Main Menu

    And I assert that menu item: "Back Office->Transactions" "is" available
    And I open menu item: "Back Office->Transactions"
    And I see page with title: "Search Transactions"
    And I am on Main Menu

    And I assert that menu item: "Back Office->Accounts" "is" available
    And I open menu item: "Back Office->Accounts"
    And I see page with title: "Search Accounts"
    And I am on Main Menu

    And I assert that menu item: "Back Office->Cards" "is" available
    And I open menu item: "Back Office->Cards"
    And I see page with title: "Search Cards"
    And I am on Main Menu

  # ==========================================================================
  # DASHBOARDS
  # Referenced in: SSSML1VUIO-264, 1649, 1650, SSSMP1VUIO-229, 262, 265, 266,
  #                1362, 1635, 1636, 1637, 1638, 1640, 1642, 1647, 1650
  # ==========================================================================
  Scenario: Verify ALL Dashboards menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    And I assert that menu item: "Dashboards->Alerts Dashboard" "is" available
    And I open menu item: "Dashboards->Alerts Dashboard"
    And I see page with title: "Alerts Dashboard"
    And I am on Main Menu

    And I assert that menu item: "Dashboards->Transaction Filtering MIS" "is" available
    And I open menu item: "Dashboards->Transaction Filtering MIS"
    And I see page with title: "MIS Report: Transaction Filtering"
    And I am on Main Menu

    And I assert that menu item: "Dashboards->Transaction Filtering MIS Alerts" "is" available
    And I open menu item: "Dashboards->Transaction Filtering MIS Alerts"
    And I see page with title: "MIS Alerts Report: Transaction Filtering"
    And I am on Main Menu

  # ==========================================================================
  # ADMINISTRATION - Authentication + User Monitoring + Authorisation + Auditing
  # Referenced in: SSSMP1VUIO-272, 268 (non_ssu_admin), 269 (ssu_admin)
  # (all investigator/supervisor users do NOT have Administration access)
  # ==========================================================================
  Scenario: Verify ALL Administration - Authentication, User Monitoring, Authorisation, Auditing menu options as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    # --- Authentication ---
    And I assert that menu item: "Administration->Authentication->Users" "is" available
    And I open menu item: "Administration->Authentication->Users"
    And I see page with title: "Users"
    And I am on Main Menu

    And I assert that menu item: "Administration->Authentication->Create User" "is" available
    And I open menu item: "Administration->Authentication->Create User"
    And I see page with title: "Create User"
    And I am on Main Menu

    And I assert that menu item: "Administration->Authentication->Groups" "is" available
    And I open menu item: "Administration->Authentication->Groups"
    And I see page with title: "Groups"
    And I am on Main Menu

    And I assert that menu item: "Administration->Authentication->Create Group" "is" available
    And I open menu item: "Administration->Authentication->Create Group"
    And I see page with title: "Create Group"
    And I am on Main Menu

    And I assert that menu item: "Administration->Authentication->Home Page Editor" "is" available
    And I open menu item: "Administration->Authentication->Home Page Editor"
    And I see page with title: "Home Page Editor"
    And I am on Main Menu

    And I assert that menu item: "Administration->Authentication->LDAP Servers" "is" available
    And I open menu item: "Administration->Authentication->LDAP Servers"
    And I see page with title: "LDAP Server List"
    And I am on Main Menu

    # --- User Monitoring ---
    And I assert that menu item: "Administration->User Monitoring->User Trace Results" "is" available
    And I open menu item: "Administration->User Monitoring->User Trace Results"
    And I see page with title: "User Trace Results"
    And I am on Main Menu

    # --- Authorisation ---
    And I assert that menu item: "Administration->Authorisation->Roles" "is" available
    And I open menu item: "Administration->Authorisation->Roles"
    And I see page with title: "Roles"
    And I am on Main Menu

    And I assert that menu item: "Administration->Authorisation->Permission Editor" "is" available
    And I open menu item: "Administration->Authorisation->Permission Editor"
    And I see page with title: "Permission Editor"
    And I am on Main Menu

    And I assert that menu item: "Administration->Authorisation->Domains" "is" available
    And I open menu item: "Administration->Authorisation->Domains"
    And I see page with title: "Domains"
    And I am on Main Menu

    And I assert that menu item: "Administration->Authorisation->Organizational Units" "is" available
    And I open menu item: "Administration->Authorisation->Organizational Units"
    And I see page with title: "Organizational Units"
    And I am on Main Menu

    # --- Auditing ---
    And I assert that menu item: "Administration->Auditing->Audit Log Search" "is" available
    And I open menu item: "Administration->Auditing->Audit Log Search"
    And I see page with title: "Audit Log Search"
    And I am on Main Menu

    And I assert that menu item: "Administration->Auditing->Audit Configuration" "is" available
    And I open menu item: "Administration->Auditing->Audit Configuration"
    And I see page with title: "Audit Configuration"
    And I am on Main Menu

    And I assert that menu item: "Administration->Auditing->User Summary" "is" available
    And I open menu item: "Administration->Auditing->User Summary"
    And I see page with title: "User Summary"
    And I am on Main Menu

    And I assert that menu item: "Administration->Auditing->Permission Analysis" "is" available
    And I open menu item: "Administration->Auditing->Permission Analysis"
    And I am on Main Menu

    And I assert that menu item: "Administration->Auditing->Role Analysis" "is" available
    And I open menu item: "Administration->Auditing->Role Analysis"
    And I see page with title: "Role Analysis"
    And I am on Main Menu

  # ==========================================================================
  # ADMINISTRATION - Security + Session Management + Scheduler + Connectivity
  # Referenced in: SSSMP1VUIO-272
  # ==========================================================================
  Scenario: Verify ALL Administration - Security, Session Management, Scheduler, Connectivity menu options as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    # --- Security ---
    And I assert that menu item: "Administration->Security->Security Classifications" "is" available
    And I open menu item: "Administration->Security->Security Classifications"
    And I see page with title: "Security Classifications"
    And I am on Main Menu

    And I assert that menu item: "Administration->Security->Authentication Control" "is" available
    And I open menu item: "Administration->Security->Authentication Control"
    And I see page with title: "Authentication Control"
    And I am on Main Menu

    # --- Session Management ---
    And I assert that menu item: "Administration->Session Management->Active Sessions" "is" available
    And I open menu item: "Administration->Session Management->Active Sessions"
    And I see page with title: "Active Sessions"
    And I am on Main Menu

    And I assert that menu item: "Administration->Session Management->Session Parameters" "is" available
    And I open menu item: "Administration->Session Management->Session Parameters"
    And I see page with title: "Session Parameters"
    And I am on Main Menu

    # --- Scheduler ---
    And I assert that menu item: "Administration->Scheduler->Job Schedules" "is" available
    And I open menu item: "Administration->Scheduler->Job Schedules"
    And I see page with title: "Job Schedules"
    And I am on Main Menu

    # --- Connectivity ---
    And I assert that menu item: "Administration->Connectivity->Dynamic DataSources" "is" available
    And I open menu item: "Administration->Connectivity->Dynamic DataSources"
    And I am on Main Menu

    And I assert that menu item: "Administration->Connectivity->DataSource Parameters" "is" available
    And I open menu item: "Administration->Connectivity->DataSource Parameters"
    And I am on Main Menu

    And I assert that menu item: "Administration->Connectivity->External Connectors" "is" available
    And I open menu item: "Administration->Connectivity->External Connectors"
    And I am on Main Menu

  # ==========================================================================
  # ADMINISTRATION - Maintenance + System + Config Management + Operations + Batch + Queuing and Routing
  # Referenced in: SSSMP1VUIO-272, 268, 269
  # ==========================================================================
  Scenario: Verify ALL Administration - Maintenance, System, Config Management, Operations, Batch, Queuing and Routing menu options as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    # --- Maintenance ---
    And I assert that menu item: "Administration->Maintenance->Account Statuses" "is" available
    And I open menu item: "Administration->Maintenance->Account Statuses"
    And I see page with title: "Account Statuses"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Product Source Types" "is" available
    And I open menu item: "Administration->Maintenance->Product Source Types"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Branches" "is" available
    And I open menu item: "Administration->Maintenance->Branches"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Countries" "is" available
    And I open menu item: "Administration->Maintenance->Countries"
    And I see page with title: "Countries"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Currencies" "is" available
    And I open menu item: "Administration->Maintenance->Currencies"
    And I see page with title: "Currencies"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Customer Statuses" "is" available
    And I open menu item: "Administration->Maintenance->Customer Statuses"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Customer Types" "is" available
    And I open menu item: "Administration->Maintenance->Customer Types"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Lookup List" "is" available
    And I open menu item: "Administration->Maintenance->Lookup List"
    And I see page with title: "Lookup Types"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Lookup Range List" "is" available
    And I open menu item: "Administration->Maintenance->Lookup Range List"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Transaction Types" "is" available
    And I open menu item: "Administration->Maintenance->Transaction Types"
    And I see page with title: "Transaction Types"
    And I am on Main Menu

    # --- System ---
    And I assert that menu item: "Administration->System->Installed Modules" "is" available
    And I open menu item: "Administration->System->Installed Modules"
    And I am on Main Menu

    And I assert that menu item: "Administration->System->System Parameters" "is" available
    And I open menu item: "Administration->System->System Parameters"
    And I am on Main Menu

    And I assert that menu item: "Administration->System->Licencing" "is" available
    And I open menu item: "Administration->System->Licencing"
    And I am on Main Menu

    # --- Config Management ---
    And I assert that menu item: "Administration->Config Management->Menu Editor" "is" available
    And I open menu item: "Administration->Config Management->Menu Editor"
    And I see page with title: "Menu Editor"
    And I am on Main Menu

    And I assert that menu item: "Administration->Config Management->Import Configuration" "is" available
    And I open menu item: "Administration->Config Management->Import Configuration"
    And I am on Main Menu

    And I assert that menu item: "Administration->Config Management->Export Configuration" "is" available
    And I open menu item: "Administration->Config Management->Export Configuration"
    And I see page with title: "Base Platform Configuration Export"
    And I am on Main Menu

    # --- Operations ---
    And I assert that menu item: "Administration->Operations->Lock Manager" "is" available
    And I open menu item: "Administration->Operations->Lock Manager"
    And I see page with title: "Lock Manager"
    And I am on Main Menu

    And I assert that menu item: "Administration->Operations->System Metrics" "is" available
    And I open menu item: "Administration->Operations->System Metrics"
    And I see page with title: "System Metrics"
    And I am on Main Menu

    And I assert that menu item: "Administration->Operations->Server States" "is" available
    And I open menu item: "Administration->Operations->Server States"
    And I see page with title: "Server States"
    And I am on Main Menu

    And I assert that menu item: "Administration->Operations->User Activity Traces" "is" available
    And I open menu item: "Administration->Operations->User Activity Traces"
    And I am on Main Menu

    And I assert that menu item: "Administration->Operations->Tracing Parameters" "is" available
    And I open menu item: "Administration->Operations->Tracing Parameters"
    And I am on Main Menu

    And I assert that menu item: "Administration->Operations->Database Release History" "is" available
    And I open menu item: "Administration->Operations->Database Release History"
    And I am on Main Menu

    And I assert that menu item: "Administration->Operations->Login Notices" "is" available
    And I open menu item: "Administration->Operations->Login Notices"
    And I see page with title: "Login Notices"
    And I am on Main Menu

    # --- Batch Process Monitor ---
    And I assert that menu item: "Administration->Batch Process Monitor" "is" available
    And I open menu item: "Administration->Batch Process Monitor"
    And I see page with title: "Batch Processes"
    And I am on Main Menu

    # --- Queuing and Routing - SSSMP1VUIO-268, 269 ---
    And I assert that menu item: "Administration->Queuing and Routing->Manage Queues" "is" available
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    And I see page with title: "Manage Queues"
    And I am on Main Menu

    And I assert that menu item: "Administration->Queuing and Routing->Manage My Queues" "is" available
    And I open menu item: "Administration->Queuing and Routing->Manage My Queues"
    And I see page with title: "Manage My Queues"
    And I am on Main Menu

    And I assert that menu item: "Administration->Queuing and Routing->Manage Subscribers" "is" available
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I see page with title: "Manage Subscribers"
    And I am on Main Menu

    And I assert that menu item: "Administration->Queuing and Routing->Manage Workflow Rules" "is" available
    And I open menu item: "Administration->Queuing and Routing->Manage Workflow Rules"
    And I see page with title: "Manage Rules"
    And I am on Main Menu

    And I assert that menu item: "Administration->Queuing and Routing->Manage Expressions" "is" available
    And I open menu item: "Administration->Queuing and Routing->Manage Expressions"
    And I see page with title: "Manage Expressions"
    And I am on Main Menu

    And I assert that menu item: "Administration->Queuing and Routing->Import Configuration" "is" available
    And I open menu item: "Administration->Queuing and Routing->Import Configuration"
    And I see page with title: "Import Workflow Rules Configuration"
    And I am on Main Menu

    And I assert that menu item: "Administration->Queuing and Routing->Export Configuration" "is" available
    And I open menu item: "Administration->Queuing and Routing->Export Configuration"
    And I see page with title: "Export Configuration"
    And I am on Main Menu

    And I assert that menu item: "Administration->Queuing and Routing->Reload Configuration" "is" available
    And I am on Main Menu

  # ==========================================================================
  # WATCHLIST MANAGER - Lists & Administration
  # Referenced in: SSSML1VUIO-264, 1649, 1650, SSSMP1VUIO-229, 262, 265, 266,
  #                268, 269, 270, 271, 272, 1362, 1635, 1636, 1637, 1638, 1640, 1642,
  #                1643, 1644, 1645, 1646, 1647, 1650
  # ==========================================================================
  Scenario: Verify ALL Watchlist Manager - Lists and Administration menu options as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    # --- Lists ---
    And I assert that menu item: "Watchlist Manager->Lists->Standard Lists" "is" available
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I see page with title: "Standard List Manager"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Lists->Worldcheck" "is" available
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I see page with title: "Worldcheck List Manager"
    And I am on Main Menu

    # --- Administration - SSSMP1VUIO-268, 272 ---
    And I assert that menu item: "Watchlist Manager->Administration->Model Repository" "is" available
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    And I see page with title: "Model Repository"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Data Source Manager" "is" available
    And I open menu item: "Watchlist Manager->Administration->Data Source Manager"
    And I see page with title: "DataSource Manager"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Data Source Checks" "is" available
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I see page with title: "Detection Check Manager"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Data Labels" "is" available
    And I open menu item: "Watchlist Manager->Administration->Data Labels"
    And I see page with title: "Data Label Manager"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Export WLM config" "is" available
    And I open menu item: "Watchlist Manager->Administration->Export WLM config"
    And I see page with title: "Export WLM Configuration"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Import WLM config" "is" available
    And I open menu item: "Watchlist Manager->Administration->Import WLM config"
    And I see page with title: "Import WLM Configuration"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Detection Algorithm Manager" "is" available
    And I open menu item: "Watchlist Manager->Administration->Detection Algorithm Manager"
    And I see page with title: "Detection Algorithm Manager"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Check Reason Manager" "is" available
    And I open menu item: "Watchlist Manager->Administration->Check Reason Manager"
    And I see page with title: "Check Reason Manager"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Text Normalization Rule Sets" "is" available
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Rule Sets"
    And I see page with title: "Normalization Rule Sets"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Text Normalization Data Source Rules" "is" available
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Data Source Rules"
    And I see page with title: "Text Normalization Data Source Rules"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Text Normalization Watch List Rules" "is" available
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Watch List Rules"
    And I see page with title: "Text Normalization Watch List Rules"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Text Normalization Test" "is" available
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Test"
    And I see page with title: "Text Normalization Test"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->Normalization Manager" "is" available
    And I open menu item: "Watchlist Manager->Administration->Normalization Manager"
    And I see page with title: "Normalization Manager"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Administration->View Coverage Report" "is" available
    And I open menu item: "Watchlist Manager->Administration->View Coverage Report"
    And I see page with title: "WLM Coverage Report"
    And I am on Main Menu

  # ==========================================================================
  # WATCHLIST MANAGER - Match Exclusion + Business Areas + Processing + Ad hoc Lookup
  # Referenced in: SSSMP1VUIO-268, 269, 270, 272
  # ==========================================================================
  Scenario: Verify ALL Watchlist Manager - Match Exclusion, Business Areas, Processing and Ad hoc Lookup menu options as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    # --- Match Exclusion - SSSMP1VUIO-268, 269, 272 ---
    And I assert that menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules" "is" available
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I see page with title: "Match Exclusion Rules"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Match Exclusion->Recorded Match Exclusions" "is" available
    And I open menu item: "Watchlist Manager->Match Exclusion->Recorded Match Exclusions"
    And I see page with title: "Recorded Match Exclusions"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Groups" "is" available
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Groups"
    And I see page with title: "Match Exclusion Groups"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration" "is" available
    And I open menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration"
    And I see page with title: "Reload Match Exclusion Configuration"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration" "is" available
    And I open menu item: "Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration"
    And I see page with title: "Export Match Exclusion Configuration"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration" "is" available
    And I open menu item: "Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration"
    And I see page with title: "Import Match Exclusion Configuration"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker" "is" available
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker"
    And I see page with title: "Match Exclusion Rule Checker"
    And I am on Main Menu

    # --- Business Areas - SSSMP1VUIO-268, 272 ---
    And I assert that menu item: "Watchlist Manager->Business Areas->Business Area Listing" "is" available
    And I open menu item: "Watchlist Manager->Business Areas->Business Area Listing"
    And I see page with title: "Business Area Listing"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Business Areas->Create Business Area" "is" available
    And I open menu item: "Watchlist Manager->Business Areas->Create Business Area"
    And I see page with title: "Create Business Area"
    And I am on Main Menu

    # --- Processing - SSSMP1VUIO-268, 272 ---
    And I assert that menu item: "Watchlist Manager->Processing->Batch Processing" "is" available
    And I open menu item: "Watchlist Manager->Processing->Batch Processing"
    And I see page with title: "Batch Processing"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Processing->Business Area processing" "is" available
    And I open menu item: "Watchlist Manager->Processing->Business Area processing"
    And I see page with title: "Business Area Processing"
    And I click button with label: "Cancel"
    And I am on Main Menu

    # --- Ad hoc Lookup ---
    And I assert that menu item: "Watchlist Manager->Ad hoc Lookup" "is" available
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I see page with title: "Ad hoc Lookup"
    And I am on Main Menu

  # ==========================================================================
  # WORKFLOW CONFIGURATOR
  # Referenced in: SSSMP1VUIO-272 (IT Admin has partial access)
  # (all investigator/supervisor users do NOT have access)
  # ==========================================================================
  Scenario: Verify ALL Workflow Configurator menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    And I assert that menu item: "Workflow Configurator->Workflows" "is" available
    And I open menu item: "Workflow Configurator->Workflows"
    And I see page with title: "Workflow List"
    And I am on Main Menu

    And I assert that menu item: "Workflow Configurator->Import Workflows" "is" available
    And I open menu item: "Workflow Configurator->Import Workflows"
    And I see page with title: "Workflow Import/Export"
    And I am on Main Menu

    And I assert that menu item: "Workflow Configurator->Export Workflows" "is" available
    And I open menu item: "Workflow Configurator->Export Workflows"
    And I see page with title: "Workflow Export"
    And I am on Main Menu

    And I assert that menu item: "Workflow Configurator->Merge Workflows" "is" available
    And I open menu item: "Workflow Configurator->Merge Workflows"
    And I see page with title: "Workflow Merge"
    And I am on Main Menu

    And I assert that menu item: "Workflow Configurator->Consistency Checking Tools" "is" available
    And I open menu item: "Workflow Configurator->Consistency Checking Tools"
    And I see page with title: "Consistency Checking Tools"
    And I am on Main Menu

    And I assert that menu item: "Workflow Configurator->Reload Workflows" "is" available
    And I am on Main Menu

  # ==========================================================================
  # APPLICATION BUILDER
  # Referenced in: SSSMP1VUIO-272 (IT Admin has partial access)
  # (all investigator/supervisor users do NOT have access)
  # ==========================================================================
  Scenario: Verify ALL Application Builder menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    And I assert that menu item: "Application Builder->View All Applications" "is" available
    And I open menu item: "Application Builder->View All Applications"
    And I see page with title: "Application List"
    And I am on Main Menu

    And I assert that menu item: "Application Builder->Import Application" "is" available
    And I open menu item: "Application Builder->Import Application"
    And I see page with title: "Upload"
    And I am on Main Menu

    And I assert that menu item: "Application Builder->Reload Applications" "is" available
    And I am on Main Menu

    And I assert that menu item: "Application Builder->SQL Test Results" "is" available
    And I open menu item: "Application Builder->SQL Test Results"
    And I am on Main Menu

    And I assert that menu item: "Application Builder->Application Parameters" "is" available
    And I open menu item: "Application Builder->Application Parameters"
    And I see page with title: "Application Parameters"
    And I am on Main Menu

    And I assert that menu item: "Application Builder->Dashboard Manager" "is" available
    And I open menu item: "Application Builder->Dashboard Manager"
    And I see page with title: "Dashboard Manager"
    And I am on Main Menu

  # ==========================================================================
  # COMMAND AND CONTROL
  # Referenced in: SSSML1VUIO-263, 264, 213, 237, 1649, 1650, SSSMP1VUIO-229,
  #                262, 265, 266, 267, 268, 269, 270, 271, 272, 1361, 1362, 1635,
  #                1636, 1637, 1638, 1640, 1641, 1642, 1643, 1644, 1645, 1646, 1647, 1650
  # (all investigator/supervisor users do NOT have access)
  # ==========================================================================
  Scenario: Verify ALL Command And Control menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    And I assert that menu item: "Command And Control->Configuration" "is" available
    And I open menu item: "Command And Control->Configuration"
    And I see page with title: "Command And Control"
    And I am on Main Menu

    And I assert that menu item: "Command And Control->Report Builder" "is" available
    And I open menu item: "Command And Control->Report Builder"
    And I see page with title: "Report Builder"
    And I am on Main Menu

    And I assert that menu item: "Command And Control->Metric Jobs" "is" available
    And I open menu item: "Command And Control->Metric Jobs"
    And I see page with title: "Metric Populator Jobs"
    And I am on Main Menu

  # ==========================================================================
  # SERVICES MANAGER
  # Referenced in: SSSML1VUIO-263, 264, 213, 237, 1649, 1650, SSSMP1VUIO-229,
  #                262, 265, 266, 267, 268, 269, 270, 271, 272, 1361, 1362, 1635,
  #                1636, 1637, 1638, 1640, 1641, 1642, 1643, 1644, 1645, 1646, 1647, 1650
  # (all investigator/supervisor users do NOT have access)
  # ==========================================================================
  Scenario: Verify ALL Services Manager menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    And I assert that menu item: "Services Manager->Services Configuration" "is" available
    And I open menu item: "Services Manager->Services Configuration"
    And I see page with title: "Services Manager"
    And I am on Main Menu

    And I assert that menu item: "Services Manager->Send Test Message" "is" available
    And I open menu item: "Services Manager->Send Test Message"
    And I see page with title: "Send Real-Time Message"
    And I am on Main Menu

    And I assert that menu item: "Services Manager->Error Log" "is" available
    And I open menu item: "Services Manager->Error Log"
    And I see page with title: "Services Manager Error Log"
    And I am on Main Menu

    And I assert that menu item: "Services Manager->Acquisition Progress" "is" available
    And I open menu item: "Services Manager->Acquisition Progress"
    And I see page with title: "Acquisition Progress"
    And I am on Main Menu

  # ==========================================================================
  # COMPLIANCE SIMULATION
  # Referenced in: SSSML1VUIO-263, 264, 213, 237, 1649, 1650, SSSMP1VUIO-229,
  #                262, 265, 266, 267, 268, 269, 270, 271, 272, 1361, 1362, 1635,
  #                1636, 1637, 1638, 1640, 1641, 1642, 1643, 1644, 1645, 1646, 1647, 1650
  # (all investigator/supervisor users do NOT have access)
  # ==========================================================================
  Scenario: Verify Compliance Simulation menu option is accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu

    And I assert that menu item: "Compliance Simulation" "is" available
    And I am on Main Menu

  # ==========================================================================
  # SNB_IT_ADMIN - specific menu access
  # Based on SSSMP1VUIO-272 Scenario 2
  # snb_it_admin has Administration (except Queuing and Routing) + partial
  # Application Builder + partial Workflow Configurator + full WLM
  # ==========================================================================
  Scenario: Verify snb_it_admin can access all expected menu items
    When I log into NetReveal as "snb_it_admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | Administration->Authentication->Users                   | True | False |
      | Administration->Authentication->Create User             | True | False |
      | Administration->Authentication->Groups                  | True | False |
      | Administration->Authentication->Create Group            | True | False |
      | Administration->Authentication->Home Page Editor        | True | False |
      | Administration->Authentication->LDAP Servers            | True | False |
      | Administration->User Monitoring->User Trace Results     | True | False |
      | Administration->Authorisation->Roles                    | True | False |
      | Administration->Authorisation->Permission Editor        | True | False |
      | Administration->Authorisation->Domains                  | True | False |
      | Administration->Authorisation->Organizational Units     | True | False |
      | Administration->Auditing->Audit Log Search              | True | False |
      | Administration->Auditing->Audit Configuration           | True | False |
      | Administration->Auditing->User Summary                  | True | False |
      | Administration->Auditing->Permission Analysis           | True | False |
      | Administration->Auditing->Role Analysis                 | True | False |
      | Administration->Security->Security Classifications      | True | False |
      | Administration->Security->Authentication Control        | True | False |
      | Administration->Session Management->Active Sessions     | True | False |
      | Administration->Session Management->Session Parameters  | True | False |
      | Administration->Scheduler->Job Schedules                | True | False |
      | Administration->Connectivity->Dynamic DataSources       | True | False |
      | Administration->Connectivity->DataSource Parameters     | True | False |
      | Administration->Connectivity->External Connectors       | True | False |
      | Administration->Maintenance->Account Statuses           | True | False |
      | Administration->Maintenance->Product Source Types       | True | False |
      | Administration->Maintenance->Branches                   | True | False |
      | Administration->Maintenance->Countries                  | True | False |
      | Administration->Maintenance->Currencies                 | True | False |
      | Administration->Maintenance->Customer Statuses          | True | False |
      | Administration->Maintenance->Customer Types             | True | False |
      | Administration->Maintenance->Lookup List                | True | False |
      | Administration->Maintenance->Lookup Range List          | True | False |
      | Administration->Maintenance->Transaction Types          | True | False |
      | Administration->System->Installed Modules               | True | False |
      | Administration->System->System Parameters               | True | False |
      | Administration->System->Licencing                       | True | False |
      | Administration->Config Management->Menu Editor          | True | False |
      | Administration->Config Management->Import Configuration | True | False |
      | Administration->Config Management->Export Configuration | True | False |
      | Administration->Operations->Lock Manager                | True | False |
      | Administration->Operations->System Metrics              | True | False |
      | Administration->Operations->Server States               | True | False |
      | Administration->Operations->User Activity Traces        | True | False |
      | Administration->Operations->Tracing Parameters          | True | False |
      | Administration->Operations->Database Release History    | True | False |
      | Administration->Operations->Login Notices               | True | False |
      | Administration->Batch Process Monitor                   | True | False |
      | Application Builder->Import Application                 | True | False |
      | Application Builder->Reload Applications                | True | False |
      | Application Builder->SQL Test Results                   | True | False |
      | Workflow Configurator->Import Workflows                 | True | False |
      | Workflow Configurator->Export Workflows                 | True | False |
      | Workflow Configurator->Reload Workflows                 | True | False |
      | My Work                                                 | False | False |
      | Group Work                                              | False | False |
      | Back Office                                             | False | False |
      | Administration->Queuing and Routing                     | False | False |
      | Scenario Manager - IETWLMTF                             | False | False |
      | Scenario Manager - IETWLMSP                             | False | False |
      | Services Manager                                        | False | False |
      | Command And Control                                     | False | False |
      | Compliance Simulation                                   | False | False |

  # ==========================================================================
  # NON_SSU_ADMIN - specific menu access
  # Based on SSSMP1VUIO-268 Scenario 2 & 3
  # non_ssu_admin has Administration->Queuing and Routing + full WLM
  # (NO My Work, Group Work, Back Office, main Administration sections)
  # ==========================================================================
  Scenario: Verify non_ssu_admin can access all expected menu items
    When I log into NetReveal as "non_ssu_admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | Administration->Queuing and Routing->Manage Queues          | True | False |
      | Administration->Queuing and Routing->Manage My Queues        | True | False |
      | Administration->Queuing and Routing->Manage Subscribers      | True | False |
      | Administration->Queuing and Routing->Manage Workflow Rules   | True | False |
      | Administration->Queuing and Routing->Manage Expressions      | True | False |
      | Administration->Queuing and Routing->Import Configuration    | True | False |
      | Administration->Queuing and Routing->Export Configuration    | True | False |
      | Watchlist Manager->Lists->Standard Lists                     | True | False |
      | Watchlist Manager->Lists->Worldcheck                         | True | False |
      | Watchlist Manager->Administration->Model Repository          | True | False |
      | Watchlist Manager->Administration->Data Source Manager       | True | False |
      | Watchlist Manager->Administration->Data Source Checks        | True | False |
      | Watchlist Manager->Administration->Data Labels               | True | False |
      | Watchlist Manager->Administration->Export WLM config         | True | False |
      | Watchlist Manager->Administration->Import WLM config         | True | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager | True | False |
      | Watchlist Manager->Administration->Check Reason Manager      | True | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets | True | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules | True | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules | True | False |
      | Watchlist Manager->Administration->Text Normalization Test   | True | False |
      | Watchlist Manager->Administration->Normalization Manager     | True | False |
      | Watchlist Manager->Administration->View Coverage Report      | True | False |
      | Watchlist Manager->Business Areas->Business Area Listing     | True | False |
      | Watchlist Manager->Business Areas->Create Business Area      | True | False |
      | Watchlist Manager->Processing->Batch Processing              | True | False |
      | Watchlist Manager->Processing->Business Area processing      | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules    | True | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups   | True | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker | True | False |
      | My Work                               | False | False |
      | Group Work                            | False | False |
      | Back Office                           | False | False |
      | Administration->Authentication        | False | False |
      | Administration->Authorisation         | False | False |
      | Administration->User Monitoring       | False | False |
      | Administration->Auditing              | False | False |
      | Administration->Session Management    | False | False |
      | Administration->Security              | False | False |
      | Administration->Schedulers            | False | False |
      | Administration->Connectivity          | False | False |
      | Administration->Config Management     | False | False |
      | Administration->Batch Process Monitor | False | False |
      | Administration->Operations            | False | False |
      | Application Builder                   | False | False |
      | Workflow Configurator                 | False | False |
      | Scenario Manager - IETWLMTF           | False | False |
      | Scenario Manager - IETWLMSP           | False | False |
      | Services Manager                      | False | False |
      | Command And Control                   | False | False |
      | Compliance Simulation                 | False | False |

  # ==========================================================================
  # SSU_ADMIN - specific menu access
  # Based on SSSMP1VUIO-269
  # ssu_admin has Administration->Queuing and Routing + WLM->Match Exclusion
  # (NO My Work, Group Work, Back Office, main Administration sections,
  #  NO WLM->Administration, WLM->Lists->Worldcheck, WLM->Business Areas, WLM->Processing)
  # ==========================================================================
  Scenario: Verify ssu_admin can access all expected menu items
    When I log into NetReveal as "ssu_admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | Administration->Queuing and Routing->Manage Queues          | True | False |
      | Administration->Queuing and Routing->Manage My Queues        | True | False |
      | Administration->Queuing and Routing->Manage Subscribers      | True | False |
      | Administration->Queuing and Routing->Manage Workflow Rules   | True | False |
      | Administration->Queuing and Routing->Manage Expressions      | True | False |
      | Administration->Queuing and Routing->Import Configuration    | True | False |
      | Administration->Queuing and Routing->Export Configuration    | True | False |
      | Administration->Queuing and Routing->Reload Configuration    | True | False |
      | Watchlist Manager->Lists->Standard Lists                     | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules    | True | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups   | True | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker | True | False |
      | My Work                                  | False | False |
      | Group Work                               | False | False |
      | Back Office                              | False | False |
      | Administration->Authentication           | False | False |
      | Administration->Authorisation            | False | False |
      | Administration->User Monitoring          | False | False |
      | Administration->Auditing                 | False | False |
      | Administration->Session Management       | False | False |
      | Administration->Security                 | False | False |
      | Administration->Schedulers               | False | False |
      | Administration->Connectivity             | False | False |
      | Administration->Config Management        | False | False |
      | Administration->Batch Process Monitor    | False | False |
      | Administration->Operations               | False | False |
      | Application Builder                      | False | False |
      | Workflow Configurator                    | False | False |
      | Watchlist Manager->Administration        | False | False |
      | Watchlist Manager->Lists->Worldcheck     | False | False |
      | Watchlist Manager->Business Areas        | False | False |
      | Watchlist Manager->Processing            | False | False |
      | Scenario Manager - IETWLMTF              | False | False |
      | Scenario Manager - IETWLMSP              | False | False |
      | Services Manager                         | False | False |
      | Command And Control                      | False | False |
      | Compliance Simulation                    | False | False |


