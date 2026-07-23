#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-16 -Dbrowser=chrome -Dapplication.environment=QA1 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [Base Platform] Assign permissions to the roles, https://netreveal.atlassian.net/browse/ISPREYLGEP-16
@ISPREYLGEP-16
@REYL_BASE_PLATFORM

Feature: 04 Base platform - 04 - Menu item accessibility for CDD and WLM Roles

  @TC-059
  Scenario: A test for asserting that the admin can access all of the screens
    When I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Back Office->Subjects->Counterparties                                    | TRUE  | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | TRUE  | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | TRUE  | True  |
      | Administration->Authentication                                           | TRUE  | True  |
      | Administration->Authentication->Users                                    | TRUE  | False |
      | Administration->Authentication->Create User                              | TRUE  | False |
      | Administration->Authentication->Groups                                   | TRUE  | False |
      | Administration->Authentication->Create Group                             | TRUE  | False |
      | Administration->Authentication->Home Page Editor                         | TRUE  | False |
      | Administration->Authentication->LDAP Servers                             | TRUE  | False |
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
      | Administration->Auditing->Permission Analysis                            | TRUE  | False |
      | Administration->Auditing->Role Analysis                                  | TRUE  | False |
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
      | Watchlist Manager->Lists                                                 | TRUE  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | TRUE  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | TRUE  | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | TRUE  | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | TRUE  | False |
      | Watchlist Manager->Business Areas                                        | TRUE  | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | TRUE  | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | TRUE  | False |
      | Watchlist Manager->Processing                                            | TRUE  | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | False |
      | Watchlist Manager->Processing->Business Area processing                  | TRUE  | False |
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
      | Watchlist Manager->Synonyms                                              | TRUE  | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | TRUE  | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | TRUE  | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | TRUE  | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | TRUE  | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| TRUE  | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | TRUE  | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | TRUE  | False |
      | Scenario Manager - CDD->Scenario Manager                                 | TRUE  | False |
      | Scenario Manager - CDD->Shared List Management                           | TRUE  | False |
      | Scenario Manager - CDD->Refresh                                          | TRUE  | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | TRUE  | False |
      | Compliance Simulation                                                    | TRUE  | True  |
      | Compliance Simulation->WLM Simulation                                    | TRUE  | False |


  @TC-060
  Scenario: A test for asserting that the CDD CC Switzerland can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "cdd_cc_switzerland_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-061
  Scenario: A test for asserting that the CDD CC Dubai can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "cdd_cc_dubai_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-062
  Scenario: A test for asserting that the CDD AFC Analyst Switzerland can access all of the expected screens
    When I open NetReveal Environment
    And I log into NetReveal as "cdd_afc_analyst_switzerland_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  @TC-063
  Scenario: A test for asserting that the CDD AFC Analyst Dubai can access all of the expected screens
    When I open NetReveal Environment
    And I log into NetReveal as "cdd_afc_analyst_dubai_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-064
  Scenario: A test for asserting that the CDD AFC Manager Switzerland can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "cdd_afc_manager_switzerland_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-065
  Scenario: A test for asserting that the CDD AFC Manager Dubai can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "cdd_afc_manager_dubai_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-066
  Scenario: A test for asserting that the CDD QA Switzerland can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "cdd_qa_switzerland_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | FALSE | False |
      | My Work->Get Next Alert                                                  | FALSE | False |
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
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | FALSE | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-067
  Scenario: A test for asserting that the CDD QA Dubai can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "cdd_qa_dubai_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | FALSE | False |
      | My Work->Get Next Alert                                                  | FALSE | False |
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
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | FALSE | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | FALSE | False |
      | Administration                                                           | FALSE | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Command And Control                                                      | TRUE  | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | TRUE  | False |
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-068
  Scenario: A test for asserting that the AFC Governance can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "afc_governance_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | FALSE | True  |
      | My Work->Home                                                            | FALSE | False |
      | My Work->My Alerts                                                       | FALSE | True  |
      | My Work->My Alerts->My Active Alerts                                     | FALSE | False |
      | My Work->My Alerts->Create Alert                                         | FALSE | False |
      | My Work->Get Next Alert                                                  | FALSE | False |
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
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
      | Dashboards                                                               | TRUE  | True  |
      | Dashboards->Customer Risk Dashboard                                      | TRUE  | False |
      | Dashboards->Alerts Dashboard                                             | TRUE  | False |
      | Dashboards->Cases Dashboard                                              | FALSE | False |
      | Dashboards->Detection Dashboard                                          | TRUE  | False |
      | Dashboards->Transaction Filtering MIS                                    | FALSE | False |
      | Dashboards->Transaction Filtering MIS Alerts                             | FALSE | False |
      | Dashboards->Sanction & PEP MIS Alerts                                    | TRUE  | False |
      | Administration                                                           | TRUE  | True  |
      | Administration->Authentication                                           | FALSE | True  |
      | Administration->Authentication->Users                                    | FALSE | False |
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Administration->Maintenance->Account Statuses                            | FALSE | False |
      | Administration->Maintenance->Product Source Types                        | FALSE | False |
      | Administration->Maintenance->Branches                                    | FALSE | False |
      | Administration->Maintenance->Countries                                   | FALSE | False |
      | Administration->Maintenance->Currencies                                  | FALSE | False |
      | Administration->Maintenance->Customer Statuses                           | FALSE | False |
      | Administration->Maintenance->Customer Types                              | FALSE | False |
      | Administration->Maintenance->Lookup List                                 | FALSE | False |
      | Administration->Maintenance->Lookup Range List                           | TRUE  | False |
      | Administration->Maintenance->Transaction Types                           | FALSE | False |
      | Administration->Maintenance->Workflow Reason                             | FALSE | False |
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
      | Watchlist Manager->Lists                                                 | TRUE  | True  |
      | Watchlist Manager->Lists->Standard Lists                                 | TRUE  | False |
      | Watchlist Manager->Lists->Worldcheck                                     | TRUE  | False |
      | Watchlist Manager->Administration                                        | TRUE  | True  |
      | Watchlist Manager->Administration->Model Repository                      | TRUE  | False |
      | Watchlist Manager->Administration->Data Source Manager                   | TRUE  | False |
      | Watchlist Manager->Administration->Data Source Checks                    | TRUE  | False |
      | Watchlist Manager->Administration->Data Labels                           | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | TRUE  | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | TRUE  | False |
      | Watchlist Manager->Business Areas                                        | TRUE  | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | TRUE  | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | TRUE  | False |
      | Watchlist Manager->Processing                                            | TRUE  | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | False |
      | Watchlist Manager->Processing->Business Area processing                  | TRUE  | False |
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
      | Watchlist Manager->Synonyms                                              | TRUE  | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | TRUE  | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | TRUE  | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | TRUE  | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | TRUE  | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| TRUE  | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | TRUE  | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | TRUE  | False |
      | Scenario Manager - CDD->Scenario Manager                                 | TRUE  | False |
      | Scenario Manager - CDD->Shared List Management                           | TRUE  | False |
      | Scenario Manager - CDD->Refresh                                          | TRUE  | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | TRUE  | False |
      | Compliance Simulation                                                    | FALSE | True  |
      | Compliance Simulation->WLM Simulation                                    | FALSE | False |


  @TC-069
  Scenario: A test for asserting that the WLM HR Switzerland can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "wlm_hr_switzerland_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | FALSE | False |
      | My Work->Get Next Alert                                                  | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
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
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | FALSE | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | TRUE  | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Command And Control                                                      | FALSE | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-070
  Scenario: A test for asserting that the WLM HR Dubai can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "wlm_hr_dubai_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | FALSE | False |
      | My Work->Get Next Alert                                                  | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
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
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | FALSE | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | TRUE  | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Command And Control                                                      | FALSE | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-071
  Scenario: A test for asserting that the WLM Procurement Switzerland can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "wlm_procurement_switzerland_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | FALSE | False |
      | My Work->Get Next Alert                                                  | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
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
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | FALSE | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | TRUE  | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Command And Control                                                      | FALSE | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-072
  Scenario: A test for asserting that the WLM Procurement Dubai can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "wlm_procurement_dubai_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | FALSE | False |
      | My Work->Get Next Alert                                                  | FALSE | False |
      | My Work->Get Next SP Alert                                               | TRUE  | False |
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
      | Group Work                                                               | TRUE  | True  |
      | Group Work->All Alerts                                                   | TRUE  | False |
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | FALSE | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | FALSE | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | TRUE  | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
      | Watchlist Manager->Processing->Batch Processing                          | TRUE  | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Command And Control                                                      | FALSE | True  |
      | Command And Control->Configuration                                       | FALSE | False |
      | Command And Control->Export Configuration                                | FALSE | False |
      | Command And Control->Import Configuration                                | FALSE | False |
      | Command And Control->Reload Configuration                                | FALSE | False |
      | Command And Control->Report Builder                                      | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-073
  Scenario: A test for asserting that the WLM CC Switzerland can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "wlm_cc_switzerland_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-074
  Scenario: A test for asserting that the WLM CC Dubai can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "wlm_cc_dubai_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-075
  Scenario: A test for asserting that the WLM AFC Analyst Switzerland can access all of the expected screens
    When I open NetReveal Environment
    And I log into NetReveal as "wlm_afc_analyst_switzerland_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |

  @TC-076
  Scenario: A test for asserting that the WLM AFC Analyst Dubai can access all of the expected screens
    When I open NetReveal Environment
    And I log into NetReveal as "wlm_afc_analyst_dubai_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-077
  Scenario: A test for asserting that the WLM AFC Manager Switzerland can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "wlm_afc_manager_switzerland_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |


  @TC-078
  Scenario: A test for asserting that the WLM AFC Manager Dubai can access all of the expected screens
    When I open NetReveal Environment
    When I log into NetReveal as "wlm_afc_manager_dubai_user_1"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work                                                                  | TRUE  | True  |
      | My Work->Home                                                            | TRUE  | False |
      | My Work->My Alerts                                                       | TRUE  | True  |
      | My Work->My Alerts->My Active Alerts                                     | TRUE  | False |
      | My Work->My Alerts->Create Alert                                         | TRUE  | False |
      | My Work->Get Next Alert                                                  | TRUE  | False |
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
      | Group Work->Alerting Subjects                                            | TRUE  | False |
      | Group Work->All Cases                                                    | FALSE | False |
      | Group Work->All Minor Groups                                             | FALSE | False |
      | Group Work->Transaction Worklist                                         | FALSE | False |
      | Group Work->All Screening Batches                                        | TRUE  | False |
      | Back Office                                                              | TRUE  | True  |
      | Back Office->Subjects                                                    | TRUE  | True  |
      | Back Office->Subjects->Customers                                         | TRUE  | False |
      | Back Office->Subjects->Associated Parties                                | FALSE | False |
      | Back Office->Subjects->Counterparties                                    | FALSE | False |
      | Back Office->Portfolios                                                  | TRUE  | False |
      | Back Office->Subjects->Transactions                                      | FALSE | False |
      | Back Office->Subjects->Cards                                             | FALSE | False |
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
      | Administration->Authentication->Create User                              | FALSE | False |
      | Administration->Authentication->Groups                                   | FALSE | False |
      | Administration->Authentication->Create Group                             | FALSE | False |
      | Administration->Authentication->Home Page Editor                         | FALSE | False |
      | Administration->Authentication->LDAP Servers                             | FALSE | False |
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
      | Administration->Auditing->Permission Analysis                            | FALSE | False |
      | Administration->Auditing->Role Analysis                                  | FALSE | False |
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
      | Watchlist Manager->Administration->View Coverage Report                  | FALSE | False |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | FALSE | False |
      | Watchlist Manager->Business Areas                                        | FALSE | True  |
      | Watchlist Manager->Business Areas->Business Area Listing                 | FALSE | False |
      | Watchlist Manager->Business Areas->Create Business Area                  | FALSE | False |
      | Watchlist Manager->Processing                                            | FALSE | True  |
      | Watchlist Manager->Processing->Single Lookup                             | FALSE | False |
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
      | Watchlist Manager->Synonyms                                              | FALSE | TRUE  |
      | Watchlist Manager->Synonyms->Synonym Rules Manager                       | FALSE | False |
      | Watchlist Manager->Synonyms->Import Synonyms                             | FALSE | False |
      | Watchlist Manager->Synonyms->Export Synonyms                             | FALSE | False |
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
      | Scenario Manager - CDD->Risk Model Administration                        | FALSE | True  |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD| FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model     | FALSE | False |
      | Scenario Manager - CDD->Scenario Manager                                 | FALSE | False |
      | Scenario Manager - CDD->Shared List Management                           | FALSE | False |
      | Scenario Manager - CDD->Refresh                                          | FALSE | False |
      | Scenario Manager - CDD->Rescore Subjects                                 | FALSE | False |
      | Compliance Simulation                                                    | False | True  |
      | Compliance Simulation->WLM Simulation                                    | False | False |