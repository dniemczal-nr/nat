#mvn clean verify -Dtags="@MenuItemsAccess" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@NoWLM
#@MainMenu
@NetReveal
@NetRevealAxa
@NetRevealSanity
@P1
@MenuItemsAccess
@UserRolesAccess
@CoeAnalyst
@AXAGC-991

Feature: NetReveal User Roles Access test - WLM Entity Alert Supervisor

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - WLM Entity Alert Supervisor
    When I log into NetReveal as "test_entity_alert_supervisor"
    And I am on Main Menu
    And I assert that menu items are:
      | My Work->Home                                                             | visible     |
      | My Work->My Alerts->My Active Alerts                                      | visible     |
      | My Work->My Alerts->Create Alert                                          | not visible |
      | My Work->Get Next Alert                                                   | not visible |
      | My Work->Get Next TF Alert                                                | not visible |
      | My Work->My Cases->My Active Cases                                        | visible     |
      | My Work->My Cases->Create Case                                            | visible     |
      | My Work->My Minor Groups->My Minor Groups                                 | visible     |
      | My Work->My Minor Groups->Create Minor Group                              | visible     |
      | My Work->My Tasks->Daily View                                             | visible     |
      | My Work->My Tasks->Weekly View                                            | visible     |
      | My Work->My Tasks->Overdue                                                | visible     |
      | My Work->My Delegated Tasks->Daily View                                   | visible     |
      | My Work->My Delegated Tasks->Weekly View                                  | visible     |
      | My Work->My Delegated Tasks->Overdue                                      | visible     |
      | My Work->My Notifications->Inbox                                          | visible     |
      | My Work->My Notifications->Sent Items                                     | visible     |
      | My Work->My Notifications->Deleted Items                                  | visible     |
      | My Work->My Disclosures->Pending Review                                   | not visible |
      | My Work->My Disclosures->Pending Approval                                 | not visible |
      | Group Work->All Alerts                                                    | visible     |
      | Group Work->Alerting Subjects                                             | not visible |
      | Group Work->All Cases                                                     | visible     |
      | Group Work->All Minor Groups                                              | visible     |
      | Group Work->Disclosures: Home                                             | not visible |
      | Group Work->All Disclosures                                               | not visible |
      | Group Work->All E-Files->FinCEN                                           | not visible |
      | Group Work->All E-Files->FinCEN SAR (2012)                                | not visible |
      | Group Work->Transaction Worklist                                          | not visible |
      | Group Work->All Screening Batches                                         | not visible |
      | Group Work->WLM Cases                                                     | visible     |
      | Back Office->Subjects->Customers                                          | not visible |
      | Back Office->Subjects->Associated Parties                                 | not visible |
      | Back Office->Subjects->Counterparties                                     | not visible |
      | Back Office->Accounts                                                     | not visible |
      | Back Office->Transactions                                                 | not visible |
      | Back Office->Cards                                                        | not visible |
      | Back Office->Events                                                       | not visible |
      | Back Office->Web Events                                                   | not visible |
      | Back Office->Applications                                                 | not visible |
      | Back Office->Operations                                                   | not visible |
      | Back Office->Policies                                                     | not visible |
      | Dashboards->Customer Risk Dashboard                                       | not visible |
      | Dashboards->Alerts Dashboard                                              | not visible |
      | Dashboards->Cases Dashboard                                               | visible     |
      | Dashboards->Transaction Filtering MIS                                     | not visible |
      | Dashboards->Transaction Filtering MIS Alerts                              | not visible |
      | Dashboards->Sanction & PEP MIS Alerts                                     | not visible |
      | Administration->Authentication->Users                                     | not visible |
      | Administration->Authentication->Create User                               | not visible |
      | Administration->Authentication->Groups                                    | not visible |
      | Administration->Authentication->Create Group                              | not visible |
      | Administration->Authentication->Home Page Editor                          | not visible |
      | Administration->Authentication->LDAP Servers                              | not visible |
      | Administration->User Monitoring->User Trace Results                       | not visible |
      | Administration->Authorisation->Roles                                      | not visible |
      | Administration->Authorisation->Permission Editor                          | not visible |
      | Administration->Authorisation->Domains                                    | not visible |
      | Administration->Authorisation->Organizational Units                       | not visible |
      | Administration->Auditing->Audit Log Search                                | not visible |
      | Administration->Auditing->Audit Configuration                             | not visible |
      | Administration->Auditing->User Summary                                    | not visible |
      | Administration->Auditing->Permission Analysis                             | not visible |
      | Administration->Auditing->Role Analysis                                   | not visible |
      | Administration->Security->Security Classifications                        | not visible |
      | Administration->Security->Authentication Control                          | not visible |
      | Administration->Session Management->Active Sessions                       | not visible |
      | Administration->Session Management->Session Parameters                    | not visible |
      | Administration->Scheduler->Job Schedules                                  | not visible |
      | Administration->Connectivity->Dynamic DataSources                         | not visible |
      | Administration->Connectivity->DataSource Parameters                       | not visible |
      | Administration->Connectivity->External Connectors                         | not visible |
      | Administration->Maintenance->Account Statuses                             | not visible |
      | Administration->Maintenance->Product Source Types                         | not visible |
      | Administration->Maintenance->Branches                                     | not visible |
      | Administration->Maintenance->Countries                                    | not visible |
      | Administration->Maintenance->Currencies                                   | not visible |
      | Administration->Maintenance->Customer Statuses                            | not visible |
      | Administration->Maintenance->Customer Types                               | not visible |
      | Administration->Maintenance->Lookup List                                  | not visible |
      | Administration->Maintenance->Lookup Range List                            | not visible |
      | Administration->Maintenance->Transaction Types                            | not visible |
      | Administration->System->Installed Modules                                 | not visible |
      | Administration->System->System Parameters                                 | not visible |
      | Administration->System->Licencing                                         | not visible |
      | Administration->Config Management->Menu Editor                            | not visible |
      | Administration->Config Management->Import Configuration                   | not visible |
      | Administration->Config Management->Export Configuration                   | not visible |
      | Administration->Operations->Lock Manager                                  | not visible |
      | Administration->Operations->System Metrics                                | not visible |
      | Administration->Operations->Server States                                 | not visible |
      | Administration->Operations->User Activity Traces                          | not visible |
      | Administration->Operations->Tracing Parameters                            | not visible |
      | Administration->Operations->Database Release History                      | not visible |
      | Administration->Operations->Login Notices                                 | not visible |
      | Administration->Batch Process Monitor                                     | not visible |
      | Administration->Queuing and Routing->Manage Queues                        | visible     |
      | Administration->Queuing and Routing->Manage Subscribers                   | visible     |
      | Administration->Queuing and Routing->Manage Workflow Rules                | not visible |
      | Administration->Queuing and Routing->Manage Expressions                   | not visible |
      | Administration->Queuing and Routing->Import Configuration                 | not visible |
      | Administration->Queuing and Routing->Export Configuration                 | not visible |
      | Application Builder->View All Applications                                | not visible |
      | Application Builder->New Application                                      | not visible |
      | Application Builder->Wizards->Section Generator                           | not visible |
      | Application Builder->Wizards->Field Generator                             | not visible |
      | Application Builder->Import Application                                   | not visible |
      | Application Builder->Application Parameters                               | not visible |
      | Application Builder->Search->Recently Changed                             | not visible |
      | Application Builder->Search->General Search                               | not visible |
      | Application Builder->Set up->Config Objects                               | not visible |
      | Application Builder->Set up->Config Params                                | not visible |
      | Application Builder->Set up->App Config                                   | not visible |
      | Application Builder->Dashboard Manager                                    | not visible |
      | Application Builder->SQL Test Results                                     | not visible |
      | Application Builder->FTS Entity Configuration                             | not visible |
      | Application Builder->Procedures                                           | not visible |
      | Application Builder->Application Triggers                                 | not visible |
      | Workflow Configurator->Workflows                                          | not visible |
      | Workflow Configurator->Import Workflows                                   | not visible |
      | Workflow Configurator->Export Workflows                                   | not visible |
      | Workflow Configurator->Merge Workflows                                    | not visible |
      | Workflow Configurator->Consistency Checking Tools                         | not visible |
      | Watchlist Manager->Lists->Standard Lists                                  | not visible |
      | Watchlist Manager->Lists->Worldcheck                                      | not visible |
      | Watchlist Manager->Lists->Factiva                                         | not visible |
      | Watchlist Manager->Lists->Accuity                                         | not visible |
      | Watchlist Manager->Administration->Data Source Manager                    | not visible |
      | Watchlist Manager->Administration->Data Source Checks                     | not visible |
      | Watchlist Manager->Administration->Data Labels                            | not visible |
      | Watchlist Manager->Administration->Export WLM config                      | not visible |
      | Watchlist Manager->Administration->Import WLM config                      | not visible |
      | Watchlist Manager->Administration->Check Reason Manager                   | not visible |
      | Watchlist Manager->Administration->Text Normalization Rule Sets           | not visible |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules   | not visible |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules    | not visible |
      | Watchlist Manager->Administration->Text Normalization Test                | not visible |
      | Watchlist Manager->Administration->WLM Metrics                            | not visible |
      | Watchlist Manager->Administration->WLM List Metrics                       | not visible |
      | Watchlist Manager->Administration->WLM Indexes Metrics                    | not visible |
      | Watchlist Manager->Administration->View Coverage Report                   | not visible |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag          | not visible |
      | Watchlist Manager->Business Areas->Business Area Listing                  | not visible |
      | Watchlist Manager->Business Areas->Create Business Area                   | not visible |
      | Watchlist Manager->Processing->Single Lookup                              | not visible |
      | Watchlist Manager->Processing->Batch Processing                           | not visible |
      | Watchlist Manager->Processing->Business Area Processing                   | not visible |
      | Watchlist Manager->Processing->Business Area Processing                   | not visible |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing  | not visible |
      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results     | not visible |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                 | not visible |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions             | not visible |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups                | not visible |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration  | not visible |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration  | not visible |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker          | not visible |
      | Watchlist Manager->Ad hoc Lookup                                          | not visible |
      | Watchlist Manager->Email Admin Table                                      | not visible |
      | Scenario Manager->Scenario Manager                                        | not visible |
      | Scenario Manager->Scenario Manager Lists                                  | not visible |
      | Scenario Manager->System Log                                              | not visible |
      | Scenario Manager->Bulk Operations                                         | not visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager              | not visible |
      | Scenario Manager - AML Suspicious Activity->Shared List Management        | not visible |
      | Scenario Manager - AML Insurance->Scenario Manager                        | not visible |
      | Scenario Manager - AML Insurance->Shared List Management                  | not visible |
      | Scenario Manager - CDD->Risk Model Administration->Risk Models            | not visible |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | not visible |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model      | not visible |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model      | not visible |
      | Scenario Manager - CDD->Scenario Manager                                  | not visible |
      | Scenario Manager - CDD->Shared List Management                            | not visible |
      | Scenario Manager - CDD->Refresh                                           | not visible |
      | Scenario Manager - CDD->Rescore All                                       | not visible |
      | Services Manager->Services Configuration                                  | not visible |
      | Services Manager->Import Configuration                                    | not visible |
      | Services Manager->Export Configuration                                    | not visible |
      | Services Manager->Send Test Message                                       | not visible |
      | Services Manager->Error Log                                               | not visible |
      | Services Manager->Operations->Monitoring Configuration                    | not visible |
      | Services Manager->Operations->Monitoring                                  | not visible |
      | Services Manager->Acquisition Progress                                    | not visible |
      | Command And Control->Configuration                                        | not visible |
      | Command And Control->Export Configuration                                 | not visible |
      | Command And Control->Import Configuration                                 | not visible |
      | Command And Control->Report Builder                                       | not visible |
      | Command And Control->Metric Jobs                                          | not visible |
      | Performance procedures->Session info (XML)                                | visible     |
      | Performance procedures->Test EIM__uCreateCase WA results (XML)            | visible     |
      | Performance procedures->Test EIM__uCreateCase WA results (JSON)           | visible     |
    And I log out