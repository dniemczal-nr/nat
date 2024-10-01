#mvn clean verify -Dtags="@T3_04_06" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@T3BasePlatform
@ISPT3_branch_FR_IMI_CIB_04_basePlatform
@ISPT3_branch_FR_IMI_CIB_04_basePlatform_04_06

Feature: 04 Base platform - 06 - Menu item accessibility for Administrative roles

  Scenario: A test for asserting that the ISPAdministrator can access all of the menu items specified
    When I open NetReveal Environment
    When I log into NetReveal as "ispadministrator"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->Get Next TF Alert                                               | TRUE  | False |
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
      | My Work->My Notifications->Deleted Items                                 | TRUE  | False |
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | TRUE  | False |
      | Group Work->All Minor Groups                                             | TRUE  | False |
      | Group Work->Transaction Worklist                                         | TRUE  | False |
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
      | Dashboards->Transaction Filtering MIS                                    | TRUE  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | TRUE  | False |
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
      | Administration->Operations->User Activity Traces                         | TRUE  | False |
      | Administration->Operations->Tracing Parameters                           | TRUE  | False |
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
      | Watchlist Manager                                                        | FALSE | True  |
      | Watchlist Manager->Lists                                                 | TRUE  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | TRUE  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | TRUE  | False |
      | Watchlist Manager->Administration                                        | FALSE | True  |
      | Watchlist Manager->Administration->Model Repository                      | FALSE | False |
      | Watchlist Manager->Administration->Data Source Manager                   | TRUE  | False |
      | Watchlist Manager->Administration->Data Source Checks                    | TRUE  | False |
      | Watchlist Manager->Administration->Data Labels                           | TRUE  | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager           | TRUE  | False |
      | Watchlist Manager->Administration->Export WLM config                     | FALSE | False |
      | Watchlist Manager->Administration->Import WLM config                     | FALSE | False |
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
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Batch Processing                          | FALSE | False |
      | Watchlist Manager->Processing->Business Area processing                  | FALSE | False |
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
      | Command And Control->Configuration                                       | TRUE  | False |
      | Command And Control->Export Configuration                                | TRUE  | False |
      | Command And Control->Import Configuration                                | TRUE  | False |
      | Command And Control->Reload Configuration                                | TRUE  | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |
