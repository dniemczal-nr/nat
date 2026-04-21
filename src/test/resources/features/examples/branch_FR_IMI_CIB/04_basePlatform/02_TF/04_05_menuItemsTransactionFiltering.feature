#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF_05 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF_05
Feature: 04 Base platform - 05 - Menu item accessibility for Transaction filtering [IMI CIB && IN Sanction Hub]

  Scenario: A test for asserting that the TF L1 Analyst Maker can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_l1_analyst_maker_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | FALSE | TRUE  |
      | My Work->My Cases->My Active Cases                                       | FALSE | FALSE |
      | My Work->My Cases->Create Case                                           | FALSE | FALSE |
      | My Work->My Minor Groups                                                 | FALSE | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | FALSE | FALSE |
      | Group Work->All Minor Groups                                             | FALSE | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | FALSE | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | FALSE | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | FALSE | TRUE  |
      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF L1 Analyst Checker can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_l1_analyst_checker_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | FALSE | TRUE  |
      | My Work->My Cases->My Active Cases                                       | FALSE | FALSE |
      | My Work->My Cases->Create Case                                           | FALSE | FALSE |
      | My Work->My Minor Groups                                                 | FALSE | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | FALSE | FALSE |
      | Group Work->All Minor Groups                                             | FALSE | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | FALSE | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | FALSE | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | FALSE | TRUE  |
      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF L1 Supervisor can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_l1_supervisor_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | FALSE | TRUE  |
      | My Work->My Cases->My Active Cases                                       | FALSE | FALSE |
      | My Work->My Cases->Create Case                                           | FALSE | FALSE |
      | My Work->My Minor Groups                                                 | FALSE | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | FALSE | FALSE |
      | Group Work->All Minor Groups                                             | FALSE | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | FALSE | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | TRUE  | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | TRUE  | TRUE  |
      | Administration->Operations->Lock Manager                                 | TRUE  | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF L2 FIUAC HO Maker can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_l2_fiuac_ho_maker_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | TRUE  | TRUE  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
      | My Work->My Cases->Create Case                                           | TRUE  | FALSE |
      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | TRUE  | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | TRUE  | TRUE  |
      | Administration->Operations->Lock Manager                                 | TRUE  | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF L2 FIUAC HO Checker can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_l2_fiuac_ho_checker_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | TRUE  | TRUE  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
      | My Work->My Cases->Create Case                                           | TRUE  | FALSE |
      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | TRUE  | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | TRUE  | TRUE  |
      | Administration->Operations->Lock Manager                                 | TRUE  | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

