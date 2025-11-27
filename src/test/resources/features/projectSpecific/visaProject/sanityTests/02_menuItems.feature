#mvn clean verify -Dtags="@Visa_Permissions" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Permissions
@Visa_Sanity

Feature: Test of accessibility of NetReveal menu items for users

  Background:
    Given I open NetReveal Environment

  @MenuItemsAreAvailableAsExpected
  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    @Visa_MenuItems_Admin
    Examples:
      | user  | page                                                                     | title                                | isItemAvailable | isStepActive |
  #My Work
      | admin | My Work->Home                                                            | Home Page                            | is              | is not       |
                  # My Alerts
      | admin | My Work->My Alerts                                                       |                                      | is              | is not       |
      | admin | My Work->My Alerts->My Active Alerts                                     | My Alerts                            | is              | is           |
      | admin | My Work->My Alerts->Create Alert                                         | Create Alert                         | is              | is           |
                  # Get Next SP Alert
      | admin | My Work->Get Next SP Alert                                               |                                      | is              | is           |
                  # Get Next TF Alert
      | admin | My Work->Get Next TF Alert                                               |                                      | is              | is           |
                  # My Cases
      | admin | My Work->My Cases                                                        |                                      | is              | is not       |
      | admin | My Work->My Cases->My Active Cases                                       | My Cases                             | is              | is           |
      | admin | My Work->My Cases->Create Case                                           | Create Case                          | is              | is           |
                  # My Minor Groups
      | admin | My Work->My Minor Groups                                                 |                                      | is              | is not       |
      | admin | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                      | is              | is           |
      | admin | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                   | is              | is           |
                  # My Tasks
      | admin | My Work->My Tasks                                                        |                                      | is              | is not       |
      | admin | My Work->My Tasks->Daily View                                            | My Tasks                             | is              | is           |
      | admin | My Work->My Tasks->Weekly View                                           | My Tasks                             | is              | is           |
      | admin | My Work->My Tasks->Overdue                                               | My Tasks                             | is              | is           |
                  # My Delegated Tasks
      | admin | My Work->My Delegated Tasks                                              |                                      | is              | is not       |
      | admin | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                   | is              | is           |
      | admin | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                   | is              | is           |
      | admin | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                   | is              | is           |
                  # My Notifications
      | admin | My Work->My Notifications                                                |                                      | is              | is not       |
#      | admin | My Work->My Notifications->Inbox                                         | Notifications                            | is not          | is not       |
      | admin | My Work->My Notifications->Sent Items                                    | Notifications                        | is              | is           |
      | admin | My Work->My Notifications->Deleted Items                                 | Notifications                        | is              | is           |
    #Group Work
      | admin | Group Work                                                               |                                      | is              | is not       |
      | admin | Group Work->All Alerts                                                   | Search Alerts                        | is              | is           |
      | admin | Group Work->Alerting Subjects                                            | Alerting Subjects                    | is              | is           |
      | admin | Group Work->All Screening Batches                                        | All Screening Batches                | is              | is           |
#      | admin | Group Work->Acquisition Progress                                         | Acquisition Progress                     | no              | is not       |
      | admin | Group Work->All Minor Groups                                             | Search Minor Groups                  | is              | is           |
      | admin | Group Work->All Cases                                                    | Search All Cases                     | is              | is           |
      | admin | Group Work->Transaction Worklist                                         | Transaction Worklist                 | is              | is           |
    #Back Office
                  # Subjects
      | admin | Back Office                                                              |                                      | is              | is not       |
      | admin | Back Office->Subjects->Customers                                         | Search Subjects                      | is              | is           |
      | admin | Back Office->Subjects->Associated Parties                                | Search Subjects                      | is              | is           |
      | admin | Back Office->Subjects->Counterparties                                    | Search Subjects                      | is              | is           |
      | admin | Back Office->Transactions                                                | Search Transactions                  | is              | is           |
      | admin | Back Office->Cards                                                       | Search Cards                         | is              | is           |
      | admin | Back Office->Events                                                      | Search Events                        | is not          | is not       |
      | admin | Back Office->Accounts                                                    | Search Accounts                      | is              | is           |
    #Dashboards
      | admin | Dashboards                                                               |                                      | is              | is not       |
      | admin | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                     | is              | is           |
      | admin | Dashboards->Sanction & PEP MIS Alerts                                    | Sanction & PEP MIS                   | is              | is           |
#      | admin | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is              | is           |
    #Administration
      | admin | Administration                                                           |                                      | is              | is not       |
                  # Authentication
      | admin | Administration->Authentication                                           |                                      | is              | is not       |
      | admin | Administration->Authentication->Users                                    | Users                                | is              | is           |
      | admin | Administration->Authentication->Create User                              | Create User                          | is              | is           |
      | admin | Administration->Authentication->Groups                                   | Groups                               | is              | is           |
      | admin | Administration->Authentication->Create Group                             | Create Group                         | is              | is           |
      | admin | Administration->Authentication->Home Page Editor                         | Home Page Editor                     | is              | is           |
      | admin | Administration->Authentication->LDAP Servers                             | LDAP Server List                     | is              | is           |
                  # User Monitoring
      | admin | Administration->User Monitoring                                          |                                      | is              | is not       |
      | admin | Administration->User Monitoring->User Trace Results                      | User Trace Results                   | is              | is           |
                  # Authorisation
      | admin | Administration->Authorisation                                            |                                      | is              | is not       |
      | admin | Administration->Authorisation->Roles                                     | Roles                                | is              | is           |
      | admin | Administration->Authorisation->Permission Editor                         | Permission Editor                    | is              | is           |
      | admin | Administration->Authorisation->Domains                                   | Domains                              | is              | is           |
#      | admin | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is              | is           |
                  # Auditing
#      | admin | Administration->Auditing                                                 |                                          | is              | is not       |
      | admin | Administration->Auditing->Audit Log Search                               | Audit Log Search                     | is              | is           |
      | admin | Administration->Auditing->Audit Configuration                            | Audit Configuration                  | is              | is           |
      | admin | Administration->Auditing->User Summary                                   | User Summary                         | is              | is           |
