#mvn clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SNB_AdminMenuAllOptions -Dheadless=false

@snb_apps_93
@SNB_AdminMenuAllOptions
@snb_apps_93_006
@smoketesting

Feature: SNB Admin - Consolidated Menu Options Smoke Test

  Background:
    Given I open NetReveal Environment

  Scenario: Verify ALL menu options exist - using single admin login (My Work section)
    When I log into NetReveal as "admin"
    And I am on Main Menu

    # --- MY WORK ---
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

  Scenario: Verify ALL menu options exist - using single admin login (Group Work + Back Office + Dashboards)
    When I log into NetReveal as "admin"
    And I am on Main Menu

    # --- GROUP WORK ---
    And I assert that menu item: "Group Work->All Alerts" "is" available
    And I open menu item: "Group Work->All Alerts"
    And I see page with title: "Search Alerts"
    And I am on Main Menu

    And I assert that menu item: "Group Work->All Cases" "is" available
    And I open menu item: "Group Work->All Cases"
    And I see page with title: "Search All Cases"
    And I am on Main Menu

    And I assert that menu item: "Group Work->Transaction Worklist" "is" available
    And I open menu item: "Group Work->Transaction Worklist"
    And I see page with title: "Transaction Worklist"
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

    # Query Team menu item - tested per SSSMP1VUIO-267
    And I assert that menu item: "Group Work->Query Team Alert Search" "is" available
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am on Main Menu

    # --- BACK OFFICE ---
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

    # --- DASHBOARDS ---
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

  Scenario: Verify ALL menu options exist - using single admin login (Administration section)
    When I log into NetReveal as "admin"
    And I am on Main Menu

    # --- ADMINISTRATION > Authentication (tested per SSSMP1VUIO-272 IT Admin) ---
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

    # --- ADMINISTRATION > User Monitoring ---
    And I assert that menu item: "Administration->User Monitoring->User Trace Results" "is" available
    And I open menu item: "Administration->User Monitoring->User Trace Results"
    And I see page with title: "User Trace Results"
    And I am on Main Menu

    # --- ADMINISTRATION > Authorisation ---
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

    # --- ADMINISTRATION > Auditing ---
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

    And I assert that menu item: "Administration->Auditing->Role Analysis" "is" available
    And I open menu item: "Administration->Auditing->Role Analysis"
    And I see page with title: "Role Analysis"
    And I am on Main Menu

    # --- ADMINISTRATION > Security ---
    And I assert that menu item: "Administration->Security->Security Classifications" "is" available
    And I open menu item: "Administration->Security->Security Classifications"
    And I see page with title: "Security Classifications"
    And I am on Main Menu

    And I assert that menu item: "Administration->Security->Authentication Control" "is" available
    And I open menu item: "Administration->Security->Authentication Control"
    And I see page with title: "Authentication Control"
    And I am on Main Menu

    # --- ADMINISTRATION > Session Management ---
    And I assert that menu item: "Administration->Session Management->Active Sessions" "is" available
    And I open menu item: "Administration->Session Management->Active Sessions"
    And I see page with title: "Active Sessions"
    And I am on Main Menu

    And I assert that menu item: "Administration->Session Management->Session Parameters" "is" available
    And I open menu item: "Administration->Session Management->Session Parameters"
    And I see page with title: "Session Parameters"
    And I am on Main Menu

    # --- ADMINISTRATION > Scheduler ---
    And I assert that menu item: "Administration->Scheduler->Job Schedules" "is" available
    And I open menu item: "Administration->Scheduler->Job Schedules"
    And I see page with title: "Job Schedules"
    And I am on Main Menu

    # --- ADMINISTRATION > Maintenance ---
    And I assert that menu item: "Administration->Maintenance->Account Statuses" "is" available
    And I open menu item: "Administration->Maintenance->Account Statuses"
    And I see page with title: "Account Statuses"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Countries" "is" available
    And I open menu item: "Administration->Maintenance->Countries"
    And I see page with title: "Countries"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Currencies" "is" available
    And I open menu item: "Administration->Maintenance->Currencies"
    And I see page with title: "Currencies"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Lookup List" "is" available
    And I open menu item: "Administration->Maintenance->Lookup List"
    And I see page with title: "Lookup Types"
    And I am on Main Menu

    And I assert that menu item: "Administration->Maintenance->Transaction Types" "is" available
    And I open menu item: "Administration->Maintenance->Transaction Types"
    And I see page with title: "Transaction Types"
    And I am on Main Menu

    # --- ADMINISTRATION > Config Management ---
    And I assert that menu item: "Administration->Config Management->Menu Editor" "is" available
    And I open menu item: "Administration->Config Management->Menu Editor"
    And I see page with title: "Menu Editor"
    And I am on Main Menu

    And I assert that menu item: "Administration->Config Management->Export Configuration" "is" available
    And I open menu item: "Administration->Config Management->Export Configuration"
    And I see page with title: "Base Platform Configuration Export"
    And I am on Main Menu

    # --- ADMINISTRATION > Operations ---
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

    And I assert that menu item: "Administration->Operations->Login Notices" "is" available
    And I open menu item: "Administration->Operations->Login Notices"
    And I see page with title: "Login Notices"
    And I am on Main Menu

    # --- ADMINISTRATION > Batch Process Monitor ---
    And I assert that menu item: "Administration->Batch Process Monitor" "is" available
    And I open menu item: "Administration->Batch Process Monitor"
    And I see page with title: "Batch Processes"
    And I am on Main Menu

    # --- ADMINISTRATION > Queuing and Routing (tested per SSSMP1VUIO-268 NonSSUAdmin / SSSMP1VUIO-269 SSUAdmin) ---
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

  Scenario: Verify ALL menu options exist - using single admin login (Watchlist Manager section)
    When I log into NetReveal as "admin"
    And I am on Main Menu

    # --- WATCHLIST MANAGER > Lists ---
    And I assert that menu item: "Watchlist Manager->Lists->Standard Lists" "is" available
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I see page with title: "Standard List Manager"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Lists->Worldcheck" "is" available
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I see page with title: "Worldcheck List Manager"
    And I am on Main Menu

    # --- WATCHLIST MANAGER > Administration (tested per SSSMP1VUIO-268 NonSSUAdmin, SSSMP1VUIO-272 ITAdmin) ---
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

    # --- WATCHLIST MANAGER > Match Exclusion (tested per SSSMP1VUIO-268, 269, 272) ---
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

    # --- WATCHLIST MANAGER > Business Areas ---
    And I assert that menu item: "Watchlist Manager->Business Areas->Business Area Listing" "is" available
    And I open menu item: "Watchlist Manager->Business Areas->Business Area Listing"
    And I see page with title: "Business Area Listing"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Business Areas->Create Business Area" "is" available
    And I open menu item: "Watchlist Manager->Business Areas->Create Business Area"
    And I see page with title: "Create Business Area"
    And I am on Main Menu

    # --- WATCHLIST MANAGER > Processing ---
    And I assert that menu item: "Watchlist Manager->Processing->Batch Processing" "is" available
    And I open menu item: "Watchlist Manager->Processing->Batch Processing"
    And I see page with title: "Batch Processing"
    And I am on Main Menu

    And I assert that menu item: "Watchlist Manager->Processing->Business Area processing" "is" available
    And I open menu item: "Watchlist Manager->Processing->Business Area processing"
    And I see page with title: "Business Area Processing"
    And I click button with label: "Cancel"
    And I am on Main Menu

    # --- WATCHLIST MANAGER > Ad hoc Lookup ---
    And I assert that menu item: "Watchlist Manager->Ad hoc Lookup" "is" available
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I see page with title: "Ad hoc Lookup"
    And I am on Main Menu

  Scenario: Verify ALL menu options exist - using single admin login (Workflow / App Builder / Cmd&Control)
    When I log into NetReveal as "admin"
    And I am on Main Menu

    # --- WORKFLOW CONFIGURATOR (tested per SSSMP1VUIO-272 ITAdmin) ---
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

    # --- APPLICATION BUILDER (tested per SSSMP1VUIO-272 ITAdmin) ---
    And I assert that menu item: "Application Builder->View All Applications" "is" available
    And I open menu item: "Application Builder->View All Applications"
    And I see page with title: "Application List"
    And I am on Main Menu

    And I assert that menu item: "Application Builder->Import Application" "is" available
    And I open menu item: "Application Builder->Import Application"
    And I see page with title: "Upload"
    And I am on Main Menu

    And I assert that menu item: "Application Builder->Application Parameters" "is" available
    And I open menu item: "Application Builder->Application Parameters"
    And I see page with title: "Application Parameters"
    And I am on Main Menu

    And I assert that menu item: "Application Builder->Dashboard Manager" "is" available
    And I open menu item: "Application Builder->Dashboard Manager"
    And I see page with title: "Dashboard Manager"
    And I am on Main Menu

    # --- COMMAND AND CONTROL ---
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

    # --- SERVICES MANAGER ---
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

