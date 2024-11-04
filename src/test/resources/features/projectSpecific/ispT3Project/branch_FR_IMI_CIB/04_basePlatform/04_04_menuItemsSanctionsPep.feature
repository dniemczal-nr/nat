#mvn clean verify -Dtags="@T3_04_04" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@T3BasePlatform
@ISPT3_branch_FR_IMI_CIB_04_basePlatform
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_04_04

Feature: 04 Base platform - 04 - Menu item accessibility for Sanction and PEP

  Scenario: A test for asserting that the admin can access all of the screens
    When I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | True  | True  |
      | My Work->Home                                                            | True  | False |
      | My Work->My Alerts                                                       | True  | True  |
      | My Work->My Alerts->My Active Alerts                                     | True  | False |
      | My Work->Get Next TF Alert                                               | True  | False |
      | My Work->Get Next SP Alert                                               | True  | False |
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
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | True  | True  |
      | Group Work->All Alerts                                                   | True  | False |
      | Group Work->Alerting Subjects                                            | True  | False |
      | Group Work->All Cases                                                    | True  | False |
      | Group Work->All Minor Groups                                             | True  | False |
      | Group Work->Transaction Worklist                                         | True  | False |
      | Group Work->All Screening Batches                                        | True  | False |
      | Back Office                                                              | True  | True  |
      | Back Office->Subjects                                                    | True  | True  |
      | Back Office->Subjects->Customers                                         | True  | False |
      | Back Office->Subjects->Associated Parties                                | True  | False |
      | Back Office->Accounts                                                    | True  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | True  | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | True  | True  |
      | Administration->Authentication                                           | True  | True  |
      | Administration->Authentication->Users                                    | True  | False |
      | Administration->Authentication->Groups                                   | True  | False |
      | Administration->Quality Assurance Parameters                             | True  | False |
      | Administration->User Monitoring                                          | True  | True  |
      | Administration->User Monitoring->User Trace Results                      | True  | False |
      | Administration->Authorisation                                            | True  | True  |
      | Administration->Authorisation->Roles                                     | True  | False |
      | Administration->Authorisation->Permission Editor                         | True  | False |
      | Administration->Authorisation->Domains                                   | True  | False |
      | Administration->Authorisation->Organizational Units                      | True  | False |
      | Administration->Auditing                                                 | True  | True  |
      | Administration->Auditing->Audit Log Search                               | True  | False |
      | Administration->Auditing->Audit Configuration                            | True  | False |
      | Administration->Auditing->User Summary                                   | True  | False |
      | Administration->Security                                                 | True  | True  |
      | Administration->Security->Security Classifications                       | True  | False |
      | Administration->Security->Authentication Control                         | True  | False |
      | Administration->Session Management                                       | True  | True  |
      | Administration->Session Management->Active Sessions                      | True  | False |
      | Administration->Session Management->Session Parameters                   | True  | False |
      | Administration->Scheduler                                                | True  | True  |
      | Administration->Scheduler->Job Schedules                                 | True  | False |
      | Administration->Connectivity                                             | True  | True  |
      | Administration->Connectivity->Dynamic DataSources                        | True  | False |
      | Administration->Connectivity->DataSource Parameters                      | True  | False |
      | Administration->Connectivity->External Connectors                        | True  | False |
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
      | Administration->System                                                   | True  | True  |
      | Administration->System->Installed Modules                                | True  | False |
      | Administration->System->System Parameters                                | True  | False |
      | Administration->System->Licencing                                        | True  | False |
      | Administration->Config Management                                        | True  | True  |
      | Administration->Config Management->Menu Editor                           | True  | False |
      | Administration->Config Management->Import Configuration                  | True  | False |
      | Administration->Config Management->Export Configuration                  | True  | False |
      | Administration->Operations                                               | True  | True  |
      | Administration->Operations->Lock Manager                                 | True  | False |
      | Administration->Operations->System Metrics                               | True  | False |
      | Administration->Operations->Server States                                | True  | False |
      | Administration->Operations->User Activity Traces                         | True  | False |
      | Administration->Operations->Tracing Parameters                           | True  | False |
      | Administration->Operations->Database Release History                     | True  | False |
      | Administration->Operations->Login Notices                                | True  | False |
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
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | True  | False |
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

  
  Scenario: A test for asserting that the NM L1 Analyst Maker can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_nm_l1_analyst_maker_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  
  Scenario: A test for asserting that the NM L1 Local Analyst Maker can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_nm_l1_local_a_maker_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  
  Scenario: A test for asserting that the NM L1 Analyst Checker can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_nm_l1_analyst_checker_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  
  Scenario: A test for asserting that the NM L1 Local Analyst Checker can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_nm_l1_local_a_checker_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  
  Scenario: A test for asserting that the NM L1 Supervisor can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_nm_l1_supervisor_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the NM L1 Local Supervisor can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0108684_nm_l1_local_supervisor_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  Scenario: A test for asserting that the NM L2 FIUAC HO can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_nm_l2_fiuac_ho_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
      | My Work->My Cases                                                        | TRUE  | True  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | False |
      | My Work->My Cases->Create Case                                           | TRUE  | False |
      | My Work->My Minor Groups                                                 | TRUE  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | False |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | TRUE  | False |
      | Group Work->All Minor Groups                                             | TRUE  | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | TRUE  | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  Scenario: A test for asserting that the NM L2 AML Officer can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0108684_nm_l2_aml_officer_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
      | My Work->My Cases                                                        | TRUE  | True  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | False |
      | My Work->My Cases->Create Case                                           | TRUE  | False |
      | My Work->My Minor Groups                                                 | TRUE  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | False |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | TRUE  | False |
      | Group Work->All Minor Groups                                             | TRUE  | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE   | False |
      | Dashboards->Cases Dashboard                                              | TRUE  | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | True  | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | True  | True  |
      | Administration->Queuing and Routing->Manage Queues                       | True  | False |
      | Administration->Queuing and Routing->Manage My Queues                    | True  | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | True  | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | True  | False |
      | Administration->Queuing and Routing->Manage Expressions                  | True  | False |
      | Administration->Queuing and Routing->Import Configuration                | True  | False |
      | Administration->Queuing and Routing->Export Configuration                | True  | False |
      | Administration->Queuing and Routing->Reload Configuration                | True  | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | True  | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | True  | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | True  | True  |
      | Watchlist Manager->Processing->Batch Processing                          | True  | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  Scenario: A test for asserting that the NM L3 AML Officer can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_nm_l3_aml_officer_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
      | My Work->My Cases                                                        | TRUE  | True  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | False |
      | My Work->My Cases->Create Case                                           | TRUE  | False |
      | My Work->My Minor Groups                                                 | TRUE  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | False |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | TRUE  | False |
      | Group Work->All Minor Groups                                             | TRUE  | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | TRUE  | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | TRUE  | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | TRUE  | True  |
      | Administration->Queuing and Routing->Manage Queues                       | TRUE  | False |
      | Administration->Queuing and Routing->Manage My Queues                    | TRUE  | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | TRUE  | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | TRUE  | False |
      | Administration->Queuing and Routing->Manage Expressions                  | TRUE  | False |
      | Administration->Queuing and Routing->Import Configuration                | TRUE  | False |
      | Administration->Queuing and Routing->Export Configuration                | TRUE  | False |
      | Administration->Queuing and Routing->Reload Configuration                | TRUE  | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | TRUE  | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | TRUE  | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | TRUE  | True  |
      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | TRUE  | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | TRUE  | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  
  Scenario: A test for asserting that the NM Governance 2 can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "nm_governance_2"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | FALSE | True  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | FALSE | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | TRUE  | False |
      | Group Work->All Minor Groups                                             | TRUE  | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | TRUE  | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | TRUE  | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | TRUE  | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | TRUE  | True  |
      | Administration->Maintenance->Account Statuses                            | TRUE  | False |
      | Administration->Maintenance->Product Source Types                        | TRUE  | False |
      | Administration->Maintenance->Branches                                    | TRUE  | False |
      | Administration->Maintenance->Countries                                   | TRUE  | False |
      | Administration->Maintenance->Currencies                                  | TRUE  | False |
      | Administration->Maintenance->Customer Statuses                           | TRUE  | False |
      | Administration->Maintenance->Customer Types                              | TRUE  | False |
      | Administration->Maintenance->Lookup List                                 | TRUE  | False |
      | Administration->Maintenance->Lookup Range List                           | TRUE  | False |
      | Administration->Maintenance->Transaction Types                           | TRUE  | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | TRUE  | True  |
      | Administration->Operations->Lock Manager                                 | TRUE  | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | TRUE  | False |
      | Administration->Queuing and Routing                                      | TRUE  | True  |
      | Administration->Queuing and Routing->Manage Queues                       | TRUE  | False |
      | Administration->Queuing and Routing->Manage My Queues                    | TRUE  | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | TRUE  | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | TRUE  | False |
      | Administration->Queuing and Routing->Manage Expressions                  | TRUE  | False |
      | Administration->Queuing and Routing->Import Configuration                | TRUE  | False |
      | Administration->Queuing and Routing->Export Configuration                | TRUE  | False |
      | Administration->Queuing and Routing->Reload Configuration                | TRUE  | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | TRUE  | True  |
      | Watchlist Manager->Administration->Model Repository                      | TRUE  | False |
      | Watchlist Manager->Administration->Data Source Manager                   | TRUE  | False |
      | Watchlist Manager->Administration->Data Source Checks                    | TRUE  | False |
      | Watchlist Manager->Administration->Data Labels                           | TRUE  | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | TRUE  | False |
      | Watchlist Manager->Administration->Export WLM config                     | TRUE  | False |
      | Watchlist Manager->Administration->Import WLM config                     | TRUE  | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | TRUE  | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | TRUE  | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | TRUE  | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | TRUE  | False |
      | Watchlist Manager->Administration->Text Normalization Test               | TRUE  | False |
      | Watchlist Manager->Administration->Normalization Manager                 | TRUE  | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | TRUE  | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | TRUE  | False |
      | Watchlist Manager->Business Areas                                        | TRUE  | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | TRUE  | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | TRUE  | False |
      | Watchlist Manager->Processing                                            | TRUE  | True  |
      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | False |
      | Watchlist Manager->Processing->Business Area processing                  | TRUE  | False |
      | Watchlist Manager->Processing->WLM Validation                            | TRUE  | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | TRUE  | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | TRUE  | False |
      | Watchlist Manager->Match Exclusion                                       | TRUE  | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | TRUE  | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | TRUE  | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | TRUE  | False |
      | Watchlist Manager->Test Message                                          | TRUE  | False |
      | Services Manager                                                         | TRUE  | True  |
      | Services Manager->Services Configuration                                 | TRUE  | False |
      | Services Manager->Import Configuration                                   | TRUE  | False |
      | Services Manager->Export Configuration                                   | TRUE  | False |
      | Services Manager->Reload Configuration                                   | TRUE  | False |
      | Services Manager->Send Test Message                                      | TRUE  | False |
      | Services Manager->Error Log                                              | TRUE  | False |
      | Services Manager->Operations                                             | TRUE  | True  |
      | Services Manager->Operations->Monitoring Configuration                   | TRUE  | False |
      | Services Manager->Operations->Monitoring                                 | TRUE  | False |
      | Services Manager->Acquisition Progress                                   | TRUE  | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | TRUE  | False |
      | Command And Control->Export Configuration                                | TRUE  | False |
      | Command And Control->Import Configuration                                | TRUE  | False |
      | Command And Control->Reload Configuration                                | TRUE  | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | True  | True  |
      | Compliance Simulation->WLM Simulation                                    | True  | False |


  Scenario: A test for asserting that the AML Compliance Audit can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_aml_com_audit_group_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | FALSE | True  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | FALSE | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | TRUE  | False |
      | Group Work->All Minor Groups                                             | TRUE  | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | TRUE  | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  Scenario: A test for asserting that the NM QA Team can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_nm_qa_team_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
      | My Work->My Cases                                                        | TRUE  | True  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | TRUE  | True  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | False |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | False |
      | My Work->My Delegated Tasks                                              | TRUE  | True  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | False |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | False |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | False |
      | My Work->My Tasks                                                        | TRUE  | True  |
      | My Work->My Tasks->Daily View                                            | TRUE  | False |
      | My Work->My Tasks->Weekly View                                           | TRUE  | False |
      | My Work->My Tasks->Overdue                                               | TRUE  | False |
      | My Work->My Notifications                                                | TRUE  | True  |
      | My Work->My Notifications->Inbox                                         | TRUE  | False |
      | My Work->My Notifications->Sent Items                                    | TRUE  | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | TRUE  | False |
      | Group Work->All Minor Groups                                             | TRUE  | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | TRUE  | False |
      | Back Office->Accounts                                                    | TRUE  | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | TRUE  | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  Scenario: A test for asserting that the NM Exclusion Approver can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_nm_exclusion_approver_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | FALSE | True  |
      | My Work->Home                                                            | FALSE | False |
      | My Work->My Alerts                                                       | FALSE | True  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | FALSE | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | FALSE | True  |
      | My Work->My Delegated Tasks->Daily View                                  | FALSE | False |
      | My Work->My Delegated Tasks->Weekly View                                 | FALSE | False |
      | My Work->My Delegated Tasks->Overdue                                     | FALSE | False |
      | My Work->My Tasks                                                        | FALSE | True  |
      | My Work->My Tasks->Daily View                                            | FALSE | False |
      | My Work->My Tasks->Weekly View                                           | FALSE | False |
      | My Work->My Tasks->Overdue                                               | FALSE | False |
      | My Work->My Notifications                                                | FALSE | True  |
      | My Work->My Notifications->Inbox                                         | FALSE | False |
      | My Work->My Notifications->Sent Items                                    | FALSE | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | FALSE | True  |
      | Group Work->All Alerts                                                   | FALSE | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | FALSE | True  |
      | Back Office->Subjects                                                    | FALSE | True  |
      | Back Office->Subjects->Customers                                         | FALSE | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Accounts                                                    | FALSE | False |
      | Dashboards                                                               | FALSE | True  |
      | Dashboards->Customer Risk Dashboard                                      | FALSE | False |
      | Dashboards->Alerts Dashboard                                             | FALSE | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | FALSE | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | FALSE | True  |
      | Watchlist Manager->Lists                                                 | FALSE | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | False |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | FALSE | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | FALSE | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the WLM Global Watchlist Write Access Group (HUB SPECIFIC) can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_wlm_global_watchlists_write_access_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | FALSE | True  |
      | My Work->Home                                                            | FALSE | False |
      | My Work->My Alerts                                                       | FALSE | True  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | FALSE | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | FALSE | True  |
      | My Work->My Delegated Tasks->Daily View                                  | FALSE | False |
      | My Work->My Delegated Tasks->Weekly View                                 | FALSE | False |
      | My Work->My Delegated Tasks->Overdue                                     | FALSE | False |
      | My Work->My Tasks                                                        | FALSE | True  |
      | My Work->My Tasks->Daily View                                            | FALSE | False |
      | My Work->My Tasks->Weekly View                                           | FALSE | False |
      | My Work->My Tasks->Overdue                                               | FALSE | False |
      | My Work->My Notifications                                                | FALSE | True  |
      | My Work->My Notifications->Inbox                                         | FALSE | False |
      | My Work->My Notifications->Sent Items                                    | FALSE | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | FALSE | True  |
      | Group Work->All Alerts                                                   | FALSE | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | FALSE | True  |
      | Back Office->Subjects                                                    | FALSE | True  |
      | Back Office->Subjects->Customers                                         | FALSE | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Accounts                                                    | FALSE | False |
      | Dashboards                                                               | FALSE | True  |
      | Dashboards->Customer Risk Dashboard                                      | FALSE | False |
      | Dashboards->Alerts Dashboard                                             | FALSE | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | FALSE | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | TRUE  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | TRUE  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | TRUE  | False |
      | Watchlist Manager->Lists->DowJonesPFA                                    | TRUE  | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | FALSE | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | FALSE | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the WLM Global Watchlist Read Access Group (HUB SPECIFIC) can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_wlm_global_watchlists_read_access_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | FALSE | True  |
      | My Work->Home                                                            | FALSE | False |
      | My Work->My Alerts                                                       | FALSE | True  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | FALSE | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | FALSE | True  |
      | My Work->My Delegated Tasks->Daily View                                  | FALSE | False |
      | My Work->My Delegated Tasks->Weekly View                                 | FALSE | False |
      | My Work->My Delegated Tasks->Overdue                                     | FALSE | False |
      | My Work->My Tasks                                                        | FALSE | True  |
      | My Work->My Tasks->Daily View                                            | FALSE | False |
      | My Work->My Tasks->Weekly View                                           | FALSE | False |
      | My Work->My Tasks->Overdue                                               | FALSE | False |
      | My Work->My Notifications                                                | FALSE | True  |
      | My Work->My Notifications->Inbox                                         | FALSE | False |
      | My Work->My Notifications->Sent Items                                    | FALSE | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | FALSE | True  |
      | Group Work->All Alerts                                                   | FALSE | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | FALSE | True  |
      | Back Office->Subjects                                                    | FALSE | True  |
      | Back Office->Subjects->Customers                                         | FALSE | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Accounts                                                    | FALSE | False |
      | Dashboards                                                               | FALSE | True  |
      | Dashboards->Customer Risk Dashboard                                      | FALSE | False |
      | Dashboards->Alerts Dashboard                                             | FALSE | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | FALSE | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | TRUE  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | TRUE  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | TRUE  | False |
      | Watchlist Manager->Lists->DowJonesPFA                                    | TRUE  | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | FALSE | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | FALSE | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the WLM Global Watchlist Write Access Group (GLOBAL) can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "wlm_global_watchlists_write_access_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | FALSE | True  |
      | My Work->Home                                                            | FALSE | False |
      | My Work->My Alerts                                                       | FALSE | True  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | FALSE | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | FALSE | True  |
      | My Work->My Delegated Tasks->Daily View                                  | FALSE | False |
      | My Work->My Delegated Tasks->Weekly View                                 | FALSE | False |
      | My Work->My Delegated Tasks->Overdue                                     | FALSE | False |
      | My Work->My Tasks                                                        | FALSE | True  |
      | My Work->My Tasks->Daily View                                            | FALSE | False |
      | My Work->My Tasks->Weekly View                                           | FALSE | False |
      | My Work->My Tasks->Overdue                                               | FALSE | False |
      | My Work->My Notifications                                                | FALSE | True  |
      | My Work->My Notifications->Inbox                                         | FALSE | False |
      | My Work->My Notifications->Sent Items                                    | FALSE | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | FALSE | True  |
      | Group Work->All Alerts                                                   | FALSE | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | FALSE | True  |
      | Back Office->Subjects                                                    | FALSE | True  |
      | Back Office->Subjects->Customers                                         | FALSE | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Accounts                                                    | FALSE | False |
      | Dashboards                                                               | FALSE | True  |
      | Dashboards->Customer Risk Dashboard                                      | FALSE | False |
      | Dashboards->Alerts Dashboard                                             | FALSE | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | FALSE | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | TRUE  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | TRUE  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | TRUE  | False |
      | Watchlist Manager->Lists->DowJonesPFA                                    | TRUE  | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | FALSE | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | FALSE | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  Scenario: A test for asserting that the WLM Global Watchlist Read Access Group (GLOBAL) can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "wlm_global_watchlists_read_access_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | FALSE | True  |
      | My Work->Home                                                            | FALSE | False |
      | My Work->My Alerts                                                       | FALSE | True  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | False |
      | My Work->Get Next TF Alert                                               | FALSE | False |
      | My Work->Get Next SP Alert                                               | FALSE | False |
      | My Work->My Cases                                                        | FALSE | True  |
      | My Work->My Cases->My Active Cases                                       | FALSE | False |
      | My Work->My Cases->Create Case                                           | FALSE | False |
      | My Work->My Minor Groups                                                 | FALSE | True  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | False |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | False |
      | My Work->My Delegated Tasks                                              | FALSE | True  |
      | My Work->My Delegated Tasks->Daily View                                  | FALSE | False |
      | My Work->My Delegated Tasks->Weekly View                                 | FALSE | False |
      | My Work->My Delegated Tasks->Overdue                                     | FALSE | False |
      | My Work->My Tasks                                                        | FALSE | True  |
      | My Work->My Tasks->Daily View                                            | FALSE | False |
      | My Work->My Tasks->Weekly View                                           | FALSE | False |
      | My Work->My Tasks->Overdue                                               | FALSE | False |
      | My Work->My Notifications                                                | FALSE | True  |
      | My Work->My Notifications->Inbox                                         | FALSE | False |
      | My Work->My Notifications->Sent Items                                    | FALSE | False |
      | My Work->My Notifications->Deleted Items                                 | FALSE | False |
      | Group Work                                                               | FALSE | True  |
      | Group Work->All Alerts                                                   | FALSE | False |
      | Group Work->Alerting Subjects                                            | FALSE | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | FALSE | True  |
      | Back Office->Subjects                                                    | FALSE | True  |
      | Back Office->Subjects->Customers                                         | FALSE | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Accounts                                                    | FALSE | False |
      | Dashboards                                                               | FALSE | True  |
      | Dashboards->Customer Risk Dashboard                                      | FALSE | False |
      | Dashboards->Alerts Dashboard                                             | FALSE | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | FALSE | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Quality Assurance Parameters                             | FALSE | False |
      | Administration->User Monitoring                                          | FALSE | True  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | False |
      | Administration->Authorisation                                            | FALSE | True  |
      | Administration->Authorisation->Roles                                     | FALSE | False |
      | Administration->Authorisation->Permission Editor                         | FALSE | False |
      | Administration->Authorisation->Domains                                   | FALSE | False |
      | Administration->Authorisation->Organizational Units                      | FALSE | False |
      | Administration->Auditing                                                 | FALSE | True  |
      | Administration->Auditing->Audit Log Search                               | FALSE | False |
      | Administration->Auditing->Audit Configuration                            | FALSE | False |
      | Administration->Auditing->User Summary                                   | FALSE | False |
      | Administration->Security                                                 | FALSE | True  |
      | Administration->Security->Security Classifications                       | FALSE | False |
      | Administration->Security->Authentication Control                         | FALSE | False |
      | Administration->Session Management                                       | FALSE | True  |
      | Administration->Session Management->Active Sessions                      | FALSE | False |
      | Administration->Session Management->Session Parameters                   | FALSE | False |
      | Administration->Scheduler                                                | FALSE | True  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | False |
      | Administration->Connectivity                                             | FALSE | True  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | False |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | False |
      | Administration->Connectivity->External Connectors                        | FALSE | False |
      | Administration->Maintenance                                              | FALSE | True  |
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | FALSE | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->System                                                   | FALSE | True  |
      | Administration->System->Installed Modules                                | FALSE | False |
      | Administration->System->System Parameters                                | FALSE | False |
      | Administration->System->Licencing                                        | FALSE | False |
      | Administration->Config Management                                        | FALSE | True  |
      | Administration->Config Management->Menu Editor                           | FALSE | False |
      | Administration->Config Management->Import Configuration                  | FALSE | False |
      | Administration->Config Management->Export Configuration                  | FALSE | False |
      | Administration->Operations                                               | FALSE | True  |
      | Administration->Operations->Lock Manager                                 | FALSE | False |
      | Administration->Operations->System Metrics                               | FALSE | False |
      | Administration->Operations->Server States                                | FALSE | False |
      | Administration->Operations->User Activity Traces                         | FALSE | False |
      | Administration->Operations->Tracing Parameters                           | FALSE | False |
      | Administration->Operations->Database Release History                     | FALSE | False |
      | Administration->Operations->Login Notices                                | FALSE | False |
      | Administration->Batch Process Monitor                                    | FALSE | False |
      | Administration->Queuing and Routing                                      | FALSE | True  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | False |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | False |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | False |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | False |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | False |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | False |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | False |
      | Watchlist Manager                                                        | TRUE  | True  |
      | Watchlist Manager->Lists                                                 | TRUE  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | TRUE  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | TRUE  | False |
      | Watchlist Manager->Lists->DowJonesPFA                                    | TRUE  | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | False |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | False |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | False |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | False |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | True  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | False |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | False |
      | Watchlist Manager->Match Exclusion                                       | FALSE | True  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | False |
      | Watchlist Manager->Ad hoc Lookup                                         | FALSE | False |
      | Watchlist Manager->Email Admin Table                                     | FALSE | False |
      | Watchlist Manager->Test Message                                          | FALSE | False |
      | Services Manager                                                         | FALSE | True  |
      | Services Manager->Services Configuration                                 | FALSE | False |
      | Services Manager->Import Configuration                                   | FALSE | False |
      | Services Manager->Export Configuration                                   | FALSE | False |
      | Services Manager->Reload Configuration                                   | FALSE | False |
      | Services Manager->Send Test Message                                      | FALSE | False |
      | Services Manager->Error Log                                              | FALSE | False |
      | Services Manager->Operations                                             | FALSE | True  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | False |
      | Services Manager->Operations->Monitoring                                 | FALSE | False |
      | Services Manager->Acquisition Progress                                   | FALSE | False |
      | Command And Control                                                      | FALSE | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |
    