#      | admin | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is              | is           |
      | admin | Administration->Auditing->Role Analysis                                  | Role Analysis                        | is              | is           |
                  # Security
      | admin | Administration->Security                                                 |                                      | is              | is not       |
      | admin | Administration->Security->Security Classifications                       | Security Classifications             | is              | is           |
      | admin | Administration->Security->Authentication Control                         | Authentication Control               | is              | is           |
                  # Session Management
      | admin | Administration->Session Management                                       |                                      | is              | is not       |
      | admin | Administration->Session Management->Active Sessions                      | Active Sessions                      | is              | is           |
      | admin | Administration->Session Management->Session Parameters                   | Session Parameters                   | is              | is           |
                  # Scheduler
      | admin | Administration->Scheduler                                                |                                      | is              | is not       |
      | admin | Administration->Scheduler->Job Schedules                                 | Job Schedules                        | is              | is           |
                  # Connectivity
      | admin | Administration->Connectivity                                             |                                      | is              | is not       |
                  # Maintenance
      | admin | Administration->Maintenance                                              |                                      | is              | is not       |
      | admin | Administration->Maintenance->Account Statuses                            | Account Statuses                     | is              | is           |
      | admin | Administration->Maintenance->Product Source Types                        | Product Source Types                 | is              | is           |
      | admin | Administration->Maintenance->Branches                                    | Branches                             | is              | is           |
      | admin | Administration->Maintenance->Countries                                   | Countries                            | is              | is           |
      | admin | Administration->Maintenance->Currencies                                  | Currencies                           | is              | is           |
      | admin | Administration->Maintenance->Customer Statuses                           | Customer Statuses                    | is              | is           |
      | admin | Administration->Maintenance->Customer Types                              | Customer Types                       | is              | is           |
      | admin | Administration->Maintenance->Lookup List                                 | Lookup Types                         | is              | is           |
      | admin | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                   | is              | is           |
      | admin | Administration->Maintenance->Transaction Types                           | Transaction Types                    | is              | is           |
                  # System
      | admin | Administration->System                                                   |                                      | is              | is not       |
      #| admin | Administration->System->Installed Modules                                | Installed Modules                   | is           | is       |
      #| admin | Administration->System->System Parameters                                | System Parameters                   | is           | is       |
      #| admin | Administration->System->Licencing                                        | Licencing                           | is           | is       |
                  # Config Management
      | admin | Administration->Config Management                                        |                                      | is              | is not       |
      | admin | Administration->Config Management->Menu Editor                           | Menu Editor                          | is              | is           |
      | admin | Administration->Config Management->Import Configuration                  | Configuration                        | is              | is           |
      | admin | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export   | is              | is           |
                  # Operations
      | admin | Administration->Operations                                               |                                      | is              | is not       |
      | admin | Administration->Operations->Lock Manager                                 | Lock Manager                         | is              | is           |
      | admin | Administration->Operations->System Metrics                               | System Metrics                       | is              | is           |
      | admin | Administration->Operations->Server States                                | Server States                        | is              | is           |
      | admin | Administration->Operations->User Activity Traces                         | User Activity Traces                 | is              | is           |
      | admin | Administration->Operations->Tracing Parameters                           | Tracing Parameters                   | is              | is           |
      | admin | Administration->Operations->Database Release History                     | Database Release History             | is              | is           |
      | admin | Administration->Operations->Login Notices                                | Login Notices                        | is              | is           |
                  # Batch Process Monitor
      | admin | Administration->Batch Process Monitor                                    | Batch Processes                      | is              | is           |
                  # Queuing and Routing
      | admin | Administration->Queuing and Routing                                      |                                      | is              | is not       |
      #| admin | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not       | is not   |
      #| admin | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not       | is not   |
      #| admin | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not       | is not   |
      #| admin | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not       | is not   |
      #| admin | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not       | is not   |
      #| admin | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not       | is not   |
    #Command And Control
      | admin | Command And Control                                                      |                                      | is              | is not       |
      | admin | Command And Control->Configuration                                       | Command And Control                  | is              | is           |
      | admin | Command And Control->Export Configuration                                | Command And Control                  | is              | is           |
      | admin | Command And Control->Import Configuration                                | Import Configuration                 | is              | is           |
      | admin | Command And Control->Reload Configuration                                |                                      | is              | is not       |
      | admin | Command And Control->Report Builder                                      | Report Builder                       | is              | is           |
      | admin | Command And Control->Metric Jobs                                         | Metric Populator Jobs                | is              | is           |
    #Workflow Configurator
      | admin | Workflow Configurator                                                    |                                      | is              | is not       |
      | admin | Workflow Configurator->Workflows                                         | Workflow List                        | is              | is           |
      | admin | Workflow Configurator->Import Workflows                                  | Workflow Import/Export               | is              | is           |
      | admin | Workflow Configurator->Export Workflows                                  | Workflow Export                      | is              | is           |
      | admin | Workflow Configurator->Merge Workflows                                   | Workflow Merge                       | is              | is           |
      | admin | Workflow Configurator->Reload Workflows                                  |                                      | is              | is           |
      | admin | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools           | is              | is           |
    #Services Manager
      | admin | Services Manager                                                         |                                      | is              | is not       |
      | admin | Services Manager->Services Configuration                                 | Services Manager                     | is              | is           |
      | admin | Services Manager->Import Configuration                                   | Import Configuration                 | is              | is           |
      | admin | Services Manager->Export Configuration                                   | Services Manager                     | is              | is           |
      | admin | Services Manager->Reload Configuration                                   |                                      | is              | is not       |
      | admin | Services Manager->Send Test Message                                      | Send Real-Time Message               | is              | is           |
      | admin | Services Manager->Error Log                                              | Services Manager Error Log           | is              | is           |
      | admin | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details        | is              | is           |
      | admin | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details        | is              | is           |
      | admin | Services Manager->Acquisition Progress                                   | Acquisition Progress                 | is              | is           |
    #Scenario Manager
      | admin | Scenario Manager                                                         |                                      | is              | is not       |
      | admin | Scenario Manager->Scenario Manager                                       | Configurations                       | is              | is           |
      | admin | Scenario Manager->Scenario Manager Lists                                 | Top Level Configurations             | is              | is           |
      | admin | Scenario Manager->System Log                                             | System Log                           | is              | is           |
      | admin | Scenario Manager->Bulk Operations                                        | SM Bulk Operations - List Operations | is              | is           |
#    #Scenario Manager - IETWLMTF
#      | admin | Scenario Manager - IETWLMTF                                              |                                          | is              | is not       |
#      | admin | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is              | is           |
#     | admin | Scenario Manager - IETWLMTF->Scenario Manager Lists                      | Top Level Configurations                 | is              | is           |
#      | admin | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is              | is           |
#    | admin | Scenario Manager - IETWLMTF->Bulk Operations                             | SM Bulk Operations - List Operations     | is              | is           |
    #Application Builder
      | admin | Application Builder                                                      |                                      | is              | is not       |
      | admin | Application Builder->View All Applications                               | Application List                     | is              | is           |
      | admin | Application Builder->New Application                                     | Application : Create                 | is              | is           |
      | admin | Application Builder->Wizards->Section Generator                          | Generate Section                     | is              | is           |
      | admin | Application Builder->Wizards->Field Generator                            | Generate Fields                      | is              | is           |
      | admin | Application Builder->Import Application                                  | Upload                               | is              | is           |
      | admin | Application Builder->Application Parameters                              | Application Parameters               | is              | is           |
      | admin | Application Builder->Reload Applications                                 |                                      | is              | is not       |
      | admin | Application Builder->Search->Recently Changed                            | Recently Changed                     | is              | is           |
      | admin | Application Builder->Search->General Search                              | Screen Search                        | is              | is           |
      | admin | Application Builder->Set up->Config Objects                              | Config Objects                       | is              | is           |
      | admin | Application Builder->Set up->Config Params                               | Config Params                        | is              | is           |
      | admin | Application Builder->Set up->App Config                                  | App Config                           | is              | is           |
      | admin | Application Builder->Dashboard Manager                                   | Dashboard Manager                    | is              | is           |
      | admin | Application Builder->SQL Test Results                                    | SQL Test Results                     | is              | is           |
      | admin | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration             | is              | is           |
      | admin | Application Builder->Procedures                                          | Procedures List                      | is              | is           |
      | admin | Application Builder->Application Triggers                                | Application Triggers                 | is              | is           |
    #Watchlist Manager
                  # Lists
      | admin | Watchlist Manager->Lists                                                 |                                      | is              | is not       |
      | admin | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                | is              | is           |
      | admin | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager              | is              | is           |
      | admin | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager               | is              | is           |
      | admin | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager                 | is              | is           |
             # Administration
      | admin | Watchlist Manager->Administration                                        |                                      | is              | is not       |
      | admin | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                          | is              | is           |
      | admin | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report              | is              | is           |
      | admin | Watchlist Manager->Administration->Model Repository                      | Model Repository                     | is              | is           |
      | admin | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                   | is              | is           |
      | admin | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager              | is              | is           |
      | admin | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                   | is              | is           |
      | admin | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager          | is              | is           |
      | admin | Watchlist Manager->Administration->Export WLM Config                     | Export WLM Configuration             | is not          | is not       |
      | admin | Watchlist Manager->Administration->Import WLM Config                     | Import WLM Configuration             | is not          | is not       |
      | admin | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                 | is              | is           |
      | admin | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets              | is              | is           |
      | admin | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules | is              | is           |
      | admin | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules  | is              | is           |
      | admin | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test              | is              | is           |
      | admin | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                | is              | is           |
      | admin | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                  | is              | is           |
      | admin | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag      | is              | is           |
                  # Match Exclusion
      | admin | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                | is              | is           |
      | admin | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions            | is              | is           |
      | admin | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups               | is              | is           |
      | admin | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                      | is              | is not       |
      | admin | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration | is              | is           |
      | admin | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration | is              | is           |
      | admin | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker         | is              | is           |
                  # Synonyms
      | admin | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                        | is              | is           |
      | admin | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration        | is              | is           |
      | admin | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration        | is              | is           |
                  # Business Areas
      | admin | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                | is              | is           |
      | admin | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                 | is              | is           |
                  # Processing