#  Scenario: A test for asserting that the TF L2 Local Analyst Maker can access all of the required menu items
#    When I open NetReveal Environment
#    # IGNORE THIS TEST
#    When I log into NetReveal as "0100871_tf_l2_local_analyst_maker_1"
#    And I am on Main Menu
#    And I fetch and store all of the menu items available
#    Then I compare the actual menu items with expected
#    #    | path to menu item | is path expected | is submenu |
#      | My Work                                                                  | TRUE  | TRUE  |
#      | My Work->Home                                                            | TRUE  | FALSE |
#      | My Work->My Alerts                                                       | TRUE  | TRUE  |
#      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
#      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
#      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
#      | My Work->My Cases                                                        | TRUE  | TRUE  |
#      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
#      | My Work->My Cases->Create Case                                           | TRUE  | FALSE |
#      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
#      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
#      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
#      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
#      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
#      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
#      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
#      | My Work->My Tasks                                                        | TRUE  | TRUE  |
#      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
#      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
#      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
#      | My Work->My Notifications                                                | TRUE  | TRUE  |
#      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
#      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
#      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
#      | Group Work                                                               | TRUE  | TRUE  |
#      | Group Work->All Alerts                                                   | TRUE  | FALSE |
#      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
#      | Group Work->All Cases                                                    | TRUE  | FALSE |
#      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
#      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
#      | Group Work->All Screening Batches                                        | FALSE | FALSE |
#      | Back Office                                                              | TRUE  | TRUE  |
#      | Back Office->Subjects                                                    | TRUE  | TRUE  |
#      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
#      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
#      | Back Office->Accounts                                                    | TRUE  | FALSE |
#      | Dashboards                                                               | TRUE  | TRUE  |
#      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
#      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
#      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
#      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
#      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
#      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
#      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
#      | Administration                                                           | FALSE | TRUE  |
#      | Administration->Authentication                                           | FALSE | TRUE  |
#      | Administration->Authentication->Users                                    | FALSE | FALSE |
#      | Administration->Authentication->Groups                                   | FALSE | FALSE |
#      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
#      | Administration->User Monitoring                                          | FALSE | TRUE  |
#      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
#      | Administration->Authorisation                                            | FALSE | TRUE  |
#      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
#      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
#      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
#      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
#      | Administration->Auditing                                                 | FALSE | TRUE  |
#      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
#      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
#      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
#      | Administration->Security                                                 | FALSE | TRUE  |
#      | Administration->Security->Security Classifications                       | FALSE | FALSE |
#      | Administration->Security->Authentication Control                         | FALSE | FALSE |
#      | Administration->Session Management                                       | FALSE | TRUE  |
#      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
#      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
#      | Administration->Scheduler                                                | FALSE | TRUE  |
#      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
#      | Administration->Connectivity                                             | FALSE | TRUE  |
#      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
#      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
#      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
#      | Administration->Maintenance                                              | FALSE | TRUE  |
#      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
#      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
#      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
#      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
#      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
#      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
#      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
#      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
#      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
#      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
#      | Administration->System                                                   | FALSE | TRUE  |
#      | Administration->System->Installed Modules                                | FALSE | FALSE |
#      | Administration->System->System Parameters                                | FALSE | FALSE |
#      | Administration->System->Licencing                                        | FALSE | FALSE |
#      | Administration->Config Management                                        | FALSE | TRUE  |
#      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
#      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
#      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
#      | Administration->Operations                                               | FALSE | TRUE  |
#      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
#      | Administration->Operations->System Metrics                               | FALSE | FALSE |
#      | Administration->Operations->Server States                                | FALSE | FALSE |
#      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
#      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
#      | Administration->Operations->Database Release History                     | FALSE | FALSE |
#      | Administration->Operations->Login Notices                                | FALSE | FALSE |
#      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
#      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
#      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
#      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
#      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
#      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
#      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
#      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
#      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
#      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
#      | Watchlist Manager                                                        | TRUE  | TRUE  |
#      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
#      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
#      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
#      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
#      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
#      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
#      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
#      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
#      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
#      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
#      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
#      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
#      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
#      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
#      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
#      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
#      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
#      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
#      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
#      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
#      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
#      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
#      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
#      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
#      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
#      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
#      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
#      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
#      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
#      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
#      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
#      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
#      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
#      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
#      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
#      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
#      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
#      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
#      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
#      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
#      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
#      | Services Manager                                                         | FALSE | TRUE  |
#      | Services Manager->Services Configuration                                 | FALSE | FALSE |
#      | Services Manager->Import Configuration                                   | FALSE | FALSE |
#      | Services Manager->Export Configuration                                   | FALSE | FALSE |
#      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
#      | Services Manager->Send Test Message                                      | FALSE | FALSE |
#      | Services Manager->Error Log                                              | FALSE | FALSE |
#      | Services Manager->Operations                                             | FALSE | TRUE  |
#      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
#      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
#      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
#      | Command And Control                                                      | TRUE  | TRUE  |
#      | Command And Control->Configuration                                       | FALSE | FALSE |
#      | Command And Control->Export Configuration                                | FALSE | FALSE |
#      | Command And Control->Import Configuration                                | FALSE | FALSE |
#      | Command And Control->Reload Configuration                                | FALSE | FALSE |
#      | Command And Control->Report Builder                                      | TRUE  | FALSE |
#      | Compliance Simulation                                                    | FALSE | TRUE  |
#      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

#  Scenario: A test for asserting that the TF L2 Local AML Officer Checker can access all of the required menu items
#    When I open NetReveal Environment
#    # IGNORE THIS TEST
#    When I log into NetReveal as "0100871_tf_l2_local_aml_officer_checker_1"
#    And I am on Main Menu
#    And I fetch and store all of the menu items available
#    Then I compare the actual menu items with expected
#    #    | path to menu item | is path expected | is submenu |
#      | My Work                                                                  | TRUE  | TRUE  |
#      | My Work->Home                                                            | TRUE  | FALSE |
#      | My Work->My Alerts                                                       | TRUE  | TRUE  |
#      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
#      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
#      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
#      | My Work->My Cases                                                        | TRUE  | TRUE  |
#      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
#      | My Work->My Cases->Create Case                                           | TRUE  | FALSE |
#      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
#      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
#      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
#      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
#      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
#      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
#      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
#      | My Work->My Tasks                                                        | TRUE  | TRUE  |
#      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
#      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
#      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
#      | My Work->My Notifications                                                | TRUE  | TRUE  |
#      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
#      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
#      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
#      | Group Work                                                               | TRUE  | TRUE  |
#      | Group Work->All Alerts                                                   | TRUE  | FALSE |
#      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
#      | Group Work->All Cases                                                    | TRUE  | FALSE |
#      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
#      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
#      | Group Work->All Screening Batches                                        | FALSE | FALSE |
#      | Back Office                                                              | TRUE  | TRUE  |
#      | Back Office->Subjects                                                    | TRUE  | TRUE  |
#      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
#      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
#      | Back Office->Accounts                                                    | TRUE  | FALSE |
#      | Dashboards                                                               | TRUE  | TRUE  |
#      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
#      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
#      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
#      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
#      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
#      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
#      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
#      | Administration                                                           | TRUE  | TRUE  |
#      | Administration->Authentication                                           | FALSE | TRUE  |
#      | Administration->Authentication->Users                                    | FALSE | FALSE |
#      | Administration->Authentication->Groups                                   | FALSE | FALSE |
#      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
#      | Administration->User Monitoring                                          | FALSE | TRUE  |
#      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
#      | Administration->Authorisation                                            | FALSE | TRUE  |
#      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
#      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
#      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
#      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
#      | Administration->Auditing                                                 | FALSE | TRUE  |
#      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
#      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
#      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
#      | Administration->Security                                                 | FALSE | TRUE  |
#      | Administration->Security->Security Classifications                       | FALSE | FALSE |
#      | Administration->Security->Authentication Control                         | FALSE | FALSE |
#      | Administration->Session Management                                       | FALSE | TRUE  |
#      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
#      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
#      | Administration->Scheduler                                                | FALSE | TRUE  |
#      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
#      | Administration->Connectivity                                             | FALSE | TRUE  |
#      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
#      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
#      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
#      | Administration->Maintenance                                              | FALSE | TRUE  |
#      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
#      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
#      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
#      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
#      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
#      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
#      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
#      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
#      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
#      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
#      | Administration->System                                                   | FALSE | TRUE  |
#      | Administration->System->Installed Modules                                | FALSE | FALSE |
#      | Administration->System->System Parameters                                | FALSE | FALSE |
#      | Administration->System->Licencing                                        | FALSE | FALSE |
#      | Administration->Config Management                                        | FALSE | TRUE  |
#      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
#      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
#      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
#      | Administration->Operations                                               | FALSE | TRUE  |
#      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
#      | Administration->Operations->System Metrics                               | FALSE | FALSE |
#      | Administration->Operations->Server States                                | FALSE | FALSE |
#      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
#      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
#      | Administration->Operations->Database Release History                     | FALSE | FALSE |
#      | Administration->Operations->Login Notices                                | FALSE | FALSE |
#      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
#      | Administration->Queuing and Routing                                      | TRUE  | TRUE  |
#      | Administration->Queuing and Routing->Manage Queues                       | TRUE  | FALSE |
#      | Administration->Queuing and Routing->Manage My Queues                    | TRUE  | FALSE |
#      | Administration->Queuing and Routing->Manage Subscribers                  | TRUE  | FALSE |
#      | Administration->Queuing and Routing->Manage Workflow Rules               | TRUE  | FALSE |
#      | Administration->Queuing and Routing->Manage Expressions                  | TRUE  | FALSE |
#      | Administration->Queuing and Routing->Import Configuration                | TRUE  | FALSE |
#      | Administration->Queuing and Routing->Export Configuration                | TRUE  | FALSE |
#      | Administration->Queuing and Routing->Reload Configuration                | TRUE  | FALSE |
#      | Watchlist Manager                                                        | TRUE  | TRUE  |
#      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
#      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
#      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
#      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
#      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
#      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
#      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
#      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
#      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
#      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
#      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
#      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
#      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
#      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
#      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
#      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
#      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
#      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
#      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
#      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
#      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
#      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
#      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
#      | Watchlist Manager->Processing                                            | TRUE  | TRUE  |
#      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | FALSE |
#      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
#      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
#      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
#      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
#      | Watchlist Manager->Match Exclusion                                       | TRUE  | TRUE  |
#      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | TRUE  | FALSE |
#      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | TRUE  | FALSE |
#      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | TRUE  | FALSE |
#      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | TRUE  | FALSE |
#      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | TRUE  | FALSE |
#      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | TRUE  | FALSE |
#      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | TRUE  | FALSE |
#      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
#      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
#      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
#      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
#      | Services Manager                                                         | FALSE | TRUE  |
#      | Services Manager->Services Configuration                                 | FALSE | FALSE |
#      | Services Manager->Import Configuration                                   | FALSE | FALSE |
#      | Services Manager->Export Configuration                                   | FALSE | FALSE |
#      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
#      | Services Manager->Send Test Message                                      | FALSE | FALSE |
#      | Services Manager->Error Log                                              | FALSE | FALSE |
#      | Services Manager->Operations                                             | FALSE | TRUE  |
#      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
#      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
#      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
#      | Command And Control                                                      | TRUE  | TRUE  |
#      | Command And Control->Configuration                                       | FALSE | FALSE |
#      | Command And Control->Export Configuration                                | FALSE | FALSE |
#      | Command And Control->Import Configuration                                | FALSE | FALSE |
#      | Command And Control->Reload Configuration                                | FALSE | FALSE |
#      | Command And Control->Report Builder                                      | TRUE  | FALSE |
#      | Compliance Simulation                                                    | FALSE | TRUE  |
#      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF L1 Local AML Officer Maker can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_l1_local_aml_officer_maker_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | TRUE  | TRUE  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
      | My Work->My Cases->Create Case                                           | TRUE  | FALSE |
      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | TRUE  | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | TRUE  | TRUE  |
      | Administration->Operations->Lock Manager                                 | TRUE  | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF L1 Local AML Officer Checker can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_l1_local_aml_officer_checker_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | TRUE  | TRUE  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
      | My Work->My Cases->Create Case                                           | TRUE  | FALSE |
      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | FALSE | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | FALSE | TRUE  |
      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF L3 AML Function can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_l3_aml_function_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | TRUE  | TRUE  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
      | My Work->My Cases->Create Case                                           | TRUE  | FALSE |
      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | TRUE  | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | TRUE  | TRUE  |
      | Administration->Operations->Lock Manager                                 | TRUE  | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | TRUE  | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | TRUE  | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | TRUE  | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | TRUE  | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | TRUE  | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | TRUE  | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | TRUE  | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | TRUE  | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | TRUE  | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | TRUE  | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | TRUE  | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | TRUE  | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF First Level Control can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "tf_first_level_control_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | FALSE | TRUE  |
      | My Work->My Cases->My Active Cases                                       | FALSE | FALSE |
      | My Work->My Cases->Create Case                                           | FALSE | FALSE |
      | My Work->My Minor Groups                                                 | FALSE | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | FALSE | FALSE |
      | Group Work->All Minor Groups                                             | FALSE | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | FALSE | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | FALSE | TRUE  |
      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF Second Level Control can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "tf_second_level_control_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | TRUE  | TRUE  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
      | My Work->My Cases->Create Case                                           | TRUE  | FALSE |
      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | FALSE | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | FALSE | TRUE  |
      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF Third Level Control can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "tf_third_level_control_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | TRUE  | TRUE  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
      | My Work->My Cases->Create Case                                           | TRUE  | FALSE |
      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | FALSE | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | FALSE | TRUE  |
      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF Governance 2 can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "tf_governance_2"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | FALSE | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | FALSE |
      | My Work->Get Next TF Alert                                               | FALSE | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | FALSE | TRUE  |
      | My Work->My Cases->My Active Cases                                       | FALSE | FALSE |
      | My Work->My Cases->Create Case                                           | FALSE | FALSE |
      | My Work->My Minor Groups                                                 | FALSE | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | TRUE  | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | TRUE  | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | TRUE  | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | TRUE  | TRUE  |
      | Administration->Maintenance->Account Statuses                            | TRUE  | FALSE |
      | Administration->Maintenance->Product Source Types                        | TRUE  | FALSE |
      | Administration->Maintenance->Branches                                    | TRUE  | FALSE |
      | Administration->Maintenance->Countries                                   | TRUE  | FALSE |
      | Administration->Maintenance->Currencies                                  | TRUE  | FALSE |
      | Administration->Maintenance->Customer Statuses                           | TRUE  | FALSE |
      | Administration->Maintenance->Customer Types                              | TRUE  | FALSE |
      | Administration->Maintenance->Lookup List                                 | TRUE  | FALSE |
      | Administration->Maintenance->Lookup Range List                           | TRUE  | FALSE |
      | Administration->Maintenance->Transaction Types                           | TRUE  | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | TRUE  | TRUE  |
      | Administration->Operations->Lock Manager                                 | TRUE  | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | TRUE  | FALSE |
      | Administration->Queuing and Routing                                      | TRUE  | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | TRUE  | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | TRUE  | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | TRUE  | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | TRUE  | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | TRUE  | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | TRUE  | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | TRUE  | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | TRUE  | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | TRUE  | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | TRUE  | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | TRUE  | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | TRUE  | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | TRUE  | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | TRUE  | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | TRUE  | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | TRUE  | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | TRUE  | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | TRUE  | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | TRUE  | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | TRUE  | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | TRUE  | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | TRUE  | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | TRUE  | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | TRUE  | FALSE |
      | Watchlist Manager->Business Areas                                        | TRUE  | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | TRUE  | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | TRUE  | FALSE |
      | Watchlist Manager->Processing                                            | TRUE  | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | TRUE  | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | TRUE  | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | TRUE  | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion                                       | TRUE  | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | TRUE  | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | TRUE  | FALSE |
      | Watchlist Manager->Synonyms                                              | TRUE  | TRUE  |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | TRUE  | FALSE |
      | Watchlist Manager->Test Message                                          | TRUE  | FALSE |
      | Services Manager                                                         | TRUE  | TRUE  |
      | Services Manager->Services Configuration                                 | TRUE  | FALSE |
      | Services Manager->Import Configuration                                   | TRUE  | FALSE |
      | Services Manager->Export Configuration                                   | TRUE  | FALSE |
      | Services Manager->Reload Configuration                                   | TRUE  | FALSE |
      | Services Manager->Send Test Message                                      | TRUE  | FALSE |
      | Services Manager->Error Log                                              | TRUE  | FALSE |
      | Services Manager->Operations                                             | TRUE  | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | TRUE  | FALSE |
      | Services Manager->Operations->Monitoring                                 | TRUE  | FALSE |
      | Services Manager->Acquisition Progress                                   | TRUE  | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | TRUE  | FALSE |
      | Command And Control->Export Configuration                                | TRUE  | FALSE |
      | Command And Control->Import Configuration                                | TRUE  | FALSE |
      | Command And Control->Reload Configuration                                | TRUE  | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | TRUE  | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | TRUE  | FALSE |

  Scenario: A test for asserting that the TF Compliance Audit can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "tf_compliance_audit_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | FALSE | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | FALSE |
      | My Work->Get Next TF Alert                                               | FALSE | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | FALSE | TRUE  |
      | My Work->My Cases->My Active Cases                                       | FALSE | FALSE |
      | My Work->My Cases->Create Case                                           | FALSE | FALSE |
      | My Work->My Minor Groups                                                 | FALSE | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | TRUE  | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | FALSE | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | FALSE | TRUE  |
      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF Compliance Audit (Orgunit) can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_compliance_audit_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | FALSE | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | FALSE |
      | My Work->Get Next TF Alert                                               | FALSE | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | FALSE | TRUE  |
      | My Work->My Cases->My Active Cases                                       | FALSE | FALSE |
      | My Work->My Cases->Create Case                                           | FALSE | FALSE |
      | My Work->My Minor Groups                                                 | FALSE | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | FALSE | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | FALSE | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | TRUE  | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | FALSE | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | FALSE | TRUE  |
      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF QA Team can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_qa_team_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | TRUE  | TRUE  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
      | My Work->My Cases->Create Case                                           | FALSE | FALSE |
      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | FALSE | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | FALSE | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | FALSE | FALSE |
      | Dashboards->Alerts Dashboard                                             | FALSE | FALSE |
      | Dashboards->Cases Dashboard                                              | FALSE | FALSE |
      | Dashboards->Detection Dashboard                                          | FALSE | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | TRUE  | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | TRUE  | TRUE  |
      | Administration->Operations->Lock Manager                                 | TRUE  | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |

  Scenario: A test for asserting that the TF Competence Center Manager can access all of the required menu items
    When I open NetReveal Environment
    When I log into NetReveal as "0100871_tf_competence_center_manager_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | TRUE  |
      | My Work->Home                                                            | TRUE  | FALSE |
      | My Work->My Alerts                                                       | TRUE  | TRUE  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | FALSE |
      | My Work->Get Next TF Alert                                               | TRUE  | FALSE |
      | My Work->Get Next SP Alert                                               | FALSE | FALSE |
      | My Work->My Cases                                                        | TRUE  | TRUE  |
      | My Work->My Cases->My Active Cases                                       | TRUE  | FALSE |
      | My Work->My Cases->Create Case                                           | TRUE  | FALSE |
      | My Work->My Minor Groups                                                 | TRUE  | TRUE  |
      | My Work->My Minor Groups->My Minor Groups                                | TRUE  | FALSE |
      | My Work->My Minor Groups->Create Minor Group                             | TRUE  | FALSE |
      | My Work->My Delegated Tasks                                              | TRUE  | TRUE  |
      | My Work->My Delegated Tasks->Daily View                                  | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Weekly View                                 | TRUE  | FALSE |
      | My Work->My Delegated Tasks->Overdue                                     | TRUE  | FALSE |
      | My Work->My Tasks                                                        | TRUE  | TRUE  |
      | My Work->My Tasks->Daily View                                            | TRUE  | FALSE |
      | My Work->My Tasks->Weekly View                                           | TRUE  | FALSE |
      | My Work->My Tasks->Overdue                                               | TRUE  | FALSE |
      | My Work->My Notifications                                                | TRUE  | TRUE  |
      | My Work->My Notifications->Inbox                                         | TRUE  | FALSE |
      | My Work->My Notifications->Sent Items                                    | TRUE  | FALSE |
      | My Work->My Notifications->Deleted Items                                 | FALSE | FALSE |
      | Group Work                                                               | TRUE  | TRUE  |
      | Group Work->All Alerts                                                   | TRUE  | FALSE |
      | Group Work->Alerting Subjects                                            | FALSE | FALSE |
      | Group Work->All Cases                                                    | TRUE  | FALSE |
      | Group Work->All Minor Groups                                             | TRUE  | FALSE |
      | Group Work->Transaction Worklist                                         | TRUE  | FALSE |
      | Group Work->All Screening Batches                                        | FALSE | FALSE |
      | Back Office                                                              | TRUE  | TRUE  |
      | Back Office->Subjects                                                    | TRUE  | TRUE  |
      | Back Office->Subjects->Customers                                         | TRUE  | FALSE |
      | Back Office->Subjects->Associated Parties                                | TRUE  | FALSE |
      | Back Office->Accounts                                                    | TRUE  | FALSE |
      | Dashboards                                                               | TRUE  | TRUE  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | FALSE |
      | Dashboards->Alerts Dashboard                                             | TRUE  | FALSE |
      | Dashboards->Cases Dashboard                                              | TRUE  | FALSE |
      | Dashboards->Detection Dashboard                                          | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | FALSE |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | FALSE |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | FALSE |
      | Administration                                                           | FALSE | TRUE  |
      | Administration->Authentication                                           | FALSE | TRUE  |
      | Administration->Authentication->Users                                    | FALSE | FALSE |
      | Administration->Authentication->Groups                                   | FALSE | FALSE |
      | Administration->Quality Assurance Parameters                             | FALSE | FALSE |
      | Administration->User Monitoring                                          | FALSE | TRUE  |
      | Administration->User Monitoring->User Trace Results                      | FALSE | FALSE |
      | Administration->Authorisation                                            | FALSE | TRUE  |
      | Administration->Authorisation->Roles                                     | FALSE | FALSE |
      | Administration->Authorisation->Permission Editor                         | FALSE | FALSE |
      | Administration->Authorisation->Domains                                   | FALSE | FALSE |
      | Administration->Authorisation->Organizational Units                      | FALSE | FALSE |
      | Administration->Auditing                                                 | FALSE | TRUE  |
      | Administration->Auditing->Audit Log Search                               | FALSE | FALSE |
      | Administration->Auditing->Audit Configuration                            | FALSE | FALSE |
      | Administration->Auditing->User Summary                                   | FALSE | FALSE |
      | Administration->Security                                                 | FALSE | TRUE  |
      | Administration->Security->Security Classifications                       | FALSE | FALSE |
      | Administration->Security->Authentication Control                         | FALSE | FALSE |
      | Administration->Session Management                                       | FALSE | TRUE  |
      | Administration->Session Management->Active Sessions                      | FALSE | FALSE |
      | Administration->Session Management->Session Parameters                   | FALSE | FALSE |
      | Administration->Scheduler                                                | FALSE | TRUE  |
      | Administration->Scheduler->Job Schedules                                 | FALSE | FALSE |
      | Administration->Connectivity                                             | FALSE | TRUE  |
      | Administration->Connectivity->Dynamic DataSources                        | FALSE | FALSE |
      | Administration->Connectivity->DataSource Parameters                      | FALSE | FALSE |
      | Administration->Connectivity->External Connectors                        | FALSE | FALSE |
      | Administration->Maintenance                                              | FALSE | TRUE  |
      | Administration->Maintenance->Account Statuses                            | FALSE | FALSE |
      | Administration->Maintenance->Product Source Types                        | FALSE | FALSE |
      | Administration->Maintenance->Branches                                    | FALSE | FALSE |
      | Administration->Maintenance->Countries                                   | FALSE | FALSE |
      | Administration->Maintenance->Currencies                                  | FALSE | FALSE |
      | Administration->Maintenance->Customer Statuses                           | FALSE | FALSE |
      | Administration->Maintenance->Customer Types                              | FALSE | FALSE |
      | Administration->Maintenance->Lookup List                                 | FALSE | FALSE |
      | Administration->Maintenance->Lookup Range List                           | FALSE | FALSE |
      | Administration->Maintenance->Transaction Types                           | FALSE | FALSE |
      | Administration->System                                                   | FALSE | TRUE  |
      | Administration->System->Installed Modules                                | FALSE | FALSE |
      | Administration->System->System Parameters                                | FALSE | FALSE |
      | Administration->System->Licencing                                        | FALSE | FALSE |
      | Administration->Config Management                                        | FALSE | TRUE  |
      | Administration->Config Management->Menu Editor                           | FALSE | FALSE |
      | Administration->Config Management->Import Configuration                  | FALSE | FALSE |
      | Administration->Config Management->Export Configuration                  | FALSE | FALSE |
      | Administration->Operations                                               | FALSE | TRUE  |
      | Administration->Operations->Lock Manager                                 | FALSE | FALSE |
      | Administration->Operations->System Metrics                               | FALSE | FALSE |
      | Administration->Operations->Server States                                | FALSE | FALSE |
      | Administration->Operations->User Activity Traces                         | FALSE | FALSE |
      | Administration->Operations->Tracing Parameters                           | FALSE | FALSE |
      | Administration->Operations->Database Release History                     | FALSE | FALSE |
      | Administration->Operations->Login Notices                                | FALSE | FALSE |
      | Administration->Batch Process Monitor                                    | FALSE | FALSE |
      | Administration->Queuing and Routing                                      | FALSE | TRUE  |
      | Administration->Queuing and Routing->Manage Queues                       | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage My Queues                    | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Subscribers                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Workflow Rules               | FALSE | FALSE |
      | Administration->Queuing and Routing->Manage Expressions                  | FALSE | FALSE |
      | Administration->Queuing and Routing->Import Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Export Configuration                | FALSE | FALSE |
      | Administration->Queuing and Routing->Reload Configuration                | FALSE | FALSE |
      | Watchlist Manager                                                        | TRUE  | TRUE  |
      | Watchlist Manager->Lists                                                 | FALSE | TRUE  |
      | Watchlist Manager->Lists->Standard Lists                                 | FALSE | FALSE |
      | Watchlist Manager->Lists->Worldcheck                                     | FALSE | FALSE |
      | Watchlist Manager->Lists->DowJonesPFA                                    | FALSE | FALSE |
      | Watchlist Manager->Administration                                        | FALSE | TRUE  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | FALSE |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | FALSE |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | FALSE |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | FALSE |
      | Watchlist Manager->Administration->Check Reason Manager                  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Rule Sets          | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules  | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules   | FALSE | FALSE |
      | Watchlist Manager->Administration->Text Normalization Test               | FALSE | FALSE |
      | Watchlist Manager->Administration->Normalization Manager                 | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM List Metrics                      | FALSE | FALSE |
      | Watchlist Manager->Administration->WLM Indexes Metrics                   | FALSE | FALSE |
      | Watchlist Manager->Business Areas                                        | FALSE | TRUE  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | FALSE |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | FALSE |
      | Watchlist Manager->Processing                                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | FALSE |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation                            | FALSE | TRUE  |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | FALSE | FALSE |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion                                       | FALSE | TRUE  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | FALSE | FALSE |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | FALSE | FALSE |
      | Watchlist Manager->Synonyms                                              | FALSE | FALSE |
      | Watchlist Manager->Ad hoc Lookup                                         | TRUE  | FALSE |
      | Watchlist Manager->Email Admin Table                                     | FALSE | FALSE |
      | Watchlist Manager->Test Message                                          | FALSE | FALSE |
      | Services Manager                                                         | FALSE | TRUE  |
      | Services Manager->Services Configuration                                 | FALSE | FALSE |
      | Services Manager->Import Configuration                                   | FALSE | FALSE |
      | Services Manager->Export Configuration                                   | FALSE | FALSE |
      | Services Manager->Reload Configuration                                   | FALSE | FALSE |
      | Services Manager->Send Test Message                                      | FALSE | FALSE |
      | Services Manager->Error Log                                              | FALSE | FALSE |
      | Services Manager->Operations                                             | FALSE | TRUE  |
      | Services Manager->Operations->Monitoring Configuration                   | FALSE | FALSE |
      | Services Manager->Operations->Monitoring                                 | FALSE | FALSE |
      | Services Manager->Acquisition Progress                                   | FALSE | FALSE |
      | Command And Control                                                      | TRUE  | TRUE  |
      | Command And Control->Configuration                                       | FALSE | FALSE |
      | Command And Control->Export Configuration                                | FALSE | FALSE |
      | Command And Control->Import Configuration                                | FALSE | FALSE |
      | Command And Control->Reload Configuration                                | FALSE | FALSE |
      | Command And Control->Report Builder                                      | TRUE  | FALSE |
      | Compliance Simulation                                                    | FALSE | TRUE  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | FALSE |
