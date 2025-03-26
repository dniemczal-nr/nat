#mvn clean verify -Dtags="@T3_04_06" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@T3BasePlatform
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_02_TF_06

Feature: 04 Base platform - 06 - Menu item accessibility for Administrative roles

  Scenario: A test for asserting that the ISPAdministrator can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "ispadministrator"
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
      | Administration                                                           | TRUE  | True  |
      | Administration->Authentication                                           | TRUE  | True  |
      | Administration->Authentication->Users                                    | TRUE  | False |
      | Administration->Authentication->Groups                                   | TRUE  | False |
      | Administration->Quality Assurance Parameters                             | TRUE  | False |
      | Administration->User Monitoring                                          | TRUE  | True  |
      | Administration->User Monitoring->User Trace Results                      | TRUE  | False |
      | Administration->Authorisation                                            | TRUE  | True  |
      | Administration->Authorisation->Roles                                     | TRUE  | False |
      | Administration->Authorisation->Permission Editor                         | TRUE  | False |
      | Administration->Authorisation->Domains                                   | TRUE  | False |
      | Administration->Authorisation->Organizational Units                      | TRUE  | False |
      | Administration->Auditing                                                 | TRUE  | True  |
      | Administration->Auditing->Audit Log Search                               | TRUE  | False |
      | Administration->Auditing->Audit Configuration                            | TRUE  | False |
      | Administration->Auditing->User Summary                                   | TRUE  | False |
      | Administration->Security                                                 | TRUE  | True  |
      | Administration->Security->Security Classifications                       | TRUE  | False |
      | Administration->Security->Authentication Control                         | TRUE  | False |
      | Administration->Session Management                                       | TRUE  | True  |
      | Administration->Session Management->Active Sessions                      | TRUE  | False |
      | Administration->Session Management->Session Parameters                   | TRUE  | False |
      | Administration->Scheduler                                                | TRUE  | True  |
      | Administration->Scheduler->Job Schedules                                 | TRUE  | False |
      | Administration->Connectivity                                             | TRUE  | True  |
      | Administration->Connectivity->Dynamic DataSources                        | TRUE  | False |
      | Administration->Connectivity->DataSource Parameters                      | TRUE  | False |
      | Administration->Connectivity->External Connectors                        | TRUE  | False |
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
      | Administration->System                                                   | TRUE  | True  |
      | Administration->System->Installed Modules                                | TRUE  | False |
      | Administration->System->System Parameters                                | TRUE  | False |
      | Administration->System->Licencing                                        | TRUE  | False |
      | Administration->Config Management                                        | TRUE  | True  |
      | Administration->Config Management->Menu Editor                           | TRUE  | False |
      | Administration->Config Management->Import Configuration                  | TRUE  | False |
      | Administration->Config Management->Export Configuration                  | TRUE  | False |
      | Administration->Operations                                               | TRUE  | True  |
      | Administration->Operations->Lock Manager                                 | TRUE  | False |
      | Administration->Operations->System Metrics                               | TRUE  | False |
      | Administration->Operations->Server States                                | TRUE  | False |
      | Administration->Operations->User Activity Traces                         | TRUE  | False |
      | Administration->Operations->Tracing Parameters                           | TRUE  | False |
      | Administration->Operations->Database Release History                     | TRUE  | False |
      | Administration->Operations->Login Notices                                | TRUE  | False |
      | Administration->Batch Process Monitor                                    | TRUE  | False |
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
      | Watchlist Manager->Lists->DowJones PFA                                   | FALSE | False |
      | Watchlist Manager->Administration                                        | TRUE  | True  |
      | Watchlist Manager->Administration->Model Repository                      | TRUE  | False |
      | Watchlist Manager->Administration->Data Source Manager                   | FALSE | False |
      | Watchlist Manager->Administration->Data Source Checks                    | FALSE | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | FALSE | False |
      | Watchlist Manager->Administration->Export WLM config                     | TRUE  | False |
      | Watchlist Manager->Administration->Import WLM config                     | TRUE  | False |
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
      | Watchlist Manager->Processing->Business Area processing                  | TRUE  | False |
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
      | Command And Control                                                      | FALSE | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |
