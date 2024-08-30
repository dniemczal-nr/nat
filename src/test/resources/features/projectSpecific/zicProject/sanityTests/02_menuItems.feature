#mvn clean verify -Dtags="@ZurichNetRevealMenuItems" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@NetReveal
@NetRevealSanity
@ZurichNetRevealMenuItems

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

    @MenuItems_1stLineInvestigator
    Examples:
      | user                        | page                                                                     | title                                    | isItemAvailable | isStepActive |
    #My Work
      | test_master_1l_investigator | My Work->Home                                                            | Home Page                                | is              | is           |
             # My Alerts
      | test_master_1l_investigator | My Work->My Alerts                                                       |                                          | is              | is not       |
      | test_master_1l_investigator | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is              | is           |
      | test_master_1l_investigator | My Work->My Alerts->Create Alert                                         | Create Alert                             | is not          | is not       |
             # Get Next SP Alert
      | test_master_1l_investigator | My Work->Get Next SP Alert                                               |                                          | is not          | is not       |
            # Get Next TF Alert
      | test_master_1l_investigator | My Work->Get Next TF Alert                                               |                                          | is not          | is not       |
             # My Cases
      | test_master_1l_investigator | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_master_1l_investigator | My Work->My Cases->My Active Cases                                       | My Cases                                 | is not          | is not       |
      | test_master_1l_investigator | My Work->My Cases->Create Case                                           | Create Case                              | is not          | is not       |
             # My Minor Groups
      | test_master_1l_investigator | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      | test_master_1l_investigator | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is not          | is not       |
      | test_master_1l_investigator | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is not          | is not       |
             # My Tasks
      | test_master_1l_investigator | My Work->My Tasks                                                        |                                          | is              | is not       |
      | test_master_1l_investigator | My Work->My Tasks->Daily View                                            | My Tasks                                 | is              | is           |
      | test_master_1l_investigator | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is              | is           |
      | test_master_1l_investigator | My Work->My Tasks->Overdue                                               | My Tasks                                 | is              | is           |
             # My Delegated Tasks
      | test_master_1l_investigator | My Work->My Delegated Tasks                                              |                                          | is not          | is not       |
      | test_master_1l_investigator | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is not          | is not       |
      | test_master_1l_investigator | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is not          | is not       |
      | test_master_1l_investigator | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is not          | is not       |
             # My Notifications
      | test_master_1l_investigator | My Work->My Notifications                                                |                                          | is              | is not       |
      | test_master_1l_investigator | My Work->My Notifications->Inbox                                         | Notifications                            | is              | is           |
      | test_master_1l_investigator | My Work->My Notifications->Sent Items                                    | Notifications                            | is              | is           |
      | test_master_1l_investigator | My Work->My Notifications->Deleted Items                                 | Notifications                            | is              | is           |
    #Group Work
      | test_master_1l_investigator | Group Work                                                               |                                          | is              | is not       |
      | test_master_1l_investigator | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_master_1l_investigator | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      | test_master_1l_investigator | Group Work->All Screening Batches                                        | All Screening Batches                    | is              | is           |
      | test_master_1l_investigator | Group Work->Acquisition Progress                                         | Acquisition Progress                     | is not          | is not       |
      | test_master_1l_investigator | Group Work->All Minor Groups                                             | Search Minor Groups                      | is not          | is not       |
      | test_master_1l_investigator | Group Work->All Cases                                                    | Search All Cases                         | is not          | is not       |
      | test_master_1l_investigator | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is not          | is not       |
    #Back Office
                  # Subjects
      | test_master_1l_investigator | Back Office                                                              |                                          | is              | is not       |
      | test_master_1l_investigator | Back Office->Customers                                                   | Search Subjects                          | is              | is           |
      | test_master_1l_investigator | Back Office->Transactions                                                | Search Transactions                      | is not          | is not       |
      | test_master_1l_investigator | Back Office->Associated Parties                                          | Search Subjects                          | is not          | is not       |
    #Dashboards
      | test_master_1l_investigator | Dashboards                                                               |                                          | is not          | is not       |
      | test_master_1l_investigator | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is not          | is not       |
      | test_master_1l_investigator | Dashboards->Sanctions, PEP & Adverse Media MIS Alerts                    | Sanctions, PEP & Adverse Media           | is not          | is not       |
      | test_master_1l_investigator | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
    #Administration
      | test_master_1l_investigator | Administration                                                           |                                          | is not          | is not       |
                  # Authentication
      | test_master_1l_investigator | Administration->Authentication                                           |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Authentication->Users                                    | Users                                    | is not          | is not       |
      | test_master_1l_investigator | Administration->Authentication->Create User                              | Create User                              | is not          | is not       |
      | test_master_1l_investigator | Administration->Authentication->Groups                                   | Groups                                   | is not          | is not       |
      | test_master_1l_investigator | Administration->Authentication->Create Group                             | Create Group                             | is not          | is not       |
      | test_master_1l_investigator | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is not          | is not       |
      | test_master_1l_investigator | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is not          | is not       |
             # User Monitoring
      | test_master_1l_investigator | Administration->User Monitoring                                          |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is not          | is not       |
             # Authorisation
      | test_master_1l_investigator | Administration->Authorisation                                            |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Authorisation->Roles                                     | Roles                                    | is not          | is not       |
      | test_master_1l_investigator | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is not          | is not       |
      | test_master_1l_investigator | Administration->Authorisation->Domains                                   | Domains                                  | is not          | is not       |
      | test_master_1l_investigator | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is not          | is not       |
             # Auditing
      | test_master_1l_investigator | Administration->Auditing                                                 |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is not          | is not       |
      | test_master_1l_investigator | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is not          | is not       |
      | test_master_1l_investigator | Administration->Auditing->User Summary                                   | User Summary                             | is not          | is not       |
      | test_master_1l_investigator | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is not          | is not       |
      | test_master_1l_investigator | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is not          | is not       |
             # Security
      | test_master_1l_investigator | Administration->Security                                                 |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Security->Security Classifications                       | Security Classifications                 | is not          | is not       |
      | test_master_1l_investigator | Administration->Security->Authentication Control                         | Authentication Control                   | is not          | is not       |
             # Session Management
      | test_master_1l_investigator | Administration->Session Management                                       |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Session Management->Active Sessions                      | Active Sessions                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Session Management->Session Parameters                   | Session Parameters                       | is not          | is not       |
             # Scheduler
      | test_master_1l_investigator | Administration->Scheduler                                                |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is not          | is not       |
             # Connectivity
      | test_master_1l_investigator | Administration->Connectivity                                             |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Connectivity->Dynamic DataSources                        | Dynamic DataSources                      | is not          | is not       |
      | test_master_1l_investigator | Administration->Connectivity->DataSource Parameters                      | DataSource Parameters                    | is not          | is not       |
      | test_master_1l_investigator | Administration->Connectivity->External Connectors                        | External Connector List                  | is not          | is not       |
                  # Maintenance
      | test_master_1l_investigator | Administration->Maintenance                                              |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is not          | is not       |
      | test_master_1l_investigator | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is not          | is not       |
      | test_master_1l_investigator | Administration->Maintenance->Branches                                    | Branches                                 | is not          | is not       |
      | test_master_1l_investigator | Administration->Maintenance->Countries                                   | Countries                                | is not          | is not       |
      | test_master_1l_investigator | Administration->Maintenance->Currencies                                  | Currencies                               | is not          | is not       |
      | test_master_1l_investigator | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is not          | is not       |
      | test_master_1l_investigator | Administration->Maintenance->Customer Types                              | Customer Types                           | is not          | is not       |
      | test_master_1l_investigator | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is not          | is not       |
      | test_master_1l_investigator | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is not          | is not       |
      | test_master_1l_investigator | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is not          | is not       |
                  # System
      | test_master_1l_investigator | Administration->System                                                   |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->System->Installed Modules                                | Installed Modules                        | is not          | is not       |
      | test_master_1l_investigator | Administration->System->System Parameters                                | System Parameters                        | is not          | is not       |
      | test_master_1l_investigator | Administration->System->Licencing                                        | Licencing                                | is not          | is not       |
                  # Config Management
      | test_master_1l_investigator | Administration->Config Management                                        |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Config Management->Menu Editor                           | Menu Editor                              | is not          | is not       |
      | test_master_1l_investigator | Administration->Config Management->Import Configuration                  | Configuration                            | is not          | is not       |
      | test_master_1l_investigator | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is not          | is not       |
                  # Operations
      | test_master_1l_investigator | Administration->Operations                                               |                                          | is not          | is not       |
      | test_master_1l_investigator | Administration->Operations->Lock Manager                                 | Lock Manager                             | is not          | is not       |
      | test_master_1l_investigator | Administration->Operations->System Metrics                               | System Metrics                           | is not          | is not       |
      | test_master_1l_investigator | Administration->Operations->Server States                                | Server States                            | is not          | is not       |
      | test_master_1l_investigator | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is not          | is not       |
      | test_master_1l_investigator | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is not          | is not       |
      | test_master_1l_investigator | Administration->Operations->Database Release History                     | Database Release History                 | is not          | is not       |
      | test_master_1l_investigator | Administration->Operations->Login Notices                                | Login Notices                            | is not          | is not       |
                  # Batch Process Monitor
      | test_master_1l_investigator | Administration->Batch Process Monitor                                    | Batch Processes                          | is not          | is not       |
                  # Queuing and Routing
      | test_master_1l_investigator | Administration->Queuing and Routing                                      |                                          | is not          | is not       |
      #| test_master_1l_investigator | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not          | is not       |
      #| test_master_1l_investigator | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not          | is not       |
      #| test_master_1l_investigator | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not          | is not       |
      #| test_master_1l_investigator | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not          | is not       |
      #| test_master_1l_investigator | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not          | is not       |
      #| test_master_1l_investigator | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not          | is not       |
    #Command And Control
      | test_master_1l_investigator | Command And Control                                                      |                                          | is not          | is not       |
      | test_master_1l_investigator | Command And Control->Configuration                                       | Command And Control                      | is not          | is not       |
      | test_master_1l_investigator | Command And Control->Export Configuration                                | Command And Control                      | is not          | is not       |
      | test_master_1l_investigator | Command And Control->Import Configuration                                | Import Configuration                     | is not          | is not       |
      | test_master_1l_investigator | Command And Control->Reload Configuration                                |                                          | is not          | is not       |
      | test_master_1l_investigator | Command And Control->Report Builder                                      | Report Builder                           | is not          | is not       |
      | test_master_1l_investigator | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is not          | is not       |
    #Workflow Configurator
      | test_master_1l_investigator | Workflow Configurator                                                    |                                          | is not          | is not       |
      | test_master_1l_investigator | Workflow Configurator->Workflows                                         | Workflow List                            | is not          | is not       |
      | test_master_1l_investigator | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is not          | is not       |
      | test_master_1l_investigator | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is not          | is not       |
      | test_master_1l_investigator | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is not          | is not       |
      | test_master_1l_investigator | Workflow Configurator->Reload Workflows                                  |                                          | is not          | is not       |
      | test_master_1l_investigator | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is not          | is not       |
    #Services Manager
      | test_master_1l_investigator | Services Manager                                                         |                                          | is not          | is not       |
      | test_master_1l_investigator | Services Manager->Services Configuration                                 | Services Manager                         | is not          | is not       |
      | test_master_1l_investigator | Services Manager->Import Configuration                                   | Import Configuration                     | is not          | is not       |
      | test_master_1l_investigator | Services Manager->Export Configuration                                   | Services Manager                         | is not          | is not       |
      | test_master_1l_investigator | Services Manager->Reload Configuration                                   |                                          | is not          | is not       |
      | test_master_1l_investigator | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is not          | is not       |
      | test_master_1l_investigator | Services Manager->Error Log                                              | Services Manager Error Log               | is not          | is not       |
      | test_master_1l_investigator | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is not          | is not       |
      | test_master_1l_investigator | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is not          | is not       |
      | test_master_1l_investigator | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is not          | is not       |
    #Scenario Manager - IETWLMSP
      | test_master_1l_investigator | Scenario Manager - IETWLMSP                                              |                                          | is not          | is not       |
      | test_master_1l_investigator | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_master_1l_investigator | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is not          | is not       |
      | test_master_1l_investigator | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is not          | is not       |
      | test_master_1l_investigator | Scenario Manager - IETWLMSP->Bulk Operations                             | SM Bulk Operations - List Operations     | is not          | is not       |
    #Scenario Manager - IETWLMTF
      | test_master_1l_investigator | Scenario Manager - IETWLMTF                                              |                                          | is not          | is not       |
      | test_master_1l_investigator | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_master_1l_investigator | Scenario Manager - IETWLMTF->Shared List Management                      | Transaction Filtering Configurations     | is not          | is not       |
      | test_master_1l_investigator | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is not          | is not       |
      | test_master_1l_investigator | Scenario Manager - IETWLMTF->Bulk Operations                             | SM Bulk Operations - List Operations     | is not          | is not       |
    #Application Builder
      | test_master_1l_investigator | Application Builder                                                      |                                          | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->View All Applications                               | Application List                         | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->New Application                                     | Application : Create                     | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Wizards->Section Generator                          | Generate Section                         | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Wizards->Field Generator                            | Generate Fields                          | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Import Application                                  | Upload                                   | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Application Parameters                              | Application Parameters                   | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Reload Applications                                 |                                          | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Search->Recently Changed                            | Recently Changed                         | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Search->General Search                              | Screen Search                            | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Set up->Config Objects                              | Config Objects                           | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Set up->Config Params                               | Config Params                            | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Set up->App Config                                  | App Config                               | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Dashboard Manager                                   | Dashboard Manager                        | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->SQL Test Results                                    | SQL Test Results                         | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration                 | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Procedures                                          | Procedures List                          | is not          | is not       |
      #| test_master_1l_investigator | Application Builder->Application Triggers                                | Application Triggers                     | is not          | is not       |
    #Watchlist Manager
                  # Lists
      | test_master_1l_investigator | Watchlist Manager->Lists                                                 |                                          | is              | is not       |
      | test_master_1l_investigator | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is              | is           |
      | test_master_1l_investigator | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is              | is           |
      | test_master_1l_investigator | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager - Select List     | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is not          | is not       |
             # Administration
      | test_master_1l_investigator | Watchlist Manager->Administration                                        |                                          | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is not          | is not       |
                  # Match Exclusion
      | test_master_1l_investigator | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is not          | is not       |
                  # Synonyms
      | test_master_1l_investigator | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                            | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration            | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration            | is not          | is not       |
                  # Business Areas
      | test_master_1l_investigator | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is not          | is not       |
                  # Processing
      | test_master_1l_investigator | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_master_1l_investigator | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
             # Ad hoc Lookup
      | test_master_1l_investigator | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                            | is              | is           |
             # Email Admin Table
      | test_master_1l_investigator | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table                | is not          | is not       |
             # Test Message
      | test_master_1l_investigator | Watchlist Manager->Test Message                                          | Test Message                             | is not          | is not       |
    #Compliance Simulation
      | test_master_1l_investigator | Compliance Simulation                                                    |                                          | is not          | is not       |
      | test_master_1l_investigator | Compliance Simulation->CDD Simulation                                    |                                          | is not          | is not       |
      | test_master_1l_investigator | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is not          | is not       |
      | test_master_1l_investigator | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is not          | is not       |

    @MenuItems_2ndLineCompliance
    Examples:
      | user                      | page                                                                     | title                                    | isItemAvailable | isStepActive |
    #My Work
      | test_master_2l_compliance | My Work->Home                                                            | Home Page                                | is              | is           |
                  # My Alerts
      | test_master_2l_compliance | My Work->My Alerts                                                       |                                          | is              | is not       |
      | test_master_2l_compliance | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is              | is           |
      | test_master_2l_compliance | My Work->My Alerts->Create Alert                                         | Create Alert                             | is not          | is not       |
                  # Get Next SP Alert
      | test_master_2l_compliance | My Work->Get Next SP Alert                                               |                                          | is not          | is not       |
                  # Get Next TF Alert
      | test_master_2l_compliance | My Work->Get Next TF Alert                                               |                                          | is not          | is not       |
                  # My Cases
      | test_master_2l_compliance | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_master_2l_compliance | My Work->My Cases->My Active Cases                                       | My Cases                                 | is not          | is not       |
      | test_master_2l_compliance | My Work->My Cases->Create Case                                           | Create Case                              | is not          | is not       |
                  # My Minor Groups
      | test_master_2l_compliance | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      | test_master_2l_compliance | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is not          | is not       |
      | test_master_2l_compliance | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is not          | is not       |
                  # My Tasks
      | test_master_2l_compliance | My Work->My Tasks                                                        |                                          | is              | is not       |
      | test_master_2l_compliance | My Work->My Tasks->Daily View                                            | My Tasks                                 | is              | is           |
      | test_master_2l_compliance | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is              | is           |
      | test_master_2l_compliance | My Work->My Tasks->Overdue                                               | My Tasks                                 | is              | is           |
                  # My Delegated Tasks
      | test_master_2l_compliance | My Work->My Delegated Tasks                                              |                                          | is              | is not       |
      | test_master_2l_compliance | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is              | is           |
      | test_master_2l_compliance | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is              | is           |
      | test_master_2l_compliance | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is              | is           |
                  # My Notifications
      | test_master_2l_compliance | My Work->My Notifications                                                |                                          | is              | is not       |
      | test_master_2l_compliance | My Work->My Notifications->Inbox                                         | Notifications                            | is              | is           |
      | test_master_2l_compliance | My Work->My Notifications->Sent Items                                    | Notifications                            | is              | is           |
      | test_master_2l_compliance | My Work->My Notifications->Deleted Items                                 | Notifications                            | is              | is           |
    #Group Work
      | test_master_2l_compliance | Group Work                                                               |                                          | is              | is not       |
      | test_master_2l_compliance | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_master_2l_compliance | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      | test_master_2l_compliance | Group Work->All Screening Batches                                        | All Screening Batches                    | is              | is           |
      | test_master_2l_compliance | Group Work->Acquisition Progress                                         | Acquisition Progress                     | is              | is           |
      | test_master_2l_compliance | Group Work->All Minor Groups                                             | Search Minor Groups                      | is not          | is not       |
      | test_master_2l_compliance | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | test_master_2l_compliance | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is not          | is not       |
    #Back Office
                  # Subjects
      | test_master_2l_compliance | Back Office                                                              |                                          | is              | is not       |
      | test_master_2l_compliance | Back Office->Customers                                                   | Search Subjects                          | is              | is           |
      | test_master_2l_compliance | Back Office->Transactions                                                | Search Transactions                      | is not          | is not       |
      | test_master_2l_compliance | Back Office->Associated Parties                                          | Search Subjects                          | is not          | is not       |
    #Dashboards
      | test_master_2l_compliance | Dashboards                                                               |                                          | is              | is not       |
      | test_master_2l_compliance | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is              | is           |
      | test_master_2l_compliance | Dashboards->Sanctions, PEP & Adverse Media MIS Alerts                    | Sanctions, PEP & Adverse Media           | is              | is           |
      | test_master_2l_compliance | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
    #Administration
      | test_master_2l_compliance | Administration                                                           |                                          | is              | is not       |
                  # Authentication
      | test_master_2l_compliance | Administration->Authentication                                           |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->Authentication->Users                                    | Users                                    | is not          | is not       |
      | test_master_2l_compliance | Administration->Authentication->Create User                              | Create User                              | is not          | is not       |
      | test_master_2l_compliance | Administration->Authentication->Groups                                   | Groups                                   | is not          | is not       |
      | test_master_2l_compliance | Administration->Authentication->Create Group                             | Create Group                             | is not          | is not       |
      | test_master_2l_compliance | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is not          | is not       |
      | test_master_2l_compliance | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is not          | is not       |
                  # User Monitoring
      | test_master_2l_compliance | Administration->User Monitoring                                          |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is not          | is not       |
                  # Authorisation
      | test_master_2l_compliance | Administration->Authorisation                                            |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->Authorisation->Roles                                     | Roles                                    | is not          | is not       |
      | test_master_2l_compliance | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is not          | is not       |
      | test_master_2l_compliance | Administration->Authorisation->Domains                                   | Domains                                  | is not          | is not       |
      | test_master_2l_compliance | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is not          | is not       |
                  # Auditing
      | test_master_2l_compliance | Administration->Auditing                                                 |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is not          | is not       |
      | test_master_2l_compliance | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is not          | is not       |
      | test_master_2l_compliance | Administration->Auditing->User Summary                                   | User Summary                             | is not          | is not       |
      | test_master_2l_compliance | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is not          | is not       |
      | test_master_2l_compliance | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is not          | is not       |
                  # Security
      | test_master_2l_compliance | Administration->Security                                                 |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->Security->Security Classifications                       | Security Classifications                 | is not          | is not       |
      | test_master_2l_compliance | Administration->Security->Authentication Control                         | Authentication Control                   | is not          | is not       |
                  # Session Management
      | test_master_2l_compliance | Administration->Session Management                                       |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->Session Management->Active Sessions                      | Active Sessions                          | is not          | is not       |
      | test_master_2l_compliance | Administration->Session Management->Session Parameters                   | Session Parameters                       | is not          | is not       |
                  # Scheduler
      | test_master_2l_compliance | Administration->Scheduler                                                |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is not          | is not       |
                  # Connectivity
      | test_master_2l_compliance | Administration->Connectivity                                             |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->Connectivity->Dynamic DataSources                        | Dynamic DataSources                      | is not          | is not       |
      | test_master_2l_compliance | Administration->Connectivity->DataSource Parameters                      | DataSource Parameters                    | is not          | is not       |
      | test_master_2l_compliance | Administration->Connectivity->External Connectors                        | External Connector List                  | is not          | is not       |
                  # Maintenance
      | test_master_2l_compliance | Administration->Maintenance                                              |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is not          | is not       |
      | test_master_2l_compliance | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is not          | is not       |
      | test_master_2l_compliance | Administration->Maintenance->Branches                                    | Branches                                 | is not          | is not       |
      | test_master_2l_compliance | Administration->Maintenance->Countries                                   | Countries                                | is not          | is not       |
      | test_master_2l_compliance | Administration->Maintenance->Currencies                                  | Currencies                               | is not          | is not       |
      | test_master_2l_compliance | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is not          | is not       |
      | test_master_2l_compliance | Administration->Maintenance->Customer Types                              | Customer Types                           | is not          | is not       |
      | test_master_2l_compliance | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is not          | is not       |
      | test_master_2l_compliance | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is not          | is not       |
      | test_master_2l_compliance | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is not          | is not       |
                  # System
      | test_master_2l_compliance | Administration->System                                                   |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->System->Installed Modules                                | Installed Modules                        | is not          | is not       |
      | test_master_2l_compliance | Administration->System->System Parameters                                | System Parameters                        | is not          | is not       |
      | test_master_2l_compliance | Administration->System->Licencing                                        | Licencing                                | is not          | is not       |
                  # Config Management
      | test_master_2l_compliance | Administration->Config Management                                        |                                          | is not          | is not       |
      | test_master_2l_compliance | Administration->Config Management->Menu Editor                           | Menu Editor                              | is not          | is not       |
      | test_master_2l_compliance | Administration->Config Management->Import Configuration                  | Configuration                            | is not          | is not       |
      | test_master_2l_compliance | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is not          | is not       |
                  # Operations
      | test_master_2l_compliance | Administration->Operations                                               |                                          | is              | is not       |
      | test_master_2l_compliance | Administration->Operations->Lock Manager                                 | Lock Manager                             | is              | is           |
      | test_master_2l_compliance | Administration->Operations->System Metrics                               | System Metrics                           | is not          | is not       |
      | test_master_2l_compliance | Administration->Operations->Server States                                | Server States                            | is not          | is not       |
      | test_master_2l_compliance | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is not          | is not       |
      | test_master_2l_compliance | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is not          | is not       |
      | test_master_2l_compliance | Administration->Operations->Database Release History                     | Database Release History                 | is not          | is not       |
      | test_master_2l_compliance | Administration->Operations->Login Notices                                | Login Notices                            | is not          | is not       |
                  # Batch Process Monitor
      | test_master_2l_compliance | Administration->Batch Process Monitor                                    | Batch Processes                          | is              | is           |
                  # Queuing and Routing
      | test_master_2l_compliance | Administration->Queuing and Routing                                      |                                          | is not          | is not       |
      #| test_master_2l_compliance | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not          | is not       |
      #| test_master_2l_compliance | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not          | is not       |
      #| test_master_2l_compliance | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not          | is not       |
      #| test_master_2l_compliance | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not          | is not       |
      #| test_master_2l_compliance | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not          | is not       |
      #| test_master_2l_compliance | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not          | is not       |
    #Command And Control
      | test_master_2l_compliance | Command And Control                                                      |                                          | is              | is not       |
      | test_master_2l_compliance | Command And Control->Configuration                                       | Command And Control                      | is not          | is not       |
      | test_master_2l_compliance | Command And Control->Export Configuration                                | Command And Control                      | is not          | is not       |
      | test_master_2l_compliance | Command And Control->Import Configuration                                | Import Configuration                     | is not          | is not       |
      | test_master_2l_compliance | Command And Control->Reload Configuration                                |                                          | is not          | is not       |
      | test_master_2l_compliance | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |
      | test_master_2l_compliance | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is not          | is not       |
    #Workflow Configurator
      | test_master_2l_compliance | Workflow Configurator                                                    |                                          | is not          | is not       |
      | test_master_2l_compliance | Workflow Configurator->Workflows                                         | Workflow List                            | is not          | is not       |
      | test_master_2l_compliance | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is not          | is not       |
      | test_master_2l_compliance | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is not          | is not       |
      | test_master_2l_compliance | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is not          | is not       |
      | test_master_2l_compliance | Workflow Configurator->Reload Workflows                                  |                                          | is not          | is not       |
      | test_master_2l_compliance | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is not          | is not       |
    #Services Manager
      | test_master_2l_compliance | Services Manager                                                         |                                          | is not          | is not       |
      | test_master_2l_compliance | Services Manager->Services Configuration                                 | Services Manager                         | is not          | is not       |
      | test_master_2l_compliance | Services Manager->Import Configuration                                   | Import Configuration                     | is not          | is not       |
      | test_master_2l_compliance | Services Manager->Export Configuration                                   | Services Manager                         | is not          | is not       |
      | test_master_2l_compliance | Services Manager->Reload Configuration                                   |                                          | is not          | is not       |
      | test_master_2l_compliance | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is not          | is not       |
      | test_master_2l_compliance | Services Manager->Error Log                                              | Services Manager Error Log               | is not          | is not       |
      | test_master_2l_compliance | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is not          | is not       |
      | test_master_2l_compliance | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is not          | is not       |
      | test_master_2l_compliance | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is not          | is not       |
    #Scenario Manager - IETWLMSP
      | test_master_2l_compliance | Scenario Manager - IETWLMSP                                              |                                          | is not          | is not       |
      | test_master_2l_compliance | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_master_2l_compliance | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is not          | is not       |
      | test_master_2l_compliance | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is not          | is not       |
      | test_master_2l_compliance | Scenario Manager - IETWLMSP->Bulk Operations                             | SM Bulk Operations - List Operations     | is not          | is not       |
    #Scenario Manager - IETWLMTF
      | test_master_2l_compliance | Scenario Manager - IETWLMTF                                              |                                          | is not          | is not       |
      | test_master_2l_compliance | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_master_2l_compliance | Scenario Manager - IETWLMTF->Shared List Management                      | Transaction Filtering Configurations     | is not          | is not       |
      | test_master_2l_compliance | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is not          | is not       |
      | test_master_2l_compliance | Scenario Manager - IETWLMTF->Bulk Operations                             | SM Bulk Operations - List Operations     | is not          | is not       |
    #Application Builder
      | test_master_2l_compliance | Application Builder                                                      |                                          | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->View All Applications                               | Application List                         | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->New Application                                     | Application : Create                     | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Wizards->Section Generator                          | Generate Section                         | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Wizards->Field Generator                            | Generate Fields                          | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Import Application                                  | Upload                                   | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Application Parameters                              | Application Parameters                   | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Reload Applications                                 |                                          | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Search->Recently Changed                            | Recently Changed                         | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Search->General Search                              | Screen Search                            | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Set up->Config Objects                              | Config Objects                           | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Set up->Config Params                               | Config Params                            | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Set up->App Config                                  | App Config                               | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Dashboard Manager                                   | Dashboard Manager                        | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->SQL Test Results                                    | SQL Test Results                         | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration                 | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Procedures                                          | Procedures List                          | is not          | is not       |
      #| test_master_2l_compliance | Application Builder->Application Triggers                                | Application Triggers                     | is not          | is not       |
    #Watchlist Manager
                  # Lists
      | test_master_2l_compliance | Watchlist Manager->Lists                                                 |                                          | is              | is not       |
      | test_master_2l_compliance | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is              | is           |
      | test_master_2l_compliance | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is              | is           |
      | test_master_2l_compliance | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager - Select List     | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is not          | is not       |
             # Administration
      | test_master_2l_compliance | Watchlist Manager->Administration                                        |                                          | is              | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is              | is           |
      | test_master_2l_compliance | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is              | is           |
      | test_master_2l_compliance | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is not          | is not       |
                  # Match Exclusion
      | test_master_2l_compliance | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is not          | is not       |
                  # Synonyms
      | test_master_2l_compliance | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                            | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration            | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration            | is not          | is not       |
                  # Business Areas
      | test_master_2l_compliance | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is not          | is not       |
                  # Processing
      | test_master_2l_compliance | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_master_2l_compliance | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
                  # Ad hoc Lookup
      | test_master_2l_compliance | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                            | is              | is           |
                  # Email Admin Table
      | test_master_2l_compliance | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table                | is              | is           |
                  # Test Message
      | test_master_2l_compliance | Watchlist Manager->Test Message                                          | Test Message                             | is not          | is not       |
    #Compliance Simulation
      | test_master_2l_compliance | Compliance Simulation                                                    |                                          | is not          | is not       |
      | test_master_2l_compliance | Compliance Simulation->CDD Simulation                                    |                                          | is not          | is not       |
      | test_master_2l_compliance | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is not          | is not       |
      | test_master_2l_compliance | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is not          | is not       |

    @MenuItems_FCRSSuperAdmin
    Examples:
      | user                 | page                                                                     | title                                    | isItemAvailable | isStepActive |
  #My Work
      | test_fcrs_superadmin | My Work->Home                                                            | Home Page                                | is              | is not       |
                  # My Alerts
      | test_fcrs_superadmin | My Work->My Alerts                                                       |                                          | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Alerts->Create Alert                                         | Create Alert                             | is not          | is not       |
                  # Get Next SP Alert
      | test_fcrs_superadmin | My Work->Get Next SP Alert                                               |                                          | is not          | is not       |
                  # Get Next TF Alert
      | test_fcrs_superadmin | My Work->Get Next TF Alert                                               |                                          | is not          | is not       |
                  # My Cases
      | test_fcrs_superadmin | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Cases->My Active Cases                                       | My Cases                                 | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Cases->Create Case                                           | Create Case                              | is not          | is not       |
                  # My Minor Groups
      | test_fcrs_superadmin | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is not          | is not       |
                  # My Tasks
      | test_fcrs_superadmin | My Work->My Tasks                                                        |                                          | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Tasks->Daily View                                            | My Tasks                                 | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Tasks->Overdue                                               | My Tasks                                 | is not          | is not       |
                  # My Delegated Tasks
      | test_fcrs_superadmin | My Work->My Delegated Tasks                                              |                                          | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is not          | is not       |
                  # My Notifications
      | test_fcrs_superadmin | My Work->My Notifications                                                |                                          | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Notifications->Inbox                                         | Notifications                            | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Notifications->Sent Items                                    | Notifications                            | is not          | is not       |
      | test_fcrs_superadmin | My Work->My Notifications->Deleted Items                                 | Notifications                            | is not          | is not       |
    #Group Work
      | test_fcrs_superadmin | Group Work                                                               |                                          | is              | is not       |
      | test_fcrs_superadmin | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_fcrs_superadmin | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      | test_fcrs_superadmin | Group Work->All Screening Batches                                        | All Screening Batches                    | is              | is           |
      | test_fcrs_superadmin | Group Work->Acquisition Progress                                         | Acquisition Progress                     | is              | is           |
      | test_fcrs_superadmin | Group Work->All Minor Groups                                             | Search Minor Groups                      | is not          | is not       |
      | test_fcrs_superadmin | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | test_fcrs_superadmin | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is not          | is not       |
    #Back Office
                  # Subjects
      | test_fcrs_superadmin | Back Office                                                              |                                          | is not          | is not       |
      | test_fcrs_superadmin | Back Office->Customers                                                   | Search Subjects                          | is not          | is not       |
      | test_fcrs_superadmin | Back Office->Transactions                                                | Search Transactions                      | is not          | is not       |
      | test_fcrs_superadmin | Back Office->Associated Parties                                          | Search Subjects                          | is not          | is not       |
    #Dashboards
      | test_fcrs_superadmin | Dashboards                                                               |                                          | is not          | is not       |
      | test_fcrs_superadmin | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is not          | is not       |
      | test_fcrs_superadmin | Dashboards->Sanctions, PEP & Adverse Media MIS Alerts                    | Sanctions, PEP & Adverse Media           | is not          | is not       |
      | test_fcrs_superadmin | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
    #Administration
      | test_fcrs_superadmin | Administration                                                           |                                          | is              | is not       |
                  # Authentication
      | test_fcrs_superadmin | Administration->Authentication                                           |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->Authentication->Users                                    | Users                                    | is              | is           |
      | test_fcrs_superadmin | Administration->Authentication->Create User                              | Create User                              | is              | is           |
      | test_fcrs_superadmin | Administration->Authentication->Groups                                   | Groups                                   | is              | is           |
      | test_fcrs_superadmin | Administration->Authentication->Create Group                             | Create Group                             | is              | is           |
      | test_fcrs_superadmin | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is              | is           |
      | test_fcrs_superadmin | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is              | is           |
                  # User Monitoring
      | test_fcrs_superadmin | Administration->User Monitoring                                          |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is              | is           |
                  # Authorisation
      | test_fcrs_superadmin | Administration->Authorisation                                            |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->Authorisation->Roles                                     | Roles                                    | is              | is           |
      | test_fcrs_superadmin | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is              | is           |
      | test_fcrs_superadmin | Administration->Authorisation->Domains                                   | Domains                                  | is              | is           |
      | test_fcrs_superadmin | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is              | is           |
                  # Auditing
      | test_fcrs_superadmin | Administration->Auditing                                                 |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is              | is           |
      | test_fcrs_superadmin | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is              | is           |
      | test_fcrs_superadmin | Administration->Auditing->User Summary                                   | User Summary                             | is              | is           |
      | test_fcrs_superadmin | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is              | is           |
      | test_fcrs_superadmin | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is              | is           |
                  # Security
      | test_fcrs_superadmin | Administration->Security                                                 |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->Security->Security Classifications                       | Security Classifications                 | is              | is           |
      | test_fcrs_superadmin | Administration->Security->Authentication Control                         | Authentication Control                   | is              | is           |
                  # Session Management
      | test_fcrs_superadmin | Administration->Session Management                                       |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->Session Management->Active Sessions                      | Active Sessions                          | is              | is           |
      | test_fcrs_superadmin | Administration->Session Management->Session Parameters                   | Session Parameters                       | is              | is           |
                  # Scheduler
      | test_fcrs_superadmin | Administration->Scheduler                                                |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is              | is           |
                  # Connectivity
      | test_fcrs_superadmin | Administration->Connectivity                                             |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->Connectivity->Dynamic DataSources                        | Dynamic DataSources                      | is              | is           |
      | test_fcrs_superadmin | Administration->Connectivity->DataSource Parameters                      | DataSource Parameters                    | is              | is           |
      | test_fcrs_superadmin | Administration->Connectivity->External Connectors                        | External Connector List                  | is              | is           |
                  # Maintenance
      | test_fcrs_superadmin | Administration->Maintenance                                              |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is              | is           |
      | test_fcrs_superadmin | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is              | is           |
      | test_fcrs_superadmin | Administration->Maintenance->Branches                                    | Branches                                 | is              | is           |
      | test_fcrs_superadmin | Administration->Maintenance->Countries                                   | Countries                                | is              | is           |
      | test_fcrs_superadmin | Administration->Maintenance->Currencies                                  | Currencies                               | is              | is           |
      | test_fcrs_superadmin | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is              | is           |
      | test_fcrs_superadmin | Administration->Maintenance->Customer Types                              | Customer Types                           | is              | is           |
      | test_fcrs_superadmin | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is              | is           |
      | test_fcrs_superadmin | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is              | is           |
      | test_fcrs_superadmin | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is              | is           |
                  # System
      | test_fcrs_superadmin | Administration->System                                                   |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->System->Installed Modules                                | Installed Modules                        | is              | is           |
      | test_fcrs_superadmin | Administration->System->System Parameters                                | System Parameters                        | is              | is           |
      | test_fcrs_superadmin | Administration->System->Licencing                                        | Licencing                                | is              | is           |
                  # Config Management
      | test_fcrs_superadmin | Administration->Config Management                                        |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->Config Management->Menu Editor                           | Menu Editor                              | is              | is           |
      | test_fcrs_superadmin | Administration->Config Management->Import Configuration                  | Configuration                            | is              | is           |
      | test_fcrs_superadmin | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is              | is           |
                  # Operations
      | test_fcrs_superadmin | Administration->Operations                                               |                                          | is              | is not       |
      | test_fcrs_superadmin | Administration->Operations->Lock Manager                                 | Lock Manager                             | is              | is           |
      | test_fcrs_superadmin | Administration->Operations->System Metrics                               | System Metrics                           | is              | is           |
      | test_fcrs_superadmin | Administration->Operations->Server States                                | Server States                            | is              | is           |
      | test_fcrs_superadmin | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is              | is           |
      | test_fcrs_superadmin | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is              | is           |
      | test_fcrs_superadmin | Administration->Operations->Database Release History                     | Database Release History                 | is              | is           |
      | test_fcrs_superadmin | Administration->Operations->Login Notices                                | Login Notices                            | is              | is           |
                  # Batch Process Monitor
      | test_fcrs_superadmin | Administration->Batch Process Monitor                                    | Batch Processes                          | is              | is           |
                  # Queuing and Routing
      | test_fcrs_superadmin | Administration->Queuing and Routing                                      |                                          | is not          | is not       |
      #| test_fcrs_superadmin | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not          | is not       |
      #| test_fcrs_superadmin | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not          | is not       |
      #| test_fcrs_superadmin | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not          | is not       |
      #| test_fcrs_superadmin | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not          | is not       |
      #| test_fcrs_superadmin | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not          | is not       |
      #| test_fcrs_superadmin | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not          | is not       |
    #Command And Control
      | test_fcrs_superadmin | Command And Control                                                      |                                          | is              | is not       |
      | test_fcrs_superadmin | Command And Control->Configuration                                       | Command And Control                      | is              | is           |
      | test_fcrs_superadmin | Command And Control->Export Configuration                                | Command And Control                      | is              | is           |
      | test_fcrs_superadmin | Command And Control->Import Configuration                                | Import Configuration                     | is              | is           |
      | test_fcrs_superadmin | Command And Control->Reload Configuration                                |                                          | is              | is not       |
      | test_fcrs_superadmin | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |
      | test_fcrs_superadmin | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is              | is           |
    #Workflow Configurator
      | test_fcrs_superadmin | Workflow Configurator                                                    |                                          | is              | is not       |
      | test_fcrs_superadmin | Workflow Configurator->Workflows                                         | Workflow List                            | is              | is           |
      | test_fcrs_superadmin | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is              | is           |
      | test_fcrs_superadmin | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is              | is           |
      | test_fcrs_superadmin | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is              | is           |
      | test_fcrs_superadmin | Workflow Configurator->Reload Workflows                                  |                                          | is              | is not       |
      | test_fcrs_superadmin | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is              | is           |
    #Services Manager
      | test_fcrs_superadmin | Services Manager                                                         |                                          | is              | is not       |
      | test_fcrs_superadmin | Services Manager->Services Configuration                                 | Services Manager                         | is              | is           |
      | test_fcrs_superadmin | Services Manager->Import Configuration                                   | Import Configuration                     | is              | is           |
      | test_fcrs_superadmin | Services Manager->Export Configuration                                   | Services Manager                         | is              | is           |
      | test_fcrs_superadmin | Services Manager->Reload Configuration                                   |                                          | is              | is not       |
      | test_fcrs_superadmin | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is              | is           |
      | test_fcrs_superadmin | Services Manager->Error Log                                              | Services Manager Error Log               | is              | is           |
      | test_fcrs_superadmin | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is              | is           |
      | test_fcrs_superadmin | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is              | is           |
      | test_fcrs_superadmin | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is              | is           |
    #Scenario Manager - IETWLMSP
      | test_fcrs_superadmin | Scenario Manager - IETWLMSP                                              |                                          | is              | is not       |
      | test_fcrs_superadmin | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is              | is           |
      | test_fcrs_superadmin | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is              | is           |
      | test_fcrs_superadmin | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is              | is           |
      | test_fcrs_superadmin | Scenario Manager - IETWLMSP->Bulk Operations                             | SM Bulk Operations - List Operations     | is              | is           |
    #Scenario Manager - IETWLMTF
      | test_fcrs_superadmin | Scenario Manager - IETWLMTF                                              |                                          | is              | is not       |
      | test_fcrs_superadmin | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is              | is           |
      | test_fcrs_superadmin | Scenario Manager - IETWLMTF->Shared List Management                      | Transaction Filtering Configurations     | is              | is           |
      | test_fcrs_superadmin | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is              | is           |
      | test_fcrs_superadmin | Scenario Manager - IETWLMTF->Bulk Operations                             | SM Bulk Operations - List Operations     | is              | is           |
    #Application Builder
      | test_fcrs_superadmin | Application Builder                                                      |                                          | is              | is not       |
      #| test_fcrs_superadmin | Application Builder->View All Applications                               | Application List                         | is              | is           |
      #| test_fcrs_superadmin | Application Builder->New Application                                     | Application : Create                     | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Wizards->Section Generator                          | Generate Section                         | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Wizards->Field Generator                            | Generate Fields                          | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Import Application                                  | Upload                                   | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Application Parameters                              | Application Parameters                   | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Reload Applications                                 |                                          | is              | is not       |
      #| test_fcrs_superadmin | Application Builder->Search->Recently Changed                            | Recently Changed                         | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Search->General Search                              | Screen Search                            | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Set up->Config Objects                              | Config Objects                           | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Set up->Config Params                               | Config Params                            | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Set up->App Config                                  | App Config                               | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Dashboard Manager                                   | Dashboard Manager                        | is              | is           |
      #| test_fcrs_superadmin | Application Builder->SQL Test Results                                    | SQL Test Results                         | is not          | is not       |
      #| test_fcrs_superadmin | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration                 | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Procedures                                          | Procedures List                          | is              | is           |
      #| test_fcrs_superadmin | Application Builder->Application Triggers                                | Application Triggers                     | is              | is           |
    #Watchlist Manager
                  # Lists
      | test_fcrs_superadmin | Watchlist Manager->Lists                                                 |                                          | is              | is not       |
      | test_fcrs_superadmin | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager - Select List     | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is              | is           |
             # Administration
      | test_fcrs_superadmin | Watchlist Manager->Administration                                        |                                          | is              | is not       |
      | test_fcrs_superadmin | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is              | is           |
                  # Match Exclusion
      | test_fcrs_superadmin | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is              | is not       |
      | test_fcrs_superadmin | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is              | is           |
                  # Synonyms
      | test_fcrs_superadmin | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                            | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration            | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration            | is              | is           |
                  # Business Areas
      | test_fcrs_superadmin | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is              | is           |
      | test_fcrs_superadmin | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is              | is           |
                  # Processing
      | test_fcrs_superadmin | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_fcrs_superadmin | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_fcrs_superadmin | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_fcrs_superadmin | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_fcrs_superadmin | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
                  # Ad hoc Lookup
      | test_fcrs_superadmin | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                            | is              | is           |
                  # Email Admin Table
      | test_fcrs_superadmin | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table                | is              | is           |
                  # Test Message
      | test_fcrs_superadmin | Watchlist Manager->Test Message                                          | Test Message                             | is              | is           |
    #Compliance Simulation
      | test_fcrs_superadmin | Compliance Simulation                                                    |                                          | is              | is not       |
      | test_fcrs_superadmin | Compliance Simulation->CDD Simulation                                    |                                          | is not          | is not       |
      | test_fcrs_superadmin | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is not          | is not       |
      | test_fcrs_superadmin | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is              | is           |

    @MenuItems_FCRSAdmin
    Examples:
      | user            | page                                                                     | title                                    | isItemAvailable | isStepActive |
  #My Work
      | test_fcrs_admin | My Work->Home                                                            | Home Page                                | is              | is not       |
                  # My Alerts
      | test_fcrs_admin | My Work->My Alerts                                                       |                                          | is not          | is not       |
      | test_fcrs_admin | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is not          | is not       |
      | test_fcrs_admin | My Work->My Alerts->Create Alert                                         | Create Alert                             | is not          | is not       |
                  # Get Next SP Alert
      | test_fcrs_admin | My Work->Get Next SP Alert                                               |                                          | is not          | is not       |
                  # Get Next TF Alert
      | test_fcrs_admin | My Work->Get Next TF Alert                                               |                                          | is not          | is not       |
                  # My Cases
      | test_fcrs_admin | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_fcrs_admin | My Work->My Cases->My Active Cases                                       | My Cases                                 | is not          | is not       |
      | test_fcrs_admin | My Work->My Cases->Create Case                                           | Create Case                              | is not          | is not       |
                  # My Minor Groups
      | test_fcrs_admin | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      | test_fcrs_admin | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is not          | is not       |
      | test_fcrs_admin | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is not          | is not       |
                  # My Tasks
      | test_fcrs_admin | My Work->My Tasks                                                        |                                          | is not          | is not       |
      | test_fcrs_admin | My Work->My Tasks->Daily View                                            | My Tasks                                 | is not          | is not       |
      | test_fcrs_admin | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is not          | is not       |
      | test_fcrs_admin | My Work->My Tasks->Overdue                                               | My Tasks                                 | is not          | is not       |
                  # My Delegated Tasks
      | test_fcrs_admin | My Work->My Delegated Tasks                                              |                                          | is not          | is not       |
      | test_fcrs_admin | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is not          | is not       |
      | test_fcrs_admin | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is not          | is not       |
      | test_fcrs_admin | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is not          | is not       |
                  # My Notifications
      | test_fcrs_admin | My Work->My Notifications                                                |                                          | is not          | is not       |
      | test_fcrs_admin | My Work->My Notifications->Inbox                                         | Notifications                            | is not          | is not       |
      | test_fcrs_admin | My Work->My Notifications->Sent Items                                    | Notifications                            | is not          | is not       |
      | test_fcrs_admin | My Work->My Notifications->Deleted Items                                 | Notifications                            | is not          | is not       |
    #Group Work
      | test_fcrs_admin | Group Work                                                               |                                          | is              | is not       |
      | test_fcrs_admin | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_fcrs_admin | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      | test_fcrs_admin | Group Work->All Screening Batches                                        | All Screening Batches                    | is              | is           |
      | test_fcrs_admin | Group Work->Acquisition Progress                                         | Acquisition Progress                     | is              | is           |
      | test_fcrs_admin | Group Work->All Minor Groups                                             | Search Minor Groups                      | is not          | is not       |
      | test_fcrs_admin | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | test_fcrs_admin | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is not          | is not       |
    #Back Office
                  # Subjects
      | test_fcrs_admin | Back Office                                                              |                                          | is not          | is not       |
      | test_fcrs_admin | Back Office->Customers                                                   | Search Subjects                          | is not          | is not       |
      | test_fcrs_admin | Back Office->Transactions                                                | Search Transactions                      | is not          | is not       |
      | test_fcrs_admin | Back Office->Associated Parties                                          | Search Subjects                          | is not          | is not       |
    #Dashboards
      | test_fcrs_admin | Dashboards                                                               |                                          | is not          | is not       |
      | test_fcrs_admin | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is not          | is not       |
      | test_fcrs_admin | Dashboards->Sanctions, PEP & Adverse Media MIS Alerts                    | Sanctions, PEP & Adverse Media           | is not          | is not       |
      | test_fcrs_admin | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
    #Administration
      | test_fcrs_admin | Administration                                                           |                                          | is              | is not       |
                  # Authentication
      | test_fcrs_admin | Administration->Authentication                                           |                                          | is              | is not       |
      | test_fcrs_admin | Administration->Authentication->Users                                    | Users                                    | is              | is           |
      | test_fcrs_admin | Administration->Authentication->Create User                              | Create User                              | is              | is           |
      | test_fcrs_admin | Administration->Authentication->Groups                                   | Groups                                   | is              | is           |
      | test_fcrs_admin | Administration->Authentication->Create Group                             | Create Group                             | is              | is           |
      | test_fcrs_admin | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is              | is           |
      | test_fcrs_admin | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is              | is           |
                  # User Monitoring
      | test_fcrs_admin | Administration->User Monitoring                                          |                                          | is              | is not       |
      | test_fcrs_admin | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is              | is           |
                  # Authorisation
      | test_fcrs_admin | Administration->Authorisation                                            |                                          | is              | is not       |
      | test_fcrs_admin | Administration->Authorisation->Roles                                     | Roles                                    | is              | is           |
      | test_fcrs_admin | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is              | is           |
      | test_fcrs_admin | Administration->Authorisation->Domains                                   | Domains                                  | is              | is           |
      | test_fcrs_admin | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is              | is           |
                  # Auditing
      | test_fcrs_admin | Administration->Auditing                                                 |                                          | is              | is not       |
      | test_fcrs_admin | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is              | is           |
      | test_fcrs_admin | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is              | is           |
      | test_fcrs_admin | Administration->Auditing->User Summary                                   | User Summary                             | is              | is           |
      | test_fcrs_admin | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is              | is           |
      | test_fcrs_admin | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is              | is           |
                  # Security
      | test_fcrs_admin | Administration->Security                                                 |                                          | is              | is not       |
      | test_fcrs_admin | Administration->Security->Security Classifications                       | Security Classifications                 | is              | is           |
      | test_fcrs_admin | Administration->Security->Authentication Control                         | Authentication Control                   | is              | is           |
                  # Session Management
      | test_fcrs_admin | Administration->Session Management                                       |                                          | is              | is not       |
      | test_fcrs_admin | Administration->Session Management->Active Sessions                      | Active Sessions                          | is              | is           |
      | test_fcrs_admin | Administration->Session Management->Session Parameters                   | Session Parameters                       | is              | is           |
                  # Scheduler
      | test_fcrs_admin | Administration->Scheduler                                                |                                          | is              | is not       |
      | test_fcrs_admin | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is              | is           |
                  # Connectivity
      | test_fcrs_admin | Administration->Connectivity                                             |                                          | is              | is not       |
      | test_fcrs_admin | Administration->Connectivity->Dynamic DataSources                        | Dynamic DataSources                      | is              | is           |
      | test_fcrs_admin | Administration->Connectivity->DataSource Parameters                      | DataSource Parameters                    | is              | is           |
      | test_fcrs_admin | Administration->Connectivity->External Connectors                        | External Connector List                  | is              | is           |

                  # Maintenance
      | test_fcrs_admin | Administration->Maintenance                                              |                                          | is              | is not       |
      | test_fcrs_admin | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is              | is           |
      | test_fcrs_admin | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is              | is           |
      | test_fcrs_admin | Administration->Maintenance->Branches                                    | Branches                                 | is              | is           |
      | test_fcrs_admin | Administration->Maintenance->Countries                                   | Countries                                | is              | is           |
      | test_fcrs_admin | Administration->Maintenance->Currencies                                  | Currencies                               | is              | is           |
      | test_fcrs_admin | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is              | is           |
      | test_fcrs_admin | Administration->Maintenance->Customer Types                              | Customer Types                           | is              | is           |
      | test_fcrs_admin | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is              | is           |
      | test_fcrs_admin | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is              | is           |
      | test_fcrs_admin | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is              | is           |
                  # System
      | test_fcrs_admin | Administration->System                                                   |                                          | is              | is not       |
      | test_fcrs_admin | Administration->System->Installed Modules                                | Installed Modules                        | is              | is           |
      | test_fcrs_admin | Administration->System->System Parameters                                | System Parameters                        | is              | is           |
      | test_fcrs_admin | Administration->System->Licencing                                        | Licencing                                | is              | is           |
                  # Config Management
      | test_fcrs_admin | Administration->Config Management                                        |                                          | is              | is not       |
      | test_fcrs_admin | Administration->Config Management->Menu Editor                           | Menu Editor                              | is              | is           |
      | test_fcrs_admin | Administration->Config Management->Import Configuration                  | Configuration                            | is              | is           |
      | test_fcrs_admin | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is              | is           |
                  # Operations
      | test_fcrs_admin | Administration->Operations                                               |                                          | is              | is not       |
      | test_fcrs_admin | Administration->Operations->Lock Manager                                 | Lock Manager                             | is              | is           |
      | test_fcrs_admin | Administration->Operations->System Metrics                               | System Metrics                           | is              | is           |
      | test_fcrs_admin | Administration->Operations->Server States                                | Server States                            | is              | is           |
      | test_fcrs_admin | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is              | is           |
      | test_fcrs_admin | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is              | is           |
      | test_fcrs_admin | Administration->Operations->Database Release History                     | Database Release History                 | is              | is           |
      | test_fcrs_admin | Administration->Operations->Login Notices                                | Login Notices                            | is              | is           |
                  # Batch Process Monitor
      | test_fcrs_admin | Administration->Batch Process Monitor                                    | Batch Processes                          | is              | is           |
                  # Queuing and Routing
      | test_fcrs_admin | Administration->Queuing and Routing                                      |                                          | is not          | is not       |
      #| test_fcrs_admin | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not          | is not       |
      #| test_fcrs_admin | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not          | is not       |
      #| test_fcrs_admin | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not          | is not       |
      #| test_fcrs_admin | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not          | is not       |
      #| test_fcrs_admin | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not          | is not       |
      #| test_fcrs_admin | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not          | is not       |
    #Command And Control
      | test_fcrs_admin | Command And Control                                                      |                                          | is              | is not       |
      | test_fcrs_admin | Command And Control->Configuration                                       | Command And Control                      | is              | is           |
      | test_fcrs_admin | Command And Control->Export Configuration                                | Command And Control                      | is              | is           |
      | test_fcrs_admin | Command And Control->Import Configuration                                | Import Configuration                     | is              | is           |
      | test_fcrs_admin | Command And Control->Reload Configuration                                |                                          | is              | is not       |
      | test_fcrs_admin | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |
      | test_fcrs_admin | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is              | is           |
    #Workflow Configurator
      | test_fcrs_admin | Workflow Configurator                                                    |                                          | is              | is not       |
      | test_fcrs_admin | Workflow Configurator->Workflows                                         | Workflow List                            | is              | is           |
      | test_fcrs_admin | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is              | is           |
      | test_fcrs_admin | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is              | is           |
      | test_fcrs_admin | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is              | is           |
      | test_fcrs_admin | Workflow Configurator->Reload Workflows                                  |                                          | is              | is not       |
      | test_fcrs_admin | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is              | is           |
    #Services Manager
      | test_fcrs_admin | Services Manager                                                         |                                          | is              | is not       |
      | test_fcrs_admin | Services Manager->Services Configuration                                 | Services Manager                         | is              | is not       |
      | test_fcrs_admin | Services Manager->Import Configuration                                   | Import Configuration                     | is              | is           |
      | test_fcrs_admin | Services Manager->Export Configuration                                   | Services Manager                         | is              | is           |
      | test_fcrs_admin | Services Manager->Reload Configuration                                   |                                          | is              | is not       |
      | test_fcrs_admin | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is              | is           |
      | test_fcrs_admin | Services Manager->Error Log                                              | Services Manager Error Log               | is              | is           |
      | test_fcrs_admin | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is              | is           |
      | test_fcrs_admin | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is              | is           |
      | test_fcrs_admin | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is              | is           |
    #Scenario Manager - IETWLMSP
      | test_fcrs_admin | Scenario Manager - IETWLMSP                                              |                                          | is              | is not       |
      | test_fcrs_admin | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is              | is           |
      | test_fcrs_admin | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is              | is           |
      | test_fcrs_admin | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is              | is           |
      | test_fcrs_admin | Scenario Manager - IETWLMSP->Bulk Operations                             | SM Bulk Operations - List Operations     | is              | is           |
    #Scenario Manager - IETWLMTF
      | test_fcrs_admin | Scenario Manager - IETWLMTF                                              |                                          | is              | is not       |
      | test_fcrs_admin | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is              | is           |
      | test_fcrs_admin | Scenario Manager - IETWLMTF->Shared List Management                      | Transaction Filtering Configurations     | is              | is           |
      | test_fcrs_admin | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is              | is           |
      | test_fcrs_admin | Scenario Manager - IETWLMTF->Bulk Operations                             | SM Bulk Operations - List Operations     | is              | is           |
    #Application Builder
      | test_fcrs_admin | Application Builder                                                      |                                          | is              | is not       |
      #| test_fcrs_admin | Application Builder->View All Applications                               | Application List                         | is              | is           |
      #| test_fcrs_admin | Application Builder->New Application                                     | Application : Create                     | is              | is           |
      #| test_fcrs_admin | Application Builder->Wizards->Section Generator                          | Generate Section                         | is              | is           |
      #| test_fcrs_admin | Application Builder->Wizards->Field Generator                            | Generate Fields                          | is              | is           |
      #| test_fcrs_admin | Application Builder->Import Application                                  | Upload                                   | is              | is           |
      #| test_fcrs_admin | Application Builder->Application Parameters                              | Application Parameters                   | is              | is           |
      #| test_fcrs_admin | Application Builder->Reload Applications                                 |                                          | is              | is not       |
      #| test_fcrs_admin | Application Builder->Search->Recently Changed                            | Recently Changed                         | is              | is           |
      #| test_fcrs_admin | Application Builder->Search->General Search                              | Screen Search                            | is              | is           |
      #| test_fcrs_admin | Application Builder->Set up->Config Objects                              | Config Objects                           | is              | is           |
      #| test_fcrs_admin | Application Builder->Set up->Config Params                               | Config Params                            | is              | is           |
      #| test_fcrs_admin | Application Builder->Set up->App Config                                  | App Config                               | is              | is           |
      #| test_fcrs_admin | Application Builder->Dashboard Manager                                   | Dashboard Manager                        | is              | is           |
      #| test_fcrs_admin | Application Builder->SQL Test Results                                    | SQL Test Results                         | is not          | is not       |
      #| test_fcrs_admin | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration                 | is              | is           |
      #| test_fcrs_admin | Application Builder->Procedures                                          | Procedures List                          | is              | is           |
      #| test_fcrs_admin | Application Builder->Application Triggers                                | Application Triggers                     | is              | is           |
    #Watchlist Manager
                  # Lists
      | test_fcrs_admin | Watchlist Manager->Lists                                                 |                                          | is              | is not       |
      | test_fcrs_admin | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager - Select List     | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is              | is           |
             # Administration
      | test_fcrs_admin | Watchlist Manager->Administration                                        |                                          | is              | is not       |
      | test_fcrs_admin | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is              | is           |
                  # Match Exclusion
      | test_fcrs_admin | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is              | is not       |
      | test_fcrs_admin | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is              | is           |
                  # Synonyms
      | test_fcrs_admin | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                            | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration            | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration            | is              | is           |
                  # Business Areas
      | test_fcrs_admin | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is              | is           |
      | test_fcrs_admin | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is              | is           |
                  # Processing
      | test_fcrs_admin | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_fcrs_admin | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_fcrs_admin | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_fcrs_admin | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_fcrs_admin | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
                  # Ad hoc Lookup
      | test_fcrs_admin | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                            | is              | is           |
                  # Email Admin Table
      | test_fcrs_admin | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table                | is              | is           |
                  # Test Message
      | test_fcrs_admin | Watchlist Manager->Test Message                                          | Test Message                             | is              | is           |
    #Compliance Simulation
      | test_fcrs_admin | Compliance Simulation                                                    |                                          | is              | is not       |
      | test_fcrs_admin | Compliance Simulation->CDD Simulation                                    |                                          | is not          | is not       |
      | test_fcrs_admin | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is not          | is not       |
      | test_fcrs_admin | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is              | is           |

    @MenuItems_FCRSTechTeam
    Examples:
      | user               | page                                                                     | title                                    | isItemAvailable | isStepActive |
  #My Work
      | test_fcrs_techteam | My Work->Home                                                            | Home Page                                | is              | is not       |
                  # My Alerts
      | test_fcrs_techteam | My Work->My Alerts                                                       |                                          | is not          | is not       |
      | test_fcrs_techteam | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is not          | is not       |
      | test_fcrs_techteam | My Work->My Alerts->Create Alert                                         | Create Alert                             | is not          | is not       |
                  # Get Next SP Alert
      | test_fcrs_techteam | My Work->Get Next SP Alert                                               |                                          | is not          | is not       |
                  # Get Next TF Alert
      | test_fcrs_techteam | My Work->Get Next TF Alert                                               |                                          | is not          | is not       |
                  # My Cases
      | test_fcrs_techteam | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_fcrs_techteam | My Work->My Cases->My Active Cases                                       | My Cases                                 | is not          | is not       |
      | test_fcrs_techteam | My Work->My Cases->Create Case                                           | Create Case                              | is not          | is not       |
                  # My Minor Groups
      | test_fcrs_techteam | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      | test_fcrs_techteam | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is not          | is not       |
      | test_fcrs_techteam | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is not          | is not       |
                  # My Tasks
      | test_fcrs_techteam | My Work->My Tasks                                                        |                                          | is not          | is not       |
      | test_fcrs_techteam | My Work->My Tasks->Daily View                                            | My Tasks                                 | is not          | is not       |
      | test_fcrs_techteam | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is not          | is not       |
      | test_fcrs_techteam | My Work->My Tasks->Overdue                                               | My Tasks                                 | is not          | is not       |
                  # My Delegated Tasks
      | test_fcrs_techteam | My Work->My Delegated Tasks                                              |                                          | is not          | is not       |
      | test_fcrs_techteam | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is not          | is not       |
      | test_fcrs_techteam | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is not          | is not       |
      | test_fcrs_techteam | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is not          | is not       |
                  # My Notifications
      | test_fcrs_techteam | My Work->My Notifications                                                |                                          | is not          | is not       |
      | test_fcrs_techteam | My Work->My Notifications->Inbox                                         | Notifications                            | is not          | is not       |
      | test_fcrs_techteam | My Work->My Notifications->Sent Items                                    | Notifications                            | is not          | is not       |
      | test_fcrs_techteam | My Work->My Notifications->Deleted Items                                 | Notifications                            | is not          | is not       |
    #Group Work
      | test_fcrs_techteam | Group Work                                                               |                                          | is              | is not       |
      | test_fcrs_techteam | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_fcrs_techteam | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      | test_fcrs_techteam | Group Work->All Screening Batches                                        | All Screening Batches                    | is not          | is not       |
      | test_fcrs_techteam | Group Work->Acquisition Progress                                         | Acquisition Progress                     | is not          | is not       |
      | test_fcrs_techteam | Group Work->All Minor Groups                                             | Search Minor Groups                      | is not          | is not       |
      | test_fcrs_techteam | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | test_fcrs_techteam | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is not          | is not       |
    #Back Office
                  # Subjects
      | test_fcrs_techteam | Back Office                                                              |                                          | is not          | is not       |
      | test_fcrs_techteam | Back Office->Customers                                                   | Search Subjects                          | is not          | is not       |
      | test_fcrs_techteam | Back Office->Transactions                                                | Search Transactions                      | is not          | is not       |
      | test_fcrs_techteam | Back Office->Associated Parties                                          | Search Subjects                          | is not          | is not       |
    #Dashboards
      | test_fcrs_techteam | Dashboards                                                               |                                          | is not          | is not       |
      | test_fcrs_techteam | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is not          | is not       |
      | test_fcrs_techteam | Dashboards->Sanctions, PEP & Adverse Media MIS Alerts                    | Sanctions, PEP & Adverse Media           | is not          | is not       |
      | test_fcrs_techteam | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
    #Administration
      | test_fcrs_techteam | Administration                                                           |                                          | is              | is not       |
                  # Authentication
      | test_fcrs_techteam | Administration->Authentication                                           |                                          | is not          | is not       |
      | test_fcrs_techteam | Administration->Authentication->Users                                    | Users                                    | is not          | is not       |
      | test_fcrs_techteam | Administration->Authentication->Create User                              | Create User                              | is not          | is not       |
      | test_fcrs_techteam | Administration->Authentication->Groups                                   | Groups                                   | is not          | is not       |
      | test_fcrs_techteam | Administration->Authentication->Create Group                             | Create Group                             | is not          | is not       |
      | test_fcrs_techteam | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is not          | is not       |
      | test_fcrs_techteam | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is not          | is not       |
                  # User Monitoring
      | test_fcrs_techteam | Administration->User Monitoring                                          |                                          | is not          | is not       |
      | test_fcrs_techteam | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is not          | is not       |
                  # Authorisation
      | test_fcrs_techteam | Administration->Authorisation                                            |                                          | is not          | is not       |
      | test_fcrs_techteam | Administration->Authorisation->Roles                                     | Roles                                    | is not          | is not       |
      | test_fcrs_techteam | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is not          | is not       |
      | test_fcrs_techteam | Administration->Authorisation->Domains                                   | Domains                                  | is not          | is not       |
      | test_fcrs_techteam | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is not          | is not       |
                  # Auditing
      | test_fcrs_techteam | Administration->Auditing                                                 |                                          | is not          | is not       |
      | test_fcrs_techteam | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is not          | is not       |
      | test_fcrs_techteam | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is not          | is not       |
      | test_fcrs_techteam | Administration->Auditing->User Summary                                   | User Summary                             | is not          | is not       |
      | test_fcrs_techteam | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is not          | is not       |
      | test_fcrs_techteam | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is not          | is not       |
                  # Security
      | test_fcrs_techteam | Administration->Security                                                 |                                          | is not          | is not       |
      | test_fcrs_techteam | Administration->Security->Security Classifications                       | Security Classifications                 | is not          | is not       |
      | test_fcrs_techteam | Administration->Security->Authentication Control                         | Authentication Control                   | is not          | is not       |
                  # Session Management
      | test_fcrs_techteam | Administration->Session Management                                       |                                          | is not          | is not       |
      | test_fcrs_techteam | Administration->Session Management->Active Sessions                      | Active Sessions                          | is not          | is not       |
      | test_fcrs_techteam | Administration->Session Management->Session Parameters                   | Session Parameters                       | is not          | is not       |
                  # Scheduler
      | test_fcrs_techteam | Administration->Scheduler                                                |                                          | is              | is not       |
      | test_fcrs_techteam | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is              | is           |
                  # Connectivity
      | test_fcrs_techteam | Administration->Connectivity                                             |                                          | is not          | is not       |
      | test_fcrs_techteam | Administration->Connectivity->Dynamic DataSources                        | Dynamic DataSources                      | is not          | is not       |
      | test_fcrs_techteam | Administration->Connectivity->DataSource Parameters                      | DataSource Parameters                    | is not          | is not       |
      | test_fcrs_techteam | Administration->Connectivity->External Connectors                        | External Connector List                  | is not          | is not       |
                  # Maintenance
      | test_fcrs_techteam | Administration->Maintenance                                              |                                          | is              | is not       |
      | test_fcrs_techteam | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is              | is           |
      | test_fcrs_techteam | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is              | is           |
      | test_fcrs_techteam | Administration->Maintenance->Branches                                    | Branches                                 | is              | is           |
      | test_fcrs_techteam | Administration->Maintenance->Countries                                   | Countries                                | is              | is           |
      | test_fcrs_techteam | Administration->Maintenance->Currencies                                  | Currencies                               | is              | is           |
      | test_fcrs_techteam | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is              | is           |
      | test_fcrs_techteam | Administration->Maintenance->Customer Types                              | Customer Types                           | is              | is           |
      | test_fcrs_techteam | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is              | is           |
      | test_fcrs_techteam | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is              | is           |
      | test_fcrs_techteam | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is              | is           |
                  # System
      | test_fcrs_techteam | Administration->System                                                   |                                          | is not          | is not       |
      | test_fcrs_techteam | Administration->System->Installed Modules                                | Installed Modules                        | is not          | is not       |
      | test_fcrs_techteam | Administration->System->System Parameters                                | System Parameters                        | is not          | is not       |
      | test_fcrs_techteam | Administration->System->Licencing                                        | Licencing                                | is not          | is not       |
                  # Config Management
      | test_fcrs_techteam | Administration->Config Management                                        |                                          | is not          | is not       |
      | test_fcrs_techteam | Administration->Config Management->Menu Editor                           | Menu Editor                              | is not          | is not       |
      | test_fcrs_techteam | Administration->Config Management->Import Configuration                  | Configuration                            | is not          | is not       |
      | test_fcrs_techteam | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is not          | is not       |
                  # Operations
      | test_fcrs_techteam | Administration->Operations                                               |                                          | is not          | is not       |
      | test_fcrs_techteam | Administration->Operations->Lock Manager                                 | Lock Manager                             | is not          | is not       |
      | test_fcrs_techteam | Administration->Operations->System Metrics                               | System Metrics                           | is not          | is not       |
      | test_fcrs_techteam | Administration->Operations->Server States                                | Server States                            | is not          | is not       |
      | test_fcrs_techteam | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is not          | is not       |
      | test_fcrs_techteam | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is not          | is not       |
      | test_fcrs_techteam | Administration->Operations->Database Release History                     | Database Release History                 | is not          | is not       |
      | test_fcrs_techteam | Administration->Operations->Login Notices                                | Login Notices                            | is not          | is not       |
                  # Batch Process Monitor
      | test_fcrs_techteam | Administration->Batch Process Monitor                                    | Batch Processes                          | is not          | is not       |
                  # Queuing and Routing
      | test_fcrs_techteam | Administration->Queuing and Routing                                      |                                          | is not          | is not       |
      #| test_fcrs_techteam | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not          | is not       |
      #| test_fcrs_techteam | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not          | is not       |
      #| test_fcrs_techteam | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not          | is not       |
      #| test_fcrs_techteam | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not          | is not       |
      #| test_fcrs_techteam | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not          | is not       |
      #| test_fcrs_techteam | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not          | is not       |
    #Command And Control
      | test_fcrs_techteam | Command And Control                                                      |                                          | is              | is not       |
      | test_fcrs_techteam | Command And Control->Configuration                                       | Command And Control                      | is              | is           |
      | test_fcrs_techteam | Command And Control->Export Configuration                                | Command And Control                      | is              | is           |
      | test_fcrs_techteam | Command And Control->Import Configuration                                | Import Configuration                     | is              | is           |
      | test_fcrs_techteam | Command And Control->Reload Configuration                                |                                          | is              | is not       |
      | test_fcrs_techteam | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |
      | test_fcrs_techteam | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is              | is           |
    #Workflow Configurator
      | test_fcrs_techteam | Workflow Configurator                                                    |                                          | is              | is not       |
      | test_fcrs_techteam | Workflow Configurator->Workflows                                         | Workflow List                            | is              | is           |
      | test_fcrs_techteam | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is              | is           |
      | test_fcrs_techteam | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is              | is           |
      | test_fcrs_techteam | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is              | is           |
      | test_fcrs_techteam | Workflow Configurator->Reload Workflows                                  |                                          | is              | is not       |
      | test_fcrs_techteam | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is              | is           |
    #Services Manager
      | test_fcrs_techteam | Services Manager                                                         |                                          | is              | is not       |
      | test_fcrs_techteam | Services Manager->Services Configuration                                 | Services Manager                         | is              | is           |
      | test_fcrs_techteam | Services Manager->Import Configuration                                   | Import Configuration                     | is              | is           |
      | test_fcrs_techteam | Services Manager->Export Configuration                                   | Services Manager                         | is              | is           |
      | test_fcrs_techteam | Services Manager->Reload Configuration                                   |                                          | is              | is not       |
      | test_fcrs_techteam | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is              | is           |
      | test_fcrs_techteam | Services Manager->Error Log                                              | Services Manager Error Log               | is              | is           |
      | test_fcrs_techteam | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is              | is           |
      | test_fcrs_techteam | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is              | is           |
      | test_fcrs_techteam | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is              | is           |
    #Scenario Manager - IETWLMSP
      | test_fcrs_techteam | Scenario Manager - IETWLMSP                                              |                                          | is              | is not       |
      | test_fcrs_techteam | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is              | is           |
      | test_fcrs_techteam | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is              | is           |
      | test_fcrs_techteam | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is              | is           |
      | test_fcrs_techteam | Scenario Manager - IETWLMSP->Bulk Operations                             | SM Bulk Operations - List Operations     | is              | is           |
    #Scenario Manager - IETWLMTF
      | test_fcrs_techteam | Scenario Manager - IETWLMTF                                              |                                          | is              | is not       |
      | test_fcrs_techteam | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is              | is           |
      | test_fcrs_techteam | Scenario Manager - IETWLMTF->Shared List Management                      | Transaction Filtering Configurations     | is              | is           |
      | test_fcrs_techteam | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is              | is           |
      | test_fcrs_techteam | Scenario Manager - IETWLMTF->Bulk Operations                             | SM Bulk Operations - List Operations     | is              | is           |
    #Application Builder
      | test_fcrs_techteam | Application Builder                                                      |                                          | is              | is not       |
      #| test_fcrs_techteam | Application Builder->View All Applications                               | Application List                         | is              | is           |
      #| test_fcrs_techteam | Application Builder->New Application                                     | Application : Create                     | is              | is           |
      #| test_fcrs_techteam | Application Builder->Wizards->Section Generator                          | Generate Section                         | is              | is           |
      #| test_fcrs_techteam | Application Builder->Wizards->Field Generator                            | Generate Fields                          | is              | is           |
      #| test_fcrs_techteam | Application Builder->Import Application                                  | Upload                                   | is              | is           |
      #| test_fcrs_techteam | Application Builder->Application Parameters                              | Application Parameters                   | is              | is           |
      #| test_fcrs_techteam | Application Builder->Reload Applications                                 |                                          | is              | is not       |
      #| test_fcrs_techteam | Application Builder->Search->Recently Changed                            | Recently Changed                         | is              | is           |
      #| test_fcrs_techteam | Application Builder->Search->General Search                              | Screen Search                            | is              | is           |
      #| test_fcrs_techteam | Application Builder->Set up->Config Objects                              | Config Objects                           | is              | is           |
      #| test_fcrs_techteam | Application Builder->Set up->Config Params                               | Config Params                            | is              | is           |
      #| test_fcrs_techteam | Application Builder->Set up->App Config                                  | App Config                               | is              | is           |
      #| test_fcrs_techteam | Application Builder->Dashboard Manager                                   | Dashboard Manager                        | is              | is           |
      #| test_fcrs_techteam | Application Builder->SQL Test Results                                    | SQL Test Results                         | is not          | is not       |
      #| test_fcrs_techteam | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration                 | is              | is           |
      #| test_fcrs_techteam | Application Builder->Procedures                                          | Procedures List                          | is              | is           |
      #| test_fcrs_techteam | Application Builder->Application Triggers                                | Application Triggers                     | is              | is           |
    #Watchlist Manager
                  # Lists
      | test_fcrs_techteam | Watchlist Manager->Lists                                                 |                                          | is              | is not       |
      | test_fcrs_techteam | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager - Select List     | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is              | is           |
             # Administration
      | test_fcrs_techteam | Watchlist Manager->Administration                                        |                                          | is              | is not       |
      | test_fcrs_techteam | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is              | is           |
                  # Match Exclusion
      | test_fcrs_techteam | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is              | is not       |
      | test_fcrs_techteam | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is              | is           |
                  # Synonyms
      | test_fcrs_techteam | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                            | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration            | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration            | is              | is           |
                  # Business Areas
      | test_fcrs_techteam | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is              | is           |
      | test_fcrs_techteam | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is              | is           |
                  # Processing
      | test_fcrs_techteam | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_fcrs_techteam | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_fcrs_techteam | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_fcrs_techteam | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_fcrs_techteam | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
                  # Ad hoc Lookup
      | test_fcrs_techteam | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                            | is not          | is not       |
                  # Email Admin Table
      | test_fcrs_techteam | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table                | is              | is           |
                  # Test Message
      | test_fcrs_techteam | Watchlist Manager->Test Message                                          | Test Message                             | is              | is           |
    #Compliance Simulation
      | test_fcrs_techteam | Compliance Simulation                                                    |                                          | is              | is not       |
      | test_fcrs_techteam | Compliance Simulation->CDD Simulation                                    |                                          | is not          | is not       |
      | test_fcrs_techteam | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is not          | is not       |
      | test_fcrs_techteam | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is              | is           |

    @MenuItems_FCRSSupport
    Examples:
      | user                  | page                                                                     | title                                    | isItemAvailable | isStepActive |
  #My Work
      | test_fcrs_supportteam | My Work->Home                                                            | Home Page                                | is not          | is not       |
                  # My Alerts
      | test_fcrs_supportteam | My Work->My Alerts                                                       |                                          | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Alerts->Create Alert                                         | Create Alert                             | is not          | is not       |
                  # Get Next SP Alert
      | test_fcrs_supportteam | My Work->Get Next SP Alert                                               |                                          | is not          | is not       |
                  # Get Next TF Alert
      | test_fcrs_supportteam | My Work->Get Next TF Alert                                               |                                          | is not          | is not       |
                  # My Cases
      | test_fcrs_supportteam | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Cases->My Active Cases                                       | My Cases                                 | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Cases->Create Case                                           | Create Case                              | is not          | is not       |
                  # My Minor Groups
      | test_fcrs_supportteam | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is not          | is not       |
                  # My Tasks
      | test_fcrs_supportteam | My Work->My Tasks                                                        |                                          | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Tasks->Daily View                                            | My Tasks                                 | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Tasks->Overdue                                               | My Tasks                                 | is not          | is not       |
                  # My Delegated Tasks
      | test_fcrs_supportteam | My Work->My Delegated Tasks                                              |                                          | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is not          | is not       |
                  # My Notifications
      | test_fcrs_supportteam | My Work->My Notifications                                                |                                          | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Notifications->Inbox                                         | Notifications                            | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Notifications->Sent Items                                    | Notifications                            | is not          | is not       |
      | test_fcrs_supportteam | My Work->My Notifications->Deleted Items                                 | Notifications                            | is not          | is not       |
    #Group Work
      | test_fcrs_supportteam | Group Work                                                               |                                          | is              | is not       |
      | test_fcrs_supportteam | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_fcrs_supportteam | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      | test_fcrs_supportteam | Group Work->All Screening Batches                                        | All Screening Batches                    | is              | is           |
      | test_fcrs_supportteam | Group Work->Acquisition Progress                                         | Acquisition Progress                     | is              | is           |
      | test_fcrs_supportteam | Group Work->All Minor Groups                                             | Search Minor Groups                      | is not          | is not       |
      | test_fcrs_supportteam | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | test_fcrs_supportteam | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is not          | is not       |
    #Back Office
                  # Subjects
      | test_fcrs_supportteam | Back Office                                                              |                                          | is not          | is not       |
      | test_fcrs_supportteam | Back Office->Customers                                                   | Search Subjects                          | is not          | is not       |
      | test_fcrs_supportteam | Back Office->Transactions                                                | Search Transactions                      | is not          | is not       |
      | test_fcrs_supportteam | Back Office->Associated Parties                                          | Search Subjects                          | is not          | is not       |
    #Dashboards
      | test_fcrs_supportteam | Dashboards                                                               |                                          | is not          | is not       |
      | test_fcrs_supportteam | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is not          | is not       |
      | test_fcrs_supportteam | Dashboards->Sanctions, PEP & Adverse Media MIS Alerts                    | Sanctions, PEP & Adverse Media           | is not          | is not       |
      | test_fcrs_supportteam | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
    #Administration
      | test_fcrs_supportteam | Administration                                                           |                                          | is not          | is not       |
                  # Authentication
      | test_fcrs_supportteam | Administration->Authentication                                           |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Authentication->Users                                    | Users                                    | is not          | is not       |
      | test_fcrs_supportteam | Administration->Authentication->Create User                              | Create User                              | is not          | is not       |
      | test_fcrs_supportteam | Administration->Authentication->Groups                                   | Groups                                   | is not          | is not       |
      | test_fcrs_supportteam | Administration->Authentication->Create Group                             | Create Group                             | is not          | is not       |
      | test_fcrs_supportteam | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is not          | is not       |
      | test_fcrs_supportteam | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is not          | is not       |
                  # User Monitoring
      | test_fcrs_supportteam | Administration->User Monitoring                                          |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is not          | is not       |
                  # Authorisation
      | test_fcrs_supportteam | Administration->Authorisation                                            |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Authorisation->Roles                                     | Roles                                    | is not          | is not       |
      | test_fcrs_supportteam | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is not          | is not       |
      | test_fcrs_supportteam | Administration->Authorisation->Domains                                   | Domains                                  | is not          | is not       |
      | test_fcrs_supportteam | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is not          | is not       |
                  # Auditing
      | test_fcrs_supportteam | Administration->Auditing                                                 |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is not          | is not       |
      | test_fcrs_supportteam | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is not          | is not       |
      | test_fcrs_supportteam | Administration->Auditing->User Summary                                   | User Summary                             | is not          | is not       |
      | test_fcrs_supportteam | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is not          | is not       |
      | test_fcrs_supportteam | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is not          | is not       |
                  # Security
      | test_fcrs_supportteam | Administration->Security                                                 |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Security->Security Classifications                       | Security Classifications                 | is not          | is not       |
      | test_fcrs_supportteam | Administration->Security->Authentication Control                         | Authentication Control                   | is not          | is not       |
                  # Session Management
      | test_fcrs_supportteam | Administration->Session Management                                       |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Session Management->Active Sessions                      | Active Sessions                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Session Management->Session Parameters                   | Session Parameters                       | is not          | is not       |
                  # Scheduler
      | test_fcrs_supportteam | Administration->Scheduler                                                |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is not          | is not       |
                  # Connectivity
      | test_fcrs_supportteam | Administration->Connectivity                                             |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Connectivity->Dynamic DataSources                        | Dynamic DataSources                      | is not          | is not       |
      | test_fcrs_supportteam | Administration->Connectivity->DataSource Parameters                      | DataSource Parameters                    | is not          | is not       |
      | test_fcrs_supportteam | Administration->Connectivity->External Connectors                        | External Connector List                  | is not          | is not       |
                  # Maintenance
      | test_fcrs_supportteam | Administration->Maintenance                                              |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is not          | is not       |
      | test_fcrs_supportteam | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is not          | is not       |
      | test_fcrs_supportteam | Administration->Maintenance->Branches                                    | Branches                                 | is not          | is not       |
      | test_fcrs_supportteam | Administration->Maintenance->Countries                                   | Countries                                | is not          | is not       |
      | test_fcrs_supportteam | Administration->Maintenance->Currencies                                  | Currencies                               | is not          | is not       |
      | test_fcrs_supportteam | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is not          | is not       |
      | test_fcrs_supportteam | Administration->Maintenance->Customer Types                              | Customer Types                           | is not          | is not       |
      | test_fcrs_supportteam | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is not          | is not       |
      | test_fcrs_supportteam | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is not          | is not       |
      | test_fcrs_supportteam | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is not          | is not       |
                  # System
      | test_fcrs_supportteam | Administration->System                                                   |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->System->Installed Modules                                | Installed Modules                        | is not          | is not       |
      | test_fcrs_supportteam | Administration->System->System Parameters                                | System Parameters                        | is not          | is not       |
      | test_fcrs_supportteam | Administration->System->Licencing                                        | Licencing                                | is not          | is not       |
                  # Config Management
      | test_fcrs_supportteam | Administration->Config Management                                        |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Config Management->Menu Editor                           | Menu Editor                              | is not          | is not       |
      | test_fcrs_supportteam | Administration->Config Management->Import Configuration                  | Configuration                            | is not          | is not       |
      | test_fcrs_supportteam | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is not          | is not       |
                  # Operations
      | test_fcrs_supportteam | Administration->Operations                                               |                                          | is not          | is not       |
      | test_fcrs_supportteam | Administration->Operations->Lock Manager                                 | Lock Manager                             | is not          | is not       |
      | test_fcrs_supportteam | Administration->Operations->System Metrics                               | System Metrics                           | is not          | is not       |
      | test_fcrs_supportteam | Administration->Operations->Server States                                | Server States                            | is not          | is not       |
      | test_fcrs_supportteam | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is not          | is not       |
      | test_fcrs_supportteam | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is not          | is not       |
      | test_fcrs_supportteam | Administration->Operations->Database Release History                     | Database Release History                 | is not          | is not       |
      | test_fcrs_supportteam | Administration->Operations->Login Notices                                | Login Notices                            | is not          | is not       |
                  # Batch Process Monitor
      | test_fcrs_supportteam | Administration->Batch Process Monitor                                    | Batch Processes                          | is not          | is not       |
                  # Queuing and Routing
      | test_fcrs_supportteam | Administration->Queuing and Routing                                      |                                          | is not          | is not       |
      #| test_fcrs_supportteam | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not          | is not       |
      #| test_fcrs_supportteam | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not          | is not       |
      #| test_fcrs_supportteam | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not          | is not       |
      #| test_fcrs_supportteam | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not          | is not       |
      #| test_fcrs_supportteam | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not          | is not       |
      #| test_fcrs_supportteam | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not          | is not       |
    #Command And Control
      | test_fcrs_supportteam | Command And Control                                                      |                                          | is              | is not       |
      | test_fcrs_supportteam | Command And Control->Configuration                                       | Command And Control                      | is not          | is not       |
      | test_fcrs_supportteam | Command And Control->Export Configuration                                | Command And Control                      | is not          | is not       |
      | test_fcrs_supportteam | Command And Control->Import Configuration                                | Import Configuration                     | is not          | is not       |
      | test_fcrs_supportteam | Command And Control->Reload Configuration                                |                                          | is not          | is not       |
      | test_fcrs_supportteam | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |
      | test_fcrs_supportteam | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is not          | is not       |
    #Workflow Configurator
      | test_fcrs_supportteam | Workflow Configurator                                                    |                                          | is not          | is not       |
      | test_fcrs_supportteam | Workflow Configurator->Workflows                                         | Workflow List                            | is not          | is not       |
      | test_fcrs_supportteam | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is not          | is not       |
      | test_fcrs_supportteam | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is not          | is not       |
      | test_fcrs_supportteam | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is not          | is not       |
      | test_fcrs_supportteam | Workflow Configurator->Reload Workflows                                  |                                          | is not          | is not       |
      | test_fcrs_supportteam | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is not          | is not       |
    #Services Manager
      | test_fcrs_supportteam | Services Manager                                                         |                                          | is not          | is not       |
      | test_fcrs_supportteam | Services Manager->Services Configuration                                 | Services Manager                         | is not          | is not       |
      | test_fcrs_supportteam | Services Manager->Import Configuration                                   | Import Configuration                     | is not          | is not       |
      | test_fcrs_supportteam | Services Manager->Export Configuration                                   | Services Manager                         | is not          | is not       |
      | test_fcrs_supportteam | Services Manager->Reload Configuration                                   |                                          | is not          | is not       |
      | test_fcrs_supportteam | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is not          | is not       |
      | test_fcrs_supportteam | Services Manager->Error Log                                              | Services Manager Error Log               | is not          | is not       |
      | test_fcrs_supportteam | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is not          | is not       |
      | test_fcrs_supportteam | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is not          | is not       |
      | test_fcrs_supportteam | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is not          | is not       |
    #Scenario Manager - IETWLMSP
      | test_fcrs_supportteam | Scenario Manager - IETWLMSP                                              |                                          | is not          | is not       |
      | test_fcrs_supportteam | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_fcrs_supportteam | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is not          | is not       |
      | test_fcrs_supportteam | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is not          | is not       |
      | test_fcrs_supportteam | Scenario Manager - IETWLMSP->Bulk Operations                             | SM Bulk Operations - List Operations     | is not          | is not       |
    #Scenario Manager - IETWLMTF
      | test_fcrs_supportteam | Scenario Manager - IETWLMTF                                              |                                          | is not          | is not       |
      | test_fcrs_supportteam | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_fcrs_supportteam | Scenario Manager - IETWLMTF->Shared List Management                      | Transaction Filtering Configurations     | is not          | is not       |
      | test_fcrs_supportteam | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is not          | is not       |
      | test_fcrs_supportteam | Scenario Manager - IETWLMTF->Bulk Operations                             | SM Bulk Operations - List Operations     | is not          | is not       |
    #Application Builder
      | test_fcrs_supportteam | Application Builder                                                      |                                          | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->View All Applications                               | Application List                         | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->New Application                                     | Application : Create                     | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Wizards->Section Generator                          | Generate Section                         | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Wizards->Field Generator                            | Generate Fields                          | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Import Application                                  | Upload                                   | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Application Parameters                              | Application Parameters                   | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Reload Applications                                 |                                          | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Search->Recently Changed                            | Recently Changed                         | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Search->General Search                              | Screen Search                            | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Set up->Config Objects                              | Config Objects                           | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Set up->Config Params                               | Config Params                            | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Set up->App Config                                  | App Config                               | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Dashboard Manager                                   | Dashboard Manager                        | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->SQL Test Results                                    | SQL Test Results                         | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration                 | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Procedures                                          | Procedures List                          | is not          | is not       |
      #| test_fcrs_supportteam | Application Builder->Application Triggers                                | Application Triggers                     | is not          | is not       |
    #Watchlist Manager
                  # Lists
      | test_fcrs_supportteam | Watchlist Manager->Lists                                                 |                                          | is              | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is              | is           |
      | test_fcrs_supportteam | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is              | is           |
      | test_fcrs_supportteam | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager - Select List     | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is not          | is not       |
             # Administration
      | test_fcrs_supportteam | Watchlist Manager->Administration                                        |                                          | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is not          | is not       |
                  # Match Exclusion
      | test_fcrs_supportteam | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is not          | is not       |
                  # Synonyms
      | test_fcrs_supportteam | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                            | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration            | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration            | is not          | is not       |
                  # Business Areas
      | test_fcrs_supportteam | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is not          | is not       |
                  # Processing
      | test_fcrs_supportteam | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_fcrs_supportteam | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
                  # Ad hoc Lookup
      | test_fcrs_supportteam | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                            | is not          | is not       |
                  # Email Admin Table
      | test_fcrs_supportteam | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table                | is not          | is not       |
                  # Test Message
      | test_fcrs_supportteam | Watchlist Manager->Test Message                                          | Test Message                             | is not          | is not       |
    #Compliance Simulation
      | test_fcrs_supportteam | Compliance Simulation                                                    |                                          | is not          | is not       |
      | test_fcrs_supportteam | Compliance Simulation->CDD Simulation                                    |                                          | is not          | is not       |
      | test_fcrs_supportteam | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is not          | is not       |
      | test_fcrs_supportteam | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is not          | is not       |

    @MenuItems_AdHoc
    Examples:
      | user                     | page                                                                     | title                                    | isItemAvailable | isStepActive |
  #My Work
      | test_master_adhoc_lookup | My Work->Home                                                            | Home Page                                | is not          | is not       |
                  # My Alerts
      | test_master_adhoc_lookup | My Work->My Alerts                                                       |                                          | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Alerts->Create Alert                                         | Create Alert                             | is not          | is not       |
                  # Get Next SP Alert
      | test_master_adhoc_lookup | My Work->Get Next SP Alert                                               |                                          | is not          | is not       |
                  # Get Next TF Alert
      | test_master_adhoc_lookup | My Work->Get Next TF Alert                                               |                                          | is not          | is not       |
                  # My Cases
      | test_master_adhoc_lookup | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Cases->My Active Cases                                       | My Cases                                 | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Cases->Create Case                                           | Create Case                              | is not          | is not       |
                  # My Minor Groups
      | test_master_adhoc_lookup | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is not          | is not       |
                  # My Tasks
      | test_master_adhoc_lookup | My Work->My Tasks                                                        |                                          | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Tasks->Daily View                                            | My Tasks                                 | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Tasks->Overdue                                               | My Tasks                                 | is not          | is not       |
                  # My Delegated Tasks
      | test_master_adhoc_lookup | My Work->My Delegated Tasks                                              |                                          | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is not          | is not       |
                  # My Notifications
      | test_master_adhoc_lookup | My Work->My Notifications                                                |                                          | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Notifications->Inbox                                         | Notifications                            | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Notifications->Sent Items                                    | Notifications                            | is not          | is not       |
      | test_master_adhoc_lookup | My Work->My Notifications->Deleted Items                                 | Notifications                            | is not          | is not       |
    #Group Work
      | test_master_adhoc_lookup | Group Work                                                               |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Group Work->All Alerts                                                   | Search Alerts                            | is not          | is not       |
      | test_master_adhoc_lookup | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is not          | is not       |
      | test_master_adhoc_lookup | Group Work->All Screening Batches                                        | All Screening Batches                    | is not          | is not       |
      | test_master_adhoc_lookup | Group Work->Acquisition Progress                                         | Acquisition Progress                     | is not          | is not       |
      | test_master_adhoc_lookup | Group Work->All Minor Groups                                             | Search Minor Groups                      | is not          | is not       |
      | test_master_adhoc_lookup | Group Work->All Cases                                                    | Search All Cases                         | is not          | is not       |
      | test_master_adhoc_lookup | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is not          | is not       |
    #Back Office
                  # Subjects
      | test_master_adhoc_lookup | Back Office                                                              |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Back Office->Customers                                                   | Search Subjects                          | is not          | is not       |
      | test_master_adhoc_lookup | Back Office->Transactions                                                | Search Transactions                      | is not          | is not       |
      | test_master_adhoc_lookup | Back Office->Associated Parties                                          | Search Subjects                          | is not          | is not       |
    #Dashboards
      | test_master_adhoc_lookup | Dashboards                                                               |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is not          | is not       |
      | test_master_adhoc_lookup | Dashboards->Sanctions, PEP & Adverse Media MIS Alerts                    | Sanctions, PEP & Adverse Media           | is not          | is not       |
      | test_master_adhoc_lookup | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
    #Administration
      | test_master_adhoc_lookup | Administration                                                           |                                          | is not          | is not       |
                  # Authentication
      | test_master_adhoc_lookup | Administration->Authentication                                           |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Authentication->Users                                    | Users                                    | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Authentication->Create User                              | Create User                              | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Authentication->Groups                                   | Groups                                   | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Authentication->Create Group                             | Create Group                             | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is not          | is not       |
                  # User Monitoring
      | test_master_adhoc_lookup | Administration->User Monitoring                                          |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is not          | is not       |
                  # Authorisation
      | test_master_adhoc_lookup | Administration->Authorisation                                            |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Authorisation->Roles                                     | Roles                                    | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Authorisation->Domains                                   | Domains                                  | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is not          | is not       |
                  # Auditing
      | test_master_adhoc_lookup | Administration->Auditing                                                 |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Auditing->User Summary                                   | User Summary                             | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is not          | is not       |
                  # Security
      | test_master_adhoc_lookup | Administration->Security                                                 |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Security->Security Classifications                       | Security Classifications                 | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Security->Authentication Control                         | Authentication Control                   | is not          | is not       |
                  # Session Management
      | test_master_adhoc_lookup | Administration->Session Management                                       |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Session Management->Active Sessions                      | Active Sessions                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Session Management->Session Parameters                   | Session Parameters                       | is not          | is not       |
                  # Scheduler
      | test_master_adhoc_lookup | Administration->Scheduler                                                |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is not          | is not       |
                  # Connectivity
      | test_master_adhoc_lookup | Administration->Connectivity                                             |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Connectivity->Dynamic DataSources                        | Dynamic DataSources                      | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Connectivity->DataSource Parameters                      | DataSource Parameters                    | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Connectivity->External Connectors                        | External Connector List                  | is not          | is not       |
                  # Maintenance
      | test_master_adhoc_lookup | Administration->Maintenance                                              |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Maintenance->Branches                                    | Branches                                 | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Maintenance->Countries                                   | Countries                                | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Maintenance->Currencies                                  | Currencies                               | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Maintenance->Customer Types                              | Customer Types                           | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is not          | is not       |
                  # System
      | test_master_adhoc_lookup | Administration->System                                                   |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->System->Installed Modules                                | Installed Modules                        | is not          | is not       |
      | test_master_adhoc_lookup | Administration->System->System Parameters                                | System Parameters                        | is not          | is not       |
      | test_master_adhoc_lookup | Administration->System->Licencing                                        | Licencing                                | is not          | is not       |
                  # Config Management
      | test_master_adhoc_lookup | Administration->Config Management                                        |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Config Management->Menu Editor                           | Menu Editor                              | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Config Management->Import Configuration                  | Configuration                            | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is not          | is not       |
                  # Operations
      | test_master_adhoc_lookup | Administration->Operations                                               |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Operations->Lock Manager                                 | Lock Manager                             | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Operations->System Metrics                               | System Metrics                           | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Operations->Server States                                | Server States                            | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Operations->Database Release History                     | Database Release History                 | is not          | is not       |
      | test_master_adhoc_lookup | Administration->Operations->Login Notices                                | Login Notices                            | is not          | is not       |
                  # Batch Process Monitor
      | test_master_adhoc_lookup | Administration->Batch Process Monitor                                    | Batch Processes                          | is not          | is not       |
                  # Queuing and Routing
      | test_master_adhoc_lookup | Administration->Queuing and Routing                                      |                                          | is not          | is not       |
      #| test_master_adhoc_lookup | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is not          | is not       |
      #| test_master_adhoc_lookup | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is not          | is not       |
      #| test_master_adhoc_lookup | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is not          | is not       |
      #| test_master_adhoc_lookup | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is not          | is not       |
      #| test_master_adhoc_lookup | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is not          | is not       |
      #| test_master_adhoc_lookup | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is not          | is not       |
    #Command And Control
      | test_master_adhoc_lookup | Command And Control                                                      |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Command And Control->Configuration                                       | Command And Control                      | is not          | is not       |
      | test_master_adhoc_lookup | Command And Control->Export Configuration                                | Command And Control                      | is not          | is not       |
      | test_master_adhoc_lookup | Command And Control->Import Configuration                                | Import Configuration                     | is not          | is not       |
      | test_master_adhoc_lookup | Command And Control->Reload Configuration                                |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Command And Control->Report Builder                                      | Report Builder                           | is not          | is not       |
      | test_master_adhoc_lookup | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is not          | is not       |
    #Workflow Configurator
      | test_master_adhoc_lookup | Workflow Configurator                                                    |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Workflow Configurator->Workflows                                         | Workflow List                            | is not          | is not       |
      | test_master_adhoc_lookup | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is not          | is not       |
      | test_master_adhoc_lookup | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is not          | is not       |
      | test_master_adhoc_lookup | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is not          | is not       |
      | test_master_adhoc_lookup | Workflow Configurator->Reload Workflows                                  |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is not          | is not       |
    #Services Manager
      | test_master_adhoc_lookup | Services Manager                                                         |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Services Manager->Services Configuration                                 | Services Manager                         | is not          | is not       |
      | test_master_adhoc_lookup | Services Manager->Import Configuration                                   | Import Configuration                     | is not          | is not       |
      | test_master_adhoc_lookup | Services Manager->Export Configuration                                   | Services Manager                         | is not          | is not       |
      | test_master_adhoc_lookup | Services Manager->Reload Configuration                                   |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is not          | is not       |
      | test_master_adhoc_lookup | Services Manager->Error Log                                              | Services Manager Error Log               | is not          | is not       |
      | test_master_adhoc_lookup | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is not          | is not       |
      | test_master_adhoc_lookup | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is not          | is not       |
      | test_master_adhoc_lookup | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is not          | is not       |
    #Scenario Manager - IETWLMSP
      | test_master_adhoc_lookup | Scenario Manager - IETWLMSP                                              |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_master_adhoc_lookup | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is not          | is not       |
      | test_master_adhoc_lookup | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is not          | is not       |
      | test_master_adhoc_lookup | Scenario Manager - IETWLMSP->Bulk Operations                             | SM Bulk Operations - List Operations     | is not          | is not       |
    #Scenario Manager - IETWLMTF
      | test_master_adhoc_lookup | Scenario Manager - IETWLMTF                                              |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_master_adhoc_lookup | Scenario Manager - IETWLMTF->Shared List Management                      | Transaction Filtering Configurations     | is not          | is not       |
      | test_master_adhoc_lookup | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is not          | is not       |
      | test_master_adhoc_lookup | Scenario Manager - IETWLMTF->Bulk Operations                             | SM Bulk Operations - List Operations     | is not          | is not       |
    #Application Builder
      | test_master_adhoc_lookup | Application Builder                                                      |                                          | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->View All Applications                               | Application List                         | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->New Application                                     | Application : Create                     | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Wizards->Section Generator                          | Generate Section                         | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Wizards->Field Generator                            | Generate Fields                          | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Import Application                                  | Upload                                   | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Application Parameters                              | Application Parameters                   | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Reload Applications                                 |                                          | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Search->Recently Changed                            | Recently Changed                         | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Search->General Search                              | Screen Search                            | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Set up->Config Objects                              | Config Objects                           | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Set up->Config Params                               | Config Params                            | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Set up->App Config                                  | App Config                               | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Dashboard Manager                                   | Dashboard Manager                        | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->SQL Test Results                                    | SQL Test Results                         | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->FTS Entity Configuration                            | FTS Entity Configuration                 | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Procedures                                          | Procedures List                          | is not          | is not       |
      #| test_master_adhoc_lookup | Application Builder->Application Triggers                                | Application Triggers                     | is not          | is not       |
    #Watchlist Manager
                  # Lists
      | test_master_adhoc_lookup | Watchlist Manager->Lists                                                 |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager - Select List     | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is not          | is not       |
             # Administration
      | test_master_adhoc_lookup | Watchlist Manager->Administration                                        |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is not          | is not       |
                  # Match Exclusion
      | test_master_adhoc_lookup | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is not          | is not       |
                  # Synonyms
      | test_master_adhoc_lookup | Watchlist Manager->Synonyms->Synonym Rules Manager                       | Synonym Rules                            | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Synonyms->Import Synonyms                             | Import Synonyms Configuration            | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Synonyms->Export Synonyms                             | Export Synonyms Configuration            | is not          | is not       |
                  # Business Areas
      | test_master_adhoc_lookup | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is not          | is not       |
                  # Processing
      | test_master_adhoc_lookup | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_master_adhoc_lookup | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
                  # Ad hoc Lookup
      | test_master_adhoc_lookup | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                            | is              | is           |
                  # Email Admin Table
      | test_master_adhoc_lookup | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table                | is not          | is not       |
                  # Test Message
      | test_master_adhoc_lookup | Watchlist Manager->Test Message                                          | Test Message                             | is not          | is not       |
    #Compliance Simulation
      | test_master_adhoc_lookup | Compliance Simulation                                                    |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Compliance Simulation->CDD Simulation                                    |                                          | is not          | is not       |
      | test_master_adhoc_lookup | Compliance Simulation->CDD Simulation->Risk Model Simulation             | Risk Model Simulation - Risk Models List | is not          | is not       |
      | test_master_adhoc_lookup | Compliance Simulation->WLM Simulation                                    | WLM Simulation                           | is not          | is not       |