#      | admin | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is              | is           |
      | admin | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                     | is              | is           |
      | admin | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing             | is              | is           |
#      | admin | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is              | is           |
#      | admin | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is              | is           |
                  # Ad hoc Lookup
      | admin | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                        | is              | is           |
                  # Email Admin Table
      | admin | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table            | is              | is           |
                  # Test Message
      | admin | Watchlist Manager->Test Message                                          | Test Message                         | is              | is           |
    #Compliance Simulation
      | admin | Compliance Simulation                                                    |                                      | is              | is not       |
#      | admin | Compliance Simulation->CDD Simulation                                    |                                          | is              | is not       |
#      | admin | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is              | is           |
#      | admin | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is              | is           |

    @MenuItems_1stLineInvestigator
    Examples:
      | user                  | page                                                                     | title                                    | isItemAvailable | isStepActive |
    #My Work
      | test_admin_wfa_all_01 | My Work->Home                                                            | Home Page                                | is              | is           |
             # My Alerts
      | test_admin_wfa_all_01 | My Work->My Alerts                                                       |                                          | is              | is not       |
      | test_admin_wfa_all_01 | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is              | is           |
      | test_admin_wfa_all_01 | My Work->My Alerts->Create Alert                                         | Create Alert                             | is not          | is not       |
             # Get Next SP Alert
      | test_admin_wfa_all_01 | My Work->Get Next SP Alert                                               |                                          | is not          | is not       |
            # Get Next TF Alert
      | test_admin_wfa_all_01 | My Work->Get Next TF Alert                                               |                                          | is not          | is not       |
             # My Cases
      | test_admin_wfa_all_01 | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | My Work->My Cases->My Active Cases                                       | My Cases                                 | is not          | is not       |
      | test_admin_wfa_all_01 | My Work->My Cases->Create Case                                           | Create Case                              | is not          | is not       |
             # My Minor Groups
      | test_admin_wfa_all_01 | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is not          | is not       |
      | test_admin_wfa_all_01 | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is not          | is not       |
             # My Tasks
      | test_admin_wfa_all_01 | My Work->My Tasks                                                        |                                          | is              | is not       |
      | test_admin_wfa_all_01 | My Work->My Tasks->Daily View                                            | My Tasks                                 | is              | is           |
      | test_admin_wfa_all_01 | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is              | is           |
      | test_admin_wfa_all_01 | My Work->My Tasks->Overdue                                               | My Tasks                                 | is              | is           |
             # My Delegated Tasks
      | test_admin_wfa_all_01 | My Work->My Delegated Tasks                                              |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is not          | is not       |
      | test_admin_wfa_all_01 | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is not          | is not       |
      | test_admin_wfa_all_01 | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is not          | is not       |
             # My Notifications
      | test_admin_wfa_all_01 | My Work->My Notifications                                                |                                          | is              | is not       |
      | test_admin_wfa_all_01 | My Work->My Notifications->Inbox                                         | Notifications                            | is              | is           |
      | test_admin_wfa_all_01 | My Work->My Notifications->Sent Items                                    | Notifications                            | is              | is           |
      | test_admin_wfa_all_01 | My Work->My Notifications->Deleted Items                                 | Notifications                            | is              | is           |
    #Group Work
      | test_admin_wfa_all_01 | Group Work                                                               |                                          | is              | is not       |
      | test_admin_wfa_all_01 | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_admin_wfa_all_01 | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      | test_admin_wfa_all_01 | Group Work->All Screening Batches                                        | All Screening Batches                    | is              | is           |
      | test_admin_wfa_all_01 | Group Work->Acquisition Progress                                         | Acquisition Progress                     | is not          | is not       |
      | test_admin_wfa_all_01 | Group Work->All Minor Groups                                             | Search Minor Groups                      | is not          | is not       |
      | test_admin_wfa_all_01 | Group Work->All Cases                                                    | Search All Cases                         | is not          | is not       |
      | test_admin_wfa_all_01 | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is not          | is not       |
    #Back Office
                  # Subjects
      | test_admin_wfa_all_01 | Back Office                                                              |                                          | is              | is not       |
      | test_admin_wfa_all_01 | Back Office->Customers                                                   | Search Subjects                          | is              | is           |
      | test_admin_wfa_all_01 | Back Office->Transactions                                                | Search Transactions                      | is not          | is not       |
      | test_admin_wfa_all_01 | Back Office->Associated Parties                                          | Search Subjects                          | is not          | is not       |
    #Dashboards
      | test_admin_wfa_all_01 | Dashboards                                                               |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is not          | is not       |
      | test_admin_wfa_all_01 | Dashboards->Sanction & PEP MIS Alerts                                    | Sanction & PEP MIS                       | is not          | is not       |
      | test_admin_wfa_all_01 | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
    #Administration
      | test_admin_wfa_all_01 | Administration                                                           |                                          | is not          | is not       |
                  # Authentication
      | test_admin_wfa_all_01 | Administration->Authentication                                           |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Authentication->Users                                    | Users                                    | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Authentication->Create User                              | Create User                              | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Authentication->Groups                                   | Groups                                   | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Authentication->Create Group                             | Create Group                             | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is not          | is not       |
             # User Monitoring
      | test_admin_wfa_all_01 | Administration->User Monitoring                                          |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is not          | is not       |
             # Authorisation
      | test_admin_wfa_all_01 | Administration->Authorisation                                            |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Authorisation->Roles                                     | Roles                                    | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Authorisation->Domains                                   | Domains                                  | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is not          | is not       |
             # Auditing
      | test_admin_wfa_all_01 | Administration->Auditing                                                 |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Auditing->User Summary                                   | User Summary                             | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is not          | is not       |
             # Security
      | test_admin_wfa_all_01 | Administration->Security                                                 |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Security->Security Classifications                       | Security Classifications                 | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Security->Authentication Control                         | Authentication Control                   | is not          | is not       |
             # Session Management
      | test_admin_wfa_all_01 | Administration->Session Management                                       |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Session Management->Active Sessions                      | Active Sessions                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Session Management->Session Parameters                   | Session Parameters                       | is not          | is not       |
             # Scheduler
      | test_admin_wfa_all_01 | Administration->Scheduler                                                |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is not          | is not       |
             # Connectivity
      | test_admin_wfa_all_01 | Administration->Connectivity                                             |                                          | is not          | is not       |
                  # Maintenance
      | test_admin_wfa_all_01 | Administration->Maintenance                                              |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Maintenance->Branches                                    | Branches                                 | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Maintenance->Countries                                   | Countries                                | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Maintenance->Currencies                                  | Currencies                               | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Maintenance->Customer Types                              | Customer Types                           | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is not          | is not       |
                  # System
      | test_admin_wfa_all_01 | Administration->System                                                   |                                          | is not          | is not       |
      #| test_admin_wfa_all_01 | Administration->System->Installed Modules                                | Installed Modules                   | is not          | is not       |
      #| test_admin_wfa_all_01 | Administration->System->System Parameters                                | System Parameters                   | is not          | is not       |
      #| test_admin_wfa_all_01 | Administration->System->Licencing                                        | Licencing                           | is not          | is not       |
                  # Config Management
      | test_admin_wfa_all_01 | Administration->Config Management                                        |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Config Management->Menu Editor                           | Menu Editor                              | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Config Management->Import Configuration                  | Configuration                            | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is not          | is not       |
                  # Operations
      | test_admin_wfa_all_01 | Administration->Operations                                               |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Operations->Lock Manager                                 | Lock Manager                             | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Operations->System Metrics                               | System Metrics                           | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Operations->Server States                                | Server States                            | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Operations->Database Release History                     | Database Release History                 | is not          | is not       |
      | test_admin_wfa_all_01 | Administration->Operations->Login Notices                                | Login Notices                            | is not          | is not       |
                  # Batch Process Monitor
      | test_admin_wfa_all_01 | Administration->Batch Process Monitor                                    | Batch Processes                          | is not          | is not       |
                  # Queuing and Routing
      | test_admin_wfa_all_01 | Administration->Queuing and Routing                                      |                                          | is not          | is not       |
      #| test_admin_wfa_all_01 | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not          | is not       |
      #| test_admin_wfa_all_01 | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not          | is not       |
      #| test_admin_wfa_all_01 | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not          | is not       |
      #| test_admin_wfa_all_01 | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not          | is not       |
      #| test_admin_wfa_all_01 | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not          | is not       |
      #| test_admin_wfa_all_01 | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not          | is not       |
    #Command And Control
      | test_admin_wfa_all_01 | Command And Control                                                      |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Command And Control->Configuration                                       | Command And Control                      | is not          | is not       |
      | test_admin_wfa_all_01 | Command And Control->Export Configuration                                | Command And Control                      | is not          | is not       |
      | test_admin_wfa_all_01 | Command And Control->Import Configuration                                | Import Configuration                     | is not          | is not       |
      | test_admin_wfa_all_01 | Command And Control->Reload Configuration                                |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Command And Control->Report Builder                                      | Report Builder                           | is not          | is not       |
      | test_admin_wfa_all_01 | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is not          | is not       |
    #Workflow Configurator
      | test_admin_wfa_all_01 | Workflow Configurator                                                    |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Workflow Configurator->Workflows                                         | Workflow List                            | is not          | is not       |
      | test_admin_wfa_all_01 | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is not          | is not       |
      | test_admin_wfa_all_01 | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is not          | is not       |
      | test_admin_wfa_all_01 | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is not          | is not       |
      | test_admin_wfa_all_01 | Workflow Configurator->Reload Workflows                                  |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is not          | is not       |
    #Services Manager
      | test_admin_wfa_all_01 | Services Manager                                                         |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Services Manager->Services Configuration                                 | Services Manager                         | is not          | is not       |
      | test_admin_wfa_all_01 | Services Manager->Import Configuration                                   | Import Configuration                     | is not          | is not       |
      | test_admin_wfa_all_01 | Services Manager->Export Configuration                                   | Services Manager                         | is not          | is not       |
      | test_admin_wfa_all_01 | Services Manager->Reload Configuration                                   |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is not          | is not       |
      | test_admin_wfa_all_01 | Services Manager->Error Log                                              | Services Manager Error Log               | is not          | is not       |
      | test_admin_wfa_all_01 | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is not          | is not       |
      | test_admin_wfa_all_01 | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is not          | is not       |
      | test_admin_wfa_all_01 | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is not          | is not       |
    #Scenario Manager - IETWLMSP
      | test_admin_wfa_all_01 | Scenario Manager - IETWLMSP                                              |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_admin_wfa_all_01 | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is not          | is not       |
      | test_admin_wfa_all_01 | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is not          | is not       |
      | test_admin_wfa_all_01 | Scenario Manager - IETWLMSP->Bulk Operations                             | Scenario Manager - Bulk Operations       | is not          | is not       |
    #Scenario Manager - IETWLMTF
      | test_admin_wfa_all_01 | Scenario Manager - IETWLMTF                                              |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_admin_wfa_all_01 | Scenario Manager - IETWLMTF->Shared List Management                      | Sanctions & PEP Configurations           | is not          | is not       |
      | test_admin_wfa_all_01 | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is not          | is not       |
      | test_admin_wfa_all_01 | Scenario Manager - IETWLMTF->Bulk Operations                             | Scenario Manager - Bulk Operations       | is not          | is not       |
    #Application Builder
      | test_admin_wfa_all_01 | Application Builder                                                      |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->View All Applications                               | Application List                         | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->New Application                                     | Application : Create                     | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Wizards->Section Generator                          | Generate Section                         | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Wizards->Field Generator                            | Generate Fields                          | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Import Application                                  | Upload                                   | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Application Parameters                              | Application Parameters                   | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Reload Applications                                 |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Search->Recently Changed                            | Recently Changed                         | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Search->General Search                              | Screen Search                            | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Set up->Config Objects                              | Config Objects                           | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Set up->Config Params                               | Config Params                            | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Set up->App Config                                  | App Config                               | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Dashboard Manager                                   | Dashboard Manager                        | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->SQL Test Results                                    | SQL Test Results                         | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration                 | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Procedures                                          | Procedures List                          | is not          | is not       |
      | test_admin_wfa_all_01 | Application Builder->Application Triggers                                | Application Triggers                     | is not          | is not       |
    #Watchlist Manager
                  # Lists
      | test_admin_wfa_all_01 | Watchlist Manager->Lists                                                 |                                          | is              | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is              | is           |
      | test_admin_wfa_all_01 | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is              | is           |
      | test_admin_wfa_all_01 | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager - Select List     | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is not          | is not       |
             # Administration
      | test_admin_wfa_all_01 | Watchlist Manager->Administration                                        |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is not          | is not       |
                  # Match Exclusion
      | test_admin_wfa_all_01 | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is not          | is not       |
                  # Synonyms
      | test_admin_wfa_all_01 | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                            | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration            | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration            | is not          | is not       |
                  # Business Areas
      | test_admin_wfa_all_01 | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is not          | is not       |
                  # Processing
      | test_admin_wfa_all_01 | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_admin_wfa_all_01 | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
             # Ad hoc Lookup
      | test_admin_wfa_all_01 | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                            | is              | is           |
             # Email Admin Table
      | test_admin_wfa_all_01 | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table                | is not          | is not       |
             # Test Message
      | test_admin_wfa_all_01 | Watchlist Manager->Test Message                                          | Test Message                             | is not          | is not       |
    #Compliance Simulation
      | test_admin_wfa_all_01 | Compliance Simulation                                                    |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Compliance Simulation->CDD Simulation                                    |                                          | is not          | is not       |
      | test_admin_wfa_all_01 | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is not          | is not       |
      | test_admin_wfa_all_01 | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is not          | is not       |

    @MenuItems_2ndLineCompliance
    Examples:
      | user                  | page                                                                     | title                                    | isItemAvailable | isStepActive |
    #My Work
      | test_admin_wfa_all_02 | My Work->Home                                                            | Home Page                                | is              | is           |
                  # My Alerts
      | test_admin_wfa_all_02 | My Work->My Alerts                                                       |                                          | is              | is not       |
      | test_admin_wfa_all_02 | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is              | is           |
      | test_admin_wfa_all_02 | My Work->My Alerts->Create Alert                                         | Create Alert                             | is not          | is not       |
                  # Get Next SP Alert
      | test_admin_wfa_all_02 | My Work->Get Next SP Alert                                               |                                          | is not          | is not       |
                  # Get Next TF Alert
      | test_admin_wfa_all_02 | My Work->Get Next TF Alert                                               |                                          | is not          | is not       |
                  # My Cases
      | test_admin_wfa_all_02 | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | My Work->My Cases->My Active Cases                                       | My Cases                                 | is not          | is not       |
      | test_admin_wfa_all_02 | My Work->My Cases->Create Case                                           | Create Case                              | is not          | is not       |
                  # My Minor Groups
      | test_admin_wfa_all_02 | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is not          | is not       |
      | test_admin_wfa_all_02 | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is not          | is not       |
                  # My Tasks
      | test_admin_wfa_all_02 | My Work->My Tasks                                                        |                                          | is              | is not       |
      | test_admin_wfa_all_02 | My Work->My Tasks->Daily View                                            | My Tasks                                 | is              | is           |
      | test_admin_wfa_all_02 | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is              | is           |
      | test_admin_wfa_all_02 | My Work->My Tasks->Overdue                                               | My Tasks                                 | is              | is           |
                  # My Delegated Tasks
      | test_admin_wfa_all_02 | My Work->My Delegated Tasks                                              |                                          | is              | is not       |
      | test_admin_wfa_all_02 | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is              | is           |
      | test_admin_wfa_all_02 | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is              | is           |
      | test_admin_wfa_all_02 | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is              | is           |
                  # My Notifications
      | test_admin_wfa_all_02 | My Work->My Notifications                                                |                                          | is              | is not       |
      | test_admin_wfa_all_02 | My Work->My Notifications->Inbox                                         | Notifications                            | is              | is           |
      | test_admin_wfa_all_02 | My Work->My Notifications->Sent Items                                    | Notifications                            | is              | is           |
      | test_admin_wfa_all_02 | My Work->My Notifications->Deleted Items                                 | Notifications                            | is              | is           |
    #Group Work
      | test_admin_wfa_all_02 | Group Work                                                               |                                          | is              | is not       |
      | test_admin_wfa_all_02 | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_admin_wfa_all_02 | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      | test_admin_wfa_all_02 | Group Work->All Screening Batches                                        | All Screening Batches                    | is              | is           |
      | test_admin_wfa_all_02 | Group Work->Acquisition Progress                                         | Acquisition Progress                     | is              | is           |
      | test_admin_wfa_all_02 | Group Work->All Minor Groups                                             | Search Minor Groups                      | is not          | is not       |
      | test_admin_wfa_all_02 | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | test_admin_wfa_all_02 | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is not          | is not       |
    #Back Office
                  # Subjects
      | test_admin_wfa_all_02 | Back Office                                                              |                                          | is              | is not       |
      | test_admin_wfa_all_02 | Back Office->Customers                                                   | Search Subjects                          | is              | is           |
      | test_admin_wfa_all_02 | Back Office->Transactions                                                | Search Transactions                      | is not          | is not       |
      | test_admin_wfa_all_02 | Back Office->Associated Parties                                          | Search Subjects                          | is not          | is not       |
    #Dashboards
      | test_admin_wfa_all_02 | Dashboards                                                               |                                          | is              | is not       |
      | test_admin_wfa_all_02 | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is              | is           |
      | test_admin_wfa_all_02 | Dashboards->Sanction & PEP MIS Alerts                                    | Sanction & PEP MIS                       | is              | is           |
      | test_admin_wfa_all_02 | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
    #Administration
      | test_admin_wfa_all_02 | Administration                                                           |                                          | is              | is not       |
                  # Authentication
      | test_admin_wfa_all_02 | Administration->Authentication                                           |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Authentication->Users                                    | Users                                    | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Authentication->Create User                              | Create User                              | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Authentication->Groups                                   | Groups                                   | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Authentication->Create Group                             | Create Group                             | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is not          | is not       |
                  # User Monitoring
      | test_admin_wfa_all_02 | Administration->User Monitoring                                          |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is not          | is not       |
                  # Authorisation
      | test_admin_wfa_all_02 | Administration->Authorisation                                            |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Authorisation->Roles                                     | Roles                                    | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Authorisation->Domains                                   | Domains                                  | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is not          | is not       |
                  # Auditing
      | test_admin_wfa_all_02 | Administration->Auditing                                                 |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Auditing->User Summary                                   | User Summary                             | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is not          | is not       |
                  # Security
      | test_admin_wfa_all_02 | Administration->Security                                                 |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Security->Security Classifications                       | Security Classifications                 | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Security->Authentication Control                         | Authentication Control                   | is not          | is not       |
                  # Session Management
      | test_admin_wfa_all_02 | Administration->Session Management                                       |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Session Management->Active Sessions                      | Active Sessions                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Session Management->Session Parameters                   | Session Parameters                       | is not          | is not       |
                  # Scheduler
      | test_admin_wfa_all_02 | Administration->Scheduler                                                |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is not          | is not       |
                  # Connectivity
      | test_admin_wfa_all_02 | Administration->Connectivity                                             |                                          | is not          | is not       |
                  # Maintenance
      | test_admin_wfa_all_02 | Administration->Maintenance                                              |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Maintenance->Branches                                    | Branches                                 | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Maintenance->Countries                                   | Countries                                | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Maintenance->Currencies                                  | Currencies                               | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Maintenance->Customer Types                              | Customer Types                           | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is not          | is not       |
                  # System
      | test_admin_wfa_all_02 | Administration->System                                                   |                                          | is not          | is not       |
      #| test_admin_wfa_all_02 | Administration->System->Installed Modules                                | Installed Modules                   | is not          | is not       |
      #| test_admin_wfa_all_02 | Administration->System->System Parameters                                | System Parameters                   | is not          | is not       |
      #| test_admin_wfa_all_02 | Administration->System->Licencing                                        | Licencing                           | is not          | is not       |
                  # Config Management
      | test_admin_wfa_all_02 | Administration->Config Management                                        |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Config Management->Menu Editor                           | Menu Editor                              | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Config Management->Import Configuration                  | Configuration                            | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is not          | is not       |
                  # Operations
      | test_admin_wfa_all_02 | Administration->Operations                                               |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Operations->Lock Manager                                 | Lock Manager                             | is              | is           |
      | test_admin_wfa_all_02 | Administration->Operations->System Metrics                               | System Metrics                           | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Operations->Server States                                | Server States                            | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Operations->Database Release History                     | Database Release History                 | is not          | is not       |
      | test_admin_wfa_all_02 | Administration->Operations->Login Notices                                | Login Notices                            | is not          | is not       |
                  # Batch Process Monitor
      | test_admin_wfa_all_02 | Administration->Batch Process Monitor                                    | Batch Processes                          | is              | is           |
                  # Queuing and Routing
      | test_admin_wfa_all_02 | Administration->Queuing and Routing                                      |                                          | is not          | is not       |
      #| test_admin_wfa_all_02 | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not          | is not       |
      #| test_admin_wfa_all_02 | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not          | is not       |
      #| test_admin_wfa_all_02 | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not          | is not       |
      #| test_admin_wfa_all_02 | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not          | is not       |
      #| test_admin_wfa_all_02 | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not          | is not       |
      #| test_admin_wfa_all_02 | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not          | is not       |
    #Command And Control
      | test_admin_wfa_all_02 | Command And Control                                                      |                                          | is              | is not       |
      | test_admin_wfa_all_02 | Command And Control->Configuration                                       | Command And Control                      | is not          | is not       |
      | test_admin_wfa_all_02 | Command And Control->Export Configuration                                | Command And Control                      | is not          | is not       |
      | test_admin_wfa_all_02 | Command And Control->Import Configuration                                | Import Configuration                     | is not          | is not       |
      | test_admin_wfa_all_02 | Command And Control->Reload Configuration                                |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |
      | test_admin_wfa_all_02 | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is not          | is not       |
    #Workflow Configurator
      | test_admin_wfa_all_02 | Workflow Configurator                                                    |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Workflow Configurator->Workflows                                         | Workflow List                            | is not          | is not       |
      | test_admin_wfa_all_02 | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is not          | is not       |
      | test_admin_wfa_all_02 | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is not          | is not       |
      | test_admin_wfa_all_02 | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is not          | is not       |
      | test_admin_wfa_all_02 | Workflow Configurator->Reload Workflows                                  |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is not          | is not       |
    #Services Manager
      | test_admin_wfa_all_02 | Services Manager                                                         |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Services Manager->Services Configuration                                 | Services Manager                         | is not          | is not       |
      | test_admin_wfa_all_02 | Services Manager->Import Configuration                                   | Import Configuration                     | is not          | is not       |
      | test_admin_wfa_all_02 | Services Manager->Export Configuration                                   | Services Manager                         | is not          | is not       |
      | test_admin_wfa_all_02 | Services Manager->Reload Configuration                                   |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is not          | is not       |
      | test_admin_wfa_all_02 | Services Manager->Error Log                                              | Services Manager Error Log               | is not          | is not       |
      | test_admin_wfa_all_02 | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is not          | is not       |
      | test_admin_wfa_all_02 | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is not          | is not       |
      | test_admin_wfa_all_02 | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is not          | is not       |
    #Scenario Manager - IETWLMSP
      | test_admin_wfa_all_02 | Scenario Manager - IETWLMSP                                              |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_admin_wfa_all_02 | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is not          | is not       |
      | test_admin_wfa_all_02 | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is not          | is not       |
      | test_admin_wfa_all_02 | Scenario Manager - IETWLMSP->Bulk Operations                             | Scenario Manager - Bulk Operations       | is not          | is not       |
    #Scenario Manager - IETWLMTF
      | test_admin_wfa_all_02 | Scenario Manager - IETWLMTF                                              |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_admin_wfa_all_02 | Scenario Manager - IETWLMTF->Shared List Management                      | Sanctions & PEP Configurations           | is not          | is not       |
      | test_admin_wfa_all_02 | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is not          | is not       |
      | test_admin_wfa_all_02 | Scenario Manager - IETWLMTF->Bulk Operations                             | Scenario Manager - Bulk Operations       | is not          | is not       |
    #Application Builder
      | test_admin_wfa_all_02 | Application Builder                                                      |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->View All Applications                               | Application List                         | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->New Application                                     | Application : Create                     | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Wizards->Section Generator                          | Generate Section                         | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Wizards->Field Generator                            | Generate Fields                          | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Import Application                                  | Upload                                   | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Application Parameters                              | Application Parameters                   | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Reload Applications                                 |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Search->Recently Changed                            | Recently Changed                         | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Search->General Search                              | Screen Search                            | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Set up->Config Objects                              | Config Objects                           | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Set up->Config Params                               | Config Params                            | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Set up->App Config                                  | App Config                               | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Dashboard Manager                                   | Dashboard Manager                        | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->SQL Test Results                                    | SQL Test Results                         | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration                 | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Procedures                                          | Procedures List                          | is not          | is not       |
      | test_admin_wfa_all_02 | Application Builder->Application Triggers                                | Application Triggers                     | is not          | is not       |
    #Watchlist Manager
                  # Lists
      | test_admin_wfa_all_02 | Watchlist Manager->Lists                                                 |                                          | is              | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is              | is           |
      | test_admin_wfa_all_02 | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is              | is           |
      | test_admin_wfa_all_02 | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager - Select List     | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is not          | is not       |
             # Administration
      | test_admin_wfa_all_02 | Watchlist Manager->Administration                                        |                                          | is              | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is              | is           |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is              | is           |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is not          | is not       |
                  # Match Exclusion
      | test_admin_wfa_all_02 | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is not          | is not       |
                  # Synonyms
      | test_admin_wfa_all_02 | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                            | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration            | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration            | is not          | is not       |
                  # Business Areas
      | test_admin_wfa_all_02 | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is not          | is not       |
                  # Processing
      | test_admin_wfa_all_02 | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_admin_wfa_all_02 | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
                  # Ad hoc Lookup
      | test_admin_wfa_all_02 | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                            | is              | is           |
                  # Email Admin Table
      | test_admin_wfa_all_02 | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table                | is              | is           |
                  # Test Message
      | test_admin_wfa_all_02 | Watchlist Manager->Test Message                                          | Test Message                             | is not          | is not       |
    #Compliance Simulation
      | test_admin_wfa_all_02 | Compliance Simulation                                                    |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Compliance Simulation->CDD Simulation                                    |                                          | is not          | is not       |
      | test_admin_wfa_all_02 | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is not          | is not       |
      | test_admin_wfa_all_02 | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is not          | is not       |

    @MenuItems_FCRSSuperAdmin
    Examples:
      | user               | page                                                                     | title                                    | isItemAvailable | isStepActive |
  #My Work
      | test_admin_wfa_all | My Work->Home                                                            | Home Page                                | is              | is           |
                  # My Alerts
      | test_admin_wfa_all | My Work->My Alerts                                                       |                                          | is not          | is not       |
      | test_admin_wfa_all | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is not          | is not       |
      | test_admin_wfa_all | My Work->My Alerts->Create Alert                                         | Create Alert                             | is not          | is not       |
                  # Get Next SP Alert
      | test_admin_wfa_all | My Work->Get Next SP Alert                                               |                                          | is not          | is not       |
                  # Get Next TF Alert
      | test_admin_wfa_all | My Work->Get Next TF Alert                                               |                                          | is not          | is not       |
                  # My Cases
      | test_admin_wfa_all | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_admin_wfa_all | My Work->My Cases->My Active Cases                                       | My Cases                                 | is not          | is not       |
      | test_admin_wfa_all | My Work->My Cases->Create Case                                           | Create Case                              | is not          | is not       |
                  # My Minor Groups
      | test_admin_wfa_all | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      | test_admin_wfa_all | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is not          | is not       |
      | test_admin_wfa_all | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is not          | is not       |
                  # My Tasks
      | test_admin_wfa_all | My Work->My Tasks                                                        |                                          | is not          | is not       |
      | test_admin_wfa_all | My Work->My Tasks->Daily View                                            | My Tasks                                 | is not          | is not       |
      | test_admin_wfa_all | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is not          | is not       |
      | test_admin_wfa_all | My Work->My Tasks->Overdue                                               | My Tasks                                 | is not          | is not       |
                  # My Delegated Tasks
      | test_admin_wfa_all | My Work->My Delegated Tasks                                              |                                          | is not          | is not       |
      | test_admin_wfa_all | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is not          | is not       |
      | test_admin_wfa_all | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is not          | is not       |
      | test_admin_wfa_all | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is not          | is not       |
                  # My Notifications
      | test_admin_wfa_all | My Work->My Notifications                                                |                                          | is not          | is not       |
      | test_admin_wfa_all | My Work->My Notifications->Inbox                                         | Notifications                            | is not          | is not       |
      | test_admin_wfa_all | My Work->My Notifications->Sent Items                                    | Notifications                            | is not          | is not       |
      | test_admin_wfa_all | My Work->My Notifications->Deleted Items                                 | Notifications                            | is not          | is not       |
    #Group Work
      | test_admin_wfa_all | Group Work                                                               |                                          | is              | is not       |
      | test_admin_wfa_all | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_admin_wfa_all | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      | test_admin_wfa_all | Group Work->All Screening Batches                                        | All Screening Batches                    | is              | is           |
      | test_admin_wfa_all | Group Work->Acquisition Progress                                         | Acquisition Progress                     | is              | is           |
      | test_admin_wfa_all | Group Work->All Minor Groups                                             | Search Minor Groups                      | is not          | is not       |
      | test_admin_wfa_all | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | test_admin_wfa_all | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is not          | is not       |
    #Back Office
                  # Subjects
      | test_admin_wfa_all | Back Office                                                              |                                          | is not          | is not       |
      | test_admin_wfa_all | Back Office->Customers                                                   | Search Subjects                          | is not          | is not       |
      | test_admin_wfa_all | Back Office->Transactions                                                | Search Transactions                      | is not          | is not       |
      | test_admin_wfa_all | Back Office->Associated Parties                                          | Search Subjects                          | is not          | is not       |
    #Dashboards
      | test_admin_wfa_all | Dashboards                                                               |                                          | is not          | is not       |
      | test_admin_wfa_all | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is not          | is not       |
      | test_admin_wfa_all | Dashboards->Sanction & PEP MIS Alerts                                    | Sanction & PEP MIS                       | is not          | is not       |
      | test_admin_wfa_all | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
    #Administration
      | test_admin_wfa_all | Administration                                                           |                                          | is              | is not       |
                  # Authentication
      | test_admin_wfa_all | Administration->Authentication                                           |                                          | is              | is not       |
      | test_admin_wfa_all | Administration->Authentication->Users                                    | Users                                    | is              | is           |
      | test_admin_wfa_all | Administration->Authentication->Create User                              | Create User                              | is              | is           |
      | test_admin_wfa_all | Administration->Authentication->Groups                                   | Groups                                   | is              | is           |
      | test_admin_wfa_all | Administration->Authentication->Create Group                             | Create Group                             | is              | is           |
      | test_admin_wfa_all | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is not          | is not       |
      | test_admin_wfa_all | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is              | is           |
                  # User Monitoring
      | test_admin_wfa_all | Administration->User Monitoring                                          |                                          | is not          | is not       |
      | test_admin_wfa_all | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is not          | is not       |
                  # Authorisation
      | test_admin_wfa_all | Administration->Authorisation                                            |                                          | is              | is not       |
      | test_admin_wfa_all | Administration->Authorisation->Roles                                     | Roles                                    | is              | is           |
      | test_admin_wfa_all | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is not          | is not       |
      | test_admin_wfa_all | Administration->Authorisation->Domains                                   | Domains                                  | is              | is           |
      | test_admin_wfa_all | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is              | is           |
                  # Auditing
      | test_admin_wfa_all | Administration->Auditing                                                 |                                          | is not          | is not       |
      | test_admin_wfa_all | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is not          | is not       |
      | test_admin_wfa_all | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is not          | is not       |
      | test_admin_wfa_all | Administration->Auditing->User Summary                                   | User Summary                             | is not          | is not       |
      | test_admin_wfa_all | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is not          | is not       |
      | test_admin_wfa_all | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is not          | is not       |
                  # Security
      | test_admin_wfa_all | Administration->Security                                                 |                                          | is not          | is not       |
      | test_admin_wfa_all | Administration->Security->Security Classifications                       | Security Classifications                 | is not          | is not       |
      | test_admin_wfa_all | Administration->Security->Authentication Control                         | Authentication Control                   | is not          | is not       |
                  # Session Management
      | test_admin_wfa_all | Administration->Session Management                                       |                                          | is not          | is not       |
      | test_admin_wfa_all | Administration->Session Management->Active Sessions                      | Active Sessions                          | is not          | is not       |
      | test_admin_wfa_all | Administration->Session Management->Session Parameters                   | Session Parameters                       | is not          | is not       |
                  # Scheduler
      | test_admin_wfa_all | Administration->Scheduler                                                |                                          | is              | is not       |
      | test_admin_wfa_all | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is              | is           |
                  # Connectivity
      | test_admin_wfa_all | Administration->Connectivity                                             |                                          | is not          | is not       |
                  # Maintenance
      | test_admin_wfa_all | Administration->Maintenance                                              |                                          | is              | is not       |
      | test_admin_wfa_all | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is              | is           |
      | test_admin_wfa_all | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is              | is           |
      | test_admin_wfa_all | Administration->Maintenance->Branches                                    | Branches                                 | is              | is           |
      | test_admin_wfa_all | Administration->Maintenance->Countries                                   | Countries                                | is              | is           |
      | test_admin_wfa_all | Administration->Maintenance->Currencies                                  | Currencies                               | is              | is           |
      | test_admin_wfa_all | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is              | is           |
      | test_admin_wfa_all | Administration->Maintenance->Customer Types                              | Customer Types                           | is              | is           |
      | test_admin_wfa_all | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is              | is           |
      | test_admin_wfa_all | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is              | is           |
      | test_admin_wfa_all | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is              | is           |
                  # System
      | test_admin_wfa_all | Administration->System                                                   |                                          | is not          | is not       |
      #| test_admin_wfa_all | Administration->System->Installed Modules                                | Installed Modules                   | is              | is           |
      #| test_admin_wfa_all | Administration->System->System Parameters                                | System Parameters                   | is              | is           |
      #| test_admin_wfa_all | Administration->System->Licencing                                        | Licencing                           | is              | is           |
                  # Config Management
      | test_admin_wfa_all | Administration->Config Management                                        |                                          | is not          | is not       |
      | test_admin_wfa_all | Administration->Config Management->Menu Editor                           | Menu Editor                              | is not          | is not       |
      | test_admin_wfa_all | Administration->Config Management->Import Configuration                  | Configuration                            | is not          | is not       |
      | test_admin_wfa_all | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is not          | is not       |
                  # Operations
      | test_admin_wfa_all | Administration->Operations                                               |                                          | is              | is not       |
      | test_admin_wfa_all | Administration->Operations->Lock Manager                                 | Lock Manager                             | is              | is           |
      | test_admin_wfa_all | Administration->Operations->System Metrics                               | System Metrics                           | is not          | is not       |
      | test_admin_wfa_all | Administration->Operations->Server States                                | Server States                            | is not          | is not       |
      | test_admin_wfa_all | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is not          | is not       |
      | test_admin_wfa_all | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is not          | is not       |
      | test_admin_wfa_all | Administration->Operations->Database Release History                     | Database Release History                 | is not          | is not       |
      | test_admin_wfa_all | Administration->Operations->Login Notices                                | Login Notices                            | is not          | is not       |
                  # Batch Process Monitor
      | test_admin_wfa_all | Administration->Batch Process Monitor                                    | Batch Processes                          | is              | is           |
                  # Queuing and Routing
      | test_admin_wfa_all | Administration->Queuing and Routing                                      |                                          | is not          | is not       |
      #| test_admin_wfa_all | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not          | is not       |
      #| test_admin_wfa_all | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not          | is not       |
      #| test_admin_wfa_all | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not          | is not       |
      #| test_admin_wfa_all | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not          | is not       |
      #| test_admin_wfa_all | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not          | is not       |
      #| test_admin_wfa_all | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not          | is not       |
    #Command And Control
      | test_admin_wfa_all | Command And Control                                                      |                                          | is              | is not       |
      | test_admin_wfa_all | Command And Control->Configuration                                       | Command And Control                      | is              | is           |
      | test_admin_wfa_all | Command And Control->Export Configuration                                | Command And Control                      | is              | is           |
      | test_admin_wfa_all | Command And Control->Import Configuration                                | Import Configuration                     | is              | is           |
      | test_admin_wfa_all | Command And Control->Reload Configuration                                |                                          | is              | is not       |
      | test_admin_wfa_all | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |
      | test_admin_wfa_all | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is              | is           |
    #Workflow Configurator
      | test_admin_wfa_all | Workflow Configurator                                                    |                                          | is              | is not       |
      | test_admin_wfa_all | Workflow Configurator->Workflows                                         | Workflow List                            | is              | is           |
      | test_admin_wfa_all | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is              | is           |
      | test_admin_wfa_all | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is              | is           |
      | test_admin_wfa_all | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is              | is           |
      | test_admin_wfa_all | Workflow Configurator->Reload Workflows                                  |                                          | is              | is not       |
      | test_admin_wfa_all | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is              | is           |
    #Services Manager
      | test_admin_wfa_all | Services Manager                                                         |                                          | is              | is not       |
      | test_admin_wfa_all | Services Manager->Services Configuration                                 | Services Manager                         | is              | is           |
      | test_admin_wfa_all | Services Manager->Import Configuration                                   | Import Configuration                     | is              | is           |
      | test_admin_wfa_all | Services Manager->Export Configuration                                   | Services Manager                         | is              | is           |
      | test_admin_wfa_all | Services Manager->Reload Configuration                                   |                                          | is              | is not       |
      | test_admin_wfa_all | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is              | is           |
      | test_admin_wfa_all | Services Manager->Error Log                                              | Services Manager Error Log               | is              | is           |
      | test_admin_wfa_all | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is              | is           |
      | test_admin_wfa_all | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is              | is           |
      | test_admin_wfa_all | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is              | is           |
    #Scenario Manager - IETWLMSP
      | test_admin_wfa_all | Scenario Manager - IETWLMSP                                              |                                          | is              | is not       |
      | test_admin_wfa_all | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is              | is           |
      | test_admin_wfa_all | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is              | is           |
      | test_admin_wfa_all | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is              | is           |
      | test_admin_wfa_all | Scenario Manager - IETWLMSP->Bulk Operations                             | Scenario Manager - Bulk Operations       | is              | is           |
    #Scenario Manager - IETWLMTF
      | test_admin_wfa_all | Scenario Manager - IETWLMTF                                              |                                          | is              | is not       |
      | test_admin_wfa_all | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is              | is           |
      | test_admin_wfa_all | Scenario Manager - IETWLMTF->Shared List Management                      | Sanctions & PEP Configurations           | is              | is           |
      | test_admin_wfa_all | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is              | is           |
      | test_admin_wfa_all | Scenario Manager - IETWLMTF->Bulk Operations                             | Scenario Manager - Bulk Operations       | is              | is           |
    #Application Builder
      | test_admin_wfa_all | Application Builder                                                      |                                          | is              | is not       |
      | test_admin_wfa_all | Application Builder->View All Applications                               | Application List                         | is              | is           |
      | test_admin_wfa_all | Application Builder->New Application                                     | Application : Create                     | is              | is           |
      | test_admin_wfa_all | Application Builder->Wizards->Section Generator                          | Generate Section                         | is              | is           |
      | test_admin_wfa_all | Application Builder->Wizards->Field Generator                            | Generate Fields                          | is              | is           |
      | test_admin_wfa_all | Application Builder->Import Application                                  | Upload                                   | is              | is           |
      | test_admin_wfa_all | Application Builder->Application Parameters                              | Application Parameters                   | is              | is           |
      | test_admin_wfa_all | Application Builder->Reload Applications                                 |                                          | is              | is not       |
      | test_admin_wfa_all | Application Builder->Search->Recently Changed                            | Recently Changed                         | is              | is           |
      | test_admin_wfa_all | Application Builder->Search->General Search                              | Screen Search                            | is              | is           |
      | test_admin_wfa_all | Application Builder->Set up->Config Objects                              | Config Objects                           | is              | is           |
      | test_admin_wfa_all | Application Builder->Set up->Config Params                               | Config Params                            | is              | is           |
      | test_admin_wfa_all | Application Builder->Set up->App Config                                  | App Config                               | is              | is           |
      | test_admin_wfa_all | Application Builder->Dashboard Manager                                   | Dashboard Manager                        | is              | is           |
      | test_admin_wfa_all | Application Builder->SQL Test Results                                    | SQL Test Results                         | is not          | is not       |
      | test_admin_wfa_all | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration                 | is              | is           |
      | test_admin_wfa_all | Application Builder->Procedures                                          | Procedures List                          | is              | is           |
      | test_admin_wfa_all | Application Builder->Application Triggers                                | Application Triggers                     | is              | is           |
    #Watchlist Manager
                  # Lists
      | test_admin_wfa_all | Watchlist Manager->Lists                                                 |                                          | is              | is not       |
      | test_admin_wfa_all | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager - Select List     | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is              | is           |
             # Administration
      | test_admin_wfa_all | Watchlist Manager->Administration                                        |                                          | is              | is not       |
      | test_admin_wfa_all | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is              | is           |
                  # Match Exclusion
      | test_admin_wfa_all | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is              | is not       |
      | test_admin_wfa_all | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is              | is           |
                  # Synonyms
      | test_admin_wfa_all | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                            | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration            | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration            | is              | is           |
                  # Business Areas
      | test_admin_wfa_all | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is              | is           |
      | test_admin_wfa_all | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is              | is           |
                  # Processing
      | test_admin_wfa_all | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_admin_wfa_all | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_admin_wfa_all | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_admin_wfa_all | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_admin_wfa_all | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
                  # Ad hoc Lookup
      | test_admin_wfa_all | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                            | is              | is           |
                  # Email Admin Table
      | test_admin_wfa_all | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table                | is              | is           |
                  # Test Message
      | test_admin_wfa_all | Watchlist Manager->Test Message                                          | Test Message                             | is              | is           |
    #Compliance Simulation
      | test_admin_wfa_all | Compliance Simulation                                                    |                                          | is              | is not       |
      | test_admin_wfa_all | Compliance Simulation->CDD Simulation                                    |                                          | is not          | is not       |
      | test_admin_wfa_all | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is not          | is not       |
      | test_admin_wfa_all | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is              | is           |