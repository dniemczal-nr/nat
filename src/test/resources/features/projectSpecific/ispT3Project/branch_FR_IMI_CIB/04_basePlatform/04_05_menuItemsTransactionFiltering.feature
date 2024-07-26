#mvn clean verify -Dtags="@T3_04_05" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@T3BasePlatform
@ISPT3_branch_FR_IMI_CIB_04_basePlatform
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_04_05

@ignore
Feature: 04 Base platform - 05 - Menu item accessibility for Transaction filtering

  Scenario: A test for asserting that the L1AnalystMaker can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "L1AnalystMaker"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | False | True  |
      | My Work->My Cases->My Active Cases                                       | False | False |
      | My Work->My Cases->Create Case                                           | False | False |
      | My Work->My Minor Groups                                                 | False | True  |
      | My Work->My Minor Groups->My Minor Groups                                | False | False |
      | My Work->My Minor Groups->Create Minor Group                             | False | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | False | False |
      | Group Work->All Minor Groups                                             | False | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | False | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the L1AnalystChecker can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "L1AnalystChecker"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | False | True  |
      | My Work->My Cases->My Active Cases                                       | False | False |
      | My Work->My Cases->Create Case                                           | False | False |
      | My Work->My Minor Groups                                                 | False | True  |
      | My Work->My Minor Groups->My Minor Groups                                | False | False |
      | My Work->My Minor Groups->Create Minor Group                             | False | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | False | False |
      | Group Work->All Minor Groups                                             | False | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | False | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the L1Supervisor can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "L1Supervisor"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | False | True  |
      | My Work->My Cases->My Active Cases                                       | False | False |
      | My Work->My Cases->Create Case                                           | False | False |
      | My Work->My Minor Groups                                                 | False | True  |
      | My Work->My Minor Groups->My Minor Groups                                | False | False |
      | My Work->My Minor Groups->Create Minor Group                             | False | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | False | False |
      | Group Work->All Minor Groups                                             | False | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | False | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the L2HOMaker can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "L2HOMaker"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | True  | True  |
      | My Work->My Cases->My Active Cases                                       | True  | False |
      | My Work->My Cases->Create Case                                           | True  | False |
      | My Work->My Minor Groups                                                 | True  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | True  | False |
      | My Work->My Minor Groups->Create Minor Group                             | True  | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | False | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the L2HOChecker can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "L2HOChecker"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | True  | True  |
      | My Work->My Cases->My Active Cases                                       | True  | False |
      | My Work->My Cases->Create Case                                           | True  | False |
      | My Work->My Minor Groups                                                 | True  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | True  | False |
      | My Work->My Minor Groups->Create Minor Group                             | True  | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | False | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the L2AnalystMaker can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "L2AnalystMaker"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | True  | True  |
      | My Work->My Cases->My Active Cases                                       | True  | False |
      | My Work->My Cases->Create Case                                           | True  | False |
      | My Work->My Minor Groups                                                 | True  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | True  | False |
      | My Work->My Minor Groups->Create Minor Group                             | True  | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | False | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the L2AmlChecker can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "L2AmlChecker"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | True  | True  |
      | My Work->My Cases->My Active Cases                                       | True  | False |
      | My Work->My Cases->Create Case                                           | True  | False |
      | My Work->My Minor Groups                                                 | True  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | True  | False |
      | My Work->My Minor Groups->Create Minor Group                             | True  | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | False | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the L1AmlMaker can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "L1AmlMaker"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | True  | True  |
      | My Work->My Cases->My Active Cases                                       | True  | False |
      | My Work->My Cases->Create Case                                           | True  | False |
      | My Work->My Minor Groups                                                 | True  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | True  | False |
      | My Work->My Minor Groups->Create Minor Group                             | True  | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the L1AmlChecker can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "L1AmlChecker"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | True  | True  |
      | My Work->My Cases->My Active Cases                                       | True  | False |
      | My Work->My Cases->Create Case                                           | True  | False |
      | My Work->My Minor Groups                                                 | True  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | True  | False |
      | My Work->My Minor Groups->Create Minor Group                             | True  | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the L3AmlFx can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "L3AmlFx"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | True  | True  |
      | My Work->My Cases->My Active Cases                                       | True  | False |
      | My Work->My Cases->Create Case                                           | True  | False |
      | My Work->My Minor Groups                                                 | True  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | True  | False |
      | My Work->My Minor Groups->Create Minor Group                             | True  | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the FirstLevelControl can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "FirstLevelControl"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | False | True  |
      | My Work->My Alerts->My Active Alerts                                     | False | False |
      | My Work->Get Next TF Alert                                               | False | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | False | True  |
      | My Work->My Cases->My Active Cases                                       | False | False |
      | My Work->My Cases->Create Case                                           | False | False |
      | My Work->My Minor Groups                                                 | False | True  |
      | My Work->My Minor Groups->My Minor Groups                                | False | False |
      | My Work->My Minor Groups->Create Minor Group                             | False | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | False | False |
      | Group Work->All Minor Groups                                             | False | False |
      | Group Work->Transaction Worklist                                         | False | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the SecondLevelControl can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "SecondLevelControl"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | False | True  |
      | My Work->My Alerts->My Active Alerts                                     | False | False |
      | My Work->Get Next TF Alert                                               | False | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | False | True  |
      | My Work->My Cases->My Active Cases                                       | False | False |
      | My Work->My Cases->Create Case                                           | False | False |
      | My Work->My Minor Groups                                                 | False | True  |
      | My Work->My Minor Groups->My Minor Groups                                | False | False |
      | My Work->My Minor Groups->Create Minor Group                             | False | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | False | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the ThirdLevelControl can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "ThirdLevelControl"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | False | True  |
      | My Work->My Alerts->My Active Alerts                                     | False | False |
      | My Work->Get Next TF Alert                                               | False | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | False | True  |
      | My Work->My Cases->My Active Cases                                       | False | False |
      | My Work->My Cases->Create Case                                           | False | False |
      | My Work->My Minor Groups                                                 | False | True  |
      | My Work->My Minor Groups->My Minor Groups                                | False | False |
      | My Work->My Minor Groups->Create Minor Group                             | False | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the Gov2 can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "Gov2"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | False | True  |
      | My Work->My Alerts->My Active Alerts                                     | False | False |
      | My Work->Get Next TF Alert                                               | False | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | False | True  |
      | My Work->My Cases->My Active Cases                                       | False | False |
      | My Work->My Cases->Create Case                                           | False | False |
      | My Work->My Minor Groups                                                 | False | True  |
      | My Work->My Minor Groups->My Minor Groups                                | False | False |
      | My Work->My Minor Groups->Create Minor Group                             | False | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | True  | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | True  | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | True  | True  |
      | Administration->Maintenance->Account Statuses                            | True  | False |
      | Administration->Maintenance->Product Source Types                        | True  | False |
      | Administration->Maintenance->Branches                                    | True  | False |
      | Administration->Maintenance->Countries                                   | True  | False |
      | Administration->Maintenance->Currencies                                  | True  | False |
      | Administration->Maintenance->Customer Statuses                           | True  | False |
      | Administration->Maintenance->Customer Types                              | True  | False |
      | Administration->Maintenance->Lookup List                                 | True  | False |
      | Administration->Maintenance->Lookup Range List                           | True  | False |
      | Administration->Maintenance->Transaction Types                           | True  | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | True  | True  |
      | Administration->Operations->Lock Manager                                 | True  | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | True  | False |
      | Administration->Queuing and Routing                                      | True  | True  |
      | Administration->Queuing and Routing->Manage Queues                       | True  | False |
      | Administration->Queuing and Routing->Manage My Queues                    | True  | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | True  | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | True  | False |
      | Administration->Queuing and Routing->Manage Expressions                  | True  | False |
      | Administration->Queuing and Routing->Import Configuration                | True  | False |
      | Administration->Queuing and Routing->Export Configuration                | True  | False |
      | Administration->Queuing and Routing->Reload Configuration                | True  | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | True  | True  |
      | Watchlist Manager->Administration->Model Repository                      | True  | False |
      | Watchlist Manager->Administration->Data Source Manager                   | True  | False |
      | Watchlist Manager->Administration->Data Source Checks                    | True  | False |
      | Watchlist Manager->Administration->Data Labels                           | True  | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | True  | False |
      | Watchlist Manager->Administration->Export WLM config                     | True  | False |
      | Watchlist Manager->Administration->Import WLM config                     | True  | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | True  | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | True  | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | True  | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | True  | False |
      | Watchlist Manager->Administration->Text Normalization Test               | True  | False |
      | Watchlist Manager->Administration->Normalization Manager                 | True  | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | True  | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | True  | False |
      | Watchlist Manager->Business Areas                                        | True  | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | True  | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | True  | False |
      | Watchlist Manager->Processing                                            | True  | True  |
      | Watchlist Manager->Processing->Batch Processing                          | True  | False |
      | Watchlist Manager->Processing->Business Area processing                  | True  | False |
      | Watchlist Manager->Processing->WLM Validation                            | True  | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | True  | False |
      | Watchlist Manager->Match Exclusion                                       | True  | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | True  | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | True  | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | True  | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | True  | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | True  | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | True  | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | True  | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | True  | False |
      | Watchlist Manager->Test Message                                          | True  | False |
      | Services Manager                                                         | True  | True  |
      | Services Manager->Services Configuration                                 | True  | False |
      | Services Manager->Import Configuration                                   | True  | False |
      | Services Manager->Export Configuration                                   | True  | False |
      | Services Manager->Reload Configuration                                   | True  | False |
      | Services Manager->Send Test Message                                      | True  | False |
      | Services Manager->Error Log                                              | True  | False |
      | Services Manager->Operations                                             | True  | True  |
      | Services Manager->Operations->Monitoring Configuration                   | True  | False |
      | Services Manager->Operations->Monitoring                                 | True  | False |
      | Services Manager->Acquisition Progress                                   | True  | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | True  | False |
      | Command And Control->Export Configuration                                | True  | False |
      | Command And Control->Import Configuration                                | True  | False |
      | Command And Control->Reload Configuration                                | True  | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | True  | True  |
      | Compliance Simulation->WLM Simulation                                    | True  | False |

  Scenario: A test for asserting that the ComplianceAudit can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "ComplianceAudit"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | False | True  |
      | My Work->My Alerts->My Active Alerts                                     | False | False |
      | My Work->Get Next TF Alert                                               | False | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | False | True  |
      | My Work->My Cases->My Active Cases                                       | False | False |
      | My Work->My Cases->Create Case                                           | False | False |
      | My Work->My Minor Groups                                                 | False | True  |
      | My Work->My Minor Groups->My Minor Groups                                | False | False |
      | My Work->My Minor Groups->Create Minor Group                             | False | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | True  | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | False | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the QATeam can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "QATeam"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | True  | True  |
      | My Work->My Cases->My Active Cases                                       | True  | False |
      | My Work->My Cases->Create Case                                           | True  | False |
      | My Work->My Minor Groups                                                 | True  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | True  | False |
      | My Work->My Minor Groups->Create Minor Group                             | True  | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | False | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | False | True  |
      | Dashboards->Customer Risk Dashboard                                      | False | False |
      | Dashboards->Alerts Dashboard                                             | False | False |
      | Dashboards->Cases Dashboard                                              | False | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | False | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | False | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | True  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | False | False |
      | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the CCManager can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "CCManager"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | False | False |
      | My Work->My Cases                                                        | True  | True  |
      | My Work->My Cases->My Active Cases                                       | True  | False |
      | My Work->My Cases->Create Case                                           | True  | False |
      | My Work->My Minor Groups                                                 | True  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | True  | False |
      | My Work->My Minor Groups->Create Minor Group                             | True  | False |
      | My Work->My Delegated Tasks                                              | True  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | True  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | True  | False |
      | My Work->My Delegated Tasks->Overdue                                     | True  | False |
      | My Work->My Tasks                                                        | True  | True  |
      | My Work->My Tasks->Daily View                                            | True  | False |
      | My Work->My Tasks->Weekly View                                           | True  | False |
      | My Work->My Tasks->Overdue                                               | True  | False |
      | My Work->My Notifications                                                | True  | True  |
      | My Work->My Notifications->Inbox                                         | True  | False |
      | My Work->My Notifications->Sent Items                                    | True  | False |
      | My Work->My Notifications->Deleted Items                                 | False | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | False | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | False | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | False | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | False | False |
      | Administration                                                           | False | True  |
      | Administration->Authentication                                           | False | True  |
      | Administration->Authentication->Users                                    | False | False |
      | Administration->Authentication->Groups                                   | False | False |
      | Administration->Quality Assurance Parameters                             | False | False |
      | Administration->User Monitoring                                          | False | True  |
      | Administration->User Monitoring->User Trace Results                      | False | False |
      | Administration->Authorisation                                            | False | True  |
      | Administration->Authorisation->Roles                                     | False | False |
      | Administration->Authorisation->Permission Editor                         | False | False |
      | Administration->Authorisation->Domains                                   | False | False |
      | Administration->Authorisation->Organizational Units                      | False | False |
      | Administration->Auditing                                                 | False | True  |
      | Administration->Auditing->Audit Log Search                               | False | False |
      | Administration->Auditing->Audit Configuration                            | False | False |
      | Administration->Auditing->User Summary                                   | False | False |
      | Administration->Security                                                 | False | True  |
      | Administration->Security->Security Classifications                       | False | False |
      | Administration->Security->Authentication Control                         | False | False |
      | Administration->Session Management                                       | False | True  |
      | Administration->Session Management->Active Sessions                      | False | False |
      | Administration->Session Management->Session Parameters                   | False | False |
      | Administration->Scheduler                                                | False | True  |
      | Administration->Scheduler->Job Schedules                                 | False | False |
      | Administration->Connectivity                                             | False | True  |
      | Administration->Connectivity->Dynamic DataSources                        | False | False |
      | Administration->Connectivity->DataSource Parameters                      | False | False |
      | Administration->Connectivity->External Connectors                        | False | False |
      | Administration->Maintenance                                              | False | True  |
      | Administration->Maintenance->Account Statuses                            | False | False |
      | Administration->Maintenance->Product Source Types                        | False | False |
      | Administration->Maintenance->Branches                                    | False | False |
      | Administration->Maintenance->Countries                                   | False | False |
      | Administration->Maintenance->Currencies                                  | False | False |
      | Administration->Maintenance->Customer Statuses                           | False | False |
      | Administration->Maintenance->Customer Types                              | False | False |
      | Administration->Maintenance->Lookup List                                 | False | False |
      | Administration->Maintenance->Lookup Range List                           | False | False |
      | Administration->Maintenance->Transaction Types                           | False | False |
      | Administration->System                                                   | False | True  |
      | Administration->System->Installed Modules                                | False | False |
      | Administration->System->System Parameters                                | False | False |
      | Administration->System->Licencing                                        | False | False |
      | Administration->Config Management                                        | False | True  |
      | Administration->Config Management->Menu Editor                           | False | False |
      | Administration->Config Management->Import Configuration                  | False | False |
      | Administration->Config Management->Export Configuration                  | False | False |
      | Administration->Operations                                               | False | True  |
      | Administration->Operations->Lock Manager                                 | False | False |
      | Administration->Operations->System Metrics                               | False | False |
      | Administration->Operations->Server States                                | False | False |
      | Administration->Operations->User Activity Traces                         | False | False |
      | Administration->Operations->Tracing Parameters                           | False | False |
      | Administration->Operations->Database Release History                     | False | False |
      | Administration->Operations->Login Notices                                | False | False |
      | Administration->Batch Process Monitor                                    | False | False |
      | Administration->Queuing and Routing                                      | False | True  |
      | Administration->Queuing and Routing->Manage Queues                       | False | False |
      | Administration->Queuing and Routing->Manage My Queues                    | False | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | False | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | False | False |
      | Administration->Queuing and Routing->Manage Expressions                  | False | False |
      | Administration->Queuing and Routing->Import Configuration                | False | False |
      | Administration->Queuing and Routing->Export Configuration                | False | False |
      | Administration->Queuing and Routing->Reload Configuration                | False | False |
      | Watchlist Manager                                                        | True  | True  |
      | Watchlist Manager->Lists                                                 | False | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | False | False |
      | Watchlist Manager->Lists->Worldcheck                                     | False | False |
      | Watchlist Manager->Administration                                        | False | True  |
      | Watchlist Manager->Administration->Model Repository                      | False | False |
      | Watchlist Manager->Administration->Data Source Manager                   | False | False |
      | Watchlist Manager->Administration->Data Source Checks                    | False | False |
      | Watchlist Manager->Administration->Data Labels                           | False | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | False | False |
      | Watchlist Manager->Administration->Export WLM config                     | False | False |
      | Watchlist Manager->Administration->Import WLM config                     | False | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | False | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | False | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | False | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | False | False |
      | Watchlist Manager->Administration->Text Normalization Test               | False | False |
      | Watchlist Manager->Administration->Normalization Manager                 | False | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | False | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | False | False |
      | Watchlist Manager->Business Areas                                        | False | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | False | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | False | False |
      | Watchlist Manager->Processing                                            | False | True  |
      | Watchlist Manager->Processing->Batch Processing                          | False | False |
      | Watchlist Manager->Processing->Business Area processing                  | False | False |
      | Watchlist Manager->Processing->WLM Validation                            | False | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | False | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | False | False |
      | Watchlist Manager->Match Exclusion                                       | False | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | False | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | False | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | False | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | False | False |
      | Watchlist Manager->Ad hoc Lookup                                         | True  | False |
      | Watchlist Manager->Email Admin Table                                     | False | False |
      | Watchlist Manager->Test Message                                          | False | False |
      | Services Manager                                                         | False | True  |
      | Services Manager->Services Configuration                                 | False | False |
      | Services Manager->Import Configuration                                   | False | False |
      | Services Manager->Export Configuration                                   | False | False |
      | Services Manager->Reload Configuration                                   | False | False |
      | Services Manager->Send Test Message                                      | False | False |
      | Services Manager->Error Log                                              | False | False |
      | Services Manager->Operations                                             | False | True  |
      | Services Manager->Operations->Monitoring Configuration                   | False | False |
      | Services Manager->Operations->Monitoring                                 | False | False |
      | Services Manager->Acquisition Progress                                   | False | False |
      | Command And Control                                                      | True  | True  |
      | Command And Control->Configuration                                       | False | False |
      | Command And Control->Export Configuration                                | False | False |
      | Command And Control->Import Configuration                                | False | False |
      | Command And Control->Reload Configuration                                | False | False |
      | Command And Control->Report Builder                                      | True  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |
