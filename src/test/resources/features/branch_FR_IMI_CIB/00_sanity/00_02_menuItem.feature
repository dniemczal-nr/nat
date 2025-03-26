#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_FR_IMI_CIB_00_sanity
@ISPT3_branch_FR_IMI_CIB_00_sanity_02

Feature: 00 Sanity - 02 - Menu items availability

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
      | My Work->My Notifications->Deleted Items                                 | False | False |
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
      | Dashboards                                                               | True  | True  |
      | Dashboards->Customer Risk Dashboard                                      | True  | False |
      | Dashboards->Alerts Dashboard                                             | True  | False |
      | Dashboards->Cases Dashboard                                              | True  | False |
      | Dashboards->Detection Dashboard                                          | True  | False |
      | Dashboards->Transaction Filtering MIS                                    | True  | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | True  | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | True  | False |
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
