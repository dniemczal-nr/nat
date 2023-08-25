#mvn clean verify -Dtags="@ZurichNetRevealMenuItems" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@NetReveal
@NetRevealSanity
@NetRevealMenuItems
@IspSanity

Feature: Test of accessibility of NetReveal menu items for ISP users

  Background:
    Given I open NetReveal Environment

  @MenuItemsAreAvailableAsExpected
  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    Examples:
      | user                  | page                                                                     | title                                | isItemAvailable | isStepActive |
      | admin                 | My Work->Home                                                            | Home Page                            | is              | is           |
      | 80026_cdd_aml_fx_user | My Work                                                                  |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | My Work->Home                                                            | Home Page                            | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->My Alerts                                                       |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Alerts->My Active Alerts                                     | My Alerts                            | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->My Alerts->Create Alert                                         | Create Alert                         | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->Get Next Alert                                                  |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | My Work->Get Next TF Alert                                               |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | My Work->Get Next SP Alert                                               |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Cases                                                        |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Cases->My Active Cases                                       | My Cases                             | is not          | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Cases->Create Case                                           | Create Case                          | is not          | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Minor Groups                                                 |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                   | is not          | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Delegated Tasks                                              |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                   | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                   | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                   | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->My Tasks                                                        |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Tasks->Daily View                                            | My Tasks                             | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->My Tasks->Weekly View                                           | My Tasks                             | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->My Tasks->Overdue                                               | My Tasks                             | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->My Notifications                                                |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Notifications->Inbox                                         | Notifications                        | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->My Notifications->Sent Items                                    | Notifications                        | is              | is           |
      | 80026_cdd_aml_fx_user | My Work->My Notifications->Deleted Items                                 | Notifications                        | is not          | is not       |
      | 80026_cdd_aml_fx_user | Group Work                                                               |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | Group Work->All Alerts                                                   | Search Alerts                        | is              | is           |
      | 80026_cdd_aml_fx_user | Group Work->Alerting Subjects                                            | Alerting Subjects                    | is              | is           |
      | 80026_cdd_aml_fx_user | Group Work->All Cases                                                    | Search All Cases                     | is not          | is not       |
      | 80026_cdd_aml_fx_user | Group Work->All Minor Groups                                             | Search Minor Groups                  | is not          | is not       |
      | 80026_cdd_aml_fx_user | Group Work->Transaction Worklist                                         | Transaction Worklist                 | is              | is           |
      | 80026_cdd_aml_fx_user | Group Work->All Screening Batches                                        | All Screening Batches                | is              | is           |
      | 80026_cdd_aml_fx_user | Back Office                                                              |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | Back Office->Subjects                                                    | Search Subjects                      | is              | is           |
      | 80026_cdd_aml_fx_user | Back Office->Subjects->Customers                                         | Search Subjects                      | is              | is           |
      | 80026_cdd_aml_fx_user | Back Office->Subjects->Associated Parties                                | Search Subjects                      | is              | is           |
      | 80026_cdd_aml_fx_user | Back Office->Subjects->Counterparties                                    | Search Subjects                      | is              | is           |
      | 80026_cdd_aml_fx_user | Back Office->Accounts                                                    | Search Accounts                      | is              | is           |
      | 80026_cdd_aml_fx_user | Back Office->Transactions                                                | Search Transactions                  | is              | is           |
      | 80026_cdd_aml_fx_user | Back Office->Cards                                                       | Search Cards                         | is              | is           |
      | 80026_cdd_aml_fx_user | Dashboards                                                               |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard              | is not          | is not       |
      | 80026_cdd_aml_fx_user | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                     | is              | is           |
      | 80026_cdd_aml_fx_user | Dashboards->Sanction & PEP MIS Alerts                                    | Sanction & PEP MIS                   | is              | is           |
      | 80026_cdd_aml_fx_user | Services Manager                                                         |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Services Manager->Services Configuration                                 | Services Manager                     | is not          | is not       |
      | 80026_cdd_aml_fx_user | Services Manager->Import Configuration                                   | Import Configuration                 | is not          | is not       |
      | 80026_cdd_aml_fx_user | Services Manager->Export Configuration                                   | Services Manager                     | is not          | is not       |
      | 80026_cdd_aml_fx_user | Services Manager->Reload Configuration                                   |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Services Manager->Send Test Message                                      | Send Real-Time Message               | is not          | is not       |
      | 80026_cdd_aml_fx_user | Services Manager->Error Log                                              | Services Manager Error Log           | is not          | is not       |
      | 80026_cdd_aml_fx_user | Services Manager->Operations->Monitoring                                 | Operational Monitoring               | is not          | is not       |
      | 80026_cdd_aml_fx_user | Services Manager->Acquisition Progress                                   | Acquisition Progress                 | is not          | is not       |
      | 80026_cdd_aml_fx_user | Command And Control                                                      |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Command And Control->Configuration                                       | Command And Control                  | is not          | is not       |
      | 80026_cdd_aml_fx_user | Command And Control->Export Configuration                                | Command And Control                  | is not          | is not       |
      | 80026_cdd_aml_fx_user | Command And Control->Import Configuration                                | Import Configuration                 | is not          | is not       |
      | 80026_cdd_aml_fx_user | Command And Control->Reload Configuration                                |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Command And Control->Report Builder                                      | Report Builder                       | is              | is           |
      | 80026_cdd_aml_fx_user | Administration                                                           |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Authentication                                           |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Authentication->Users                                    | Users                                | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Authentication->Groups                                   | Groups                               | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->User Monitoring                                          |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Authorisation                                            |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Auditing                                                 |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Auditing->Audit Log Search                               | Audit Log Search                     | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Auditing->Audit Configuration                            | Audit Configuration                  | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Security                                                 |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Session Management                                       |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Scheduler                                                |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Connectivity                                             |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Maintenance                                              |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                   | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->System                                                   |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Config Management                                        |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Operations                                               |                                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Operations->Lock Manager                                 | Lock Manager                         | is              | is           |
      | 80026_cdd_aml_fx_user | Administration->Operations->System Metrics                               | System Metrics                       | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Operations->Server States                                | Server States                        | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Operations->Database Release History                     | Database Release History             | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Operations->Login Notices                                | Login Notices                        | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Batch Process Monitor                                    | Batch Processes                      | is not          | is not       |
      | 80026_cdd_aml_fx_user | Administration->Queuing and Routing                                      |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                        | is              | is           |
      | 80026_cdd_aml_fx_user | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                   | is              | is           |
      | 80026_cdd_aml_fx_user | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                         | is              | is           |
      | 80026_cdd_aml_fx_user | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                   | is              | is           |
      | 80026_cdd_aml_fx_user | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration  | is              | is           |
      | 80026_cdd_aml_fx_user | Administration->Queuing and Routing->Export Configuration                | Export Configuration                 | is              | is           |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Lists                                                 |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Administration                                        |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager              | is              | is           |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Administration->Model Repository                      | Model Repository                     | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Administration->Text Normalization Rule Sets          | Text Normalization Rule Sets         | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules  | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test              | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                          | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report              | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                        | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                     | is              | is           |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing             | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing            | is              | is           |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                | is              | is           |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                        | is              | is           |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table            | is not          | is not       |
      | 80026_cdd_aml_fx_user | Watchlist Manager->Test Message                                          | Test Message                         | is              | is           |
      | cdd_gov2_user         | My Work                                                                  |                                      | is              | is not       |
      | cdd_gov2_user         | My Work->Home                                                            | Home Page                            | is              | is           |
      | cdd_gov2_user         | My Work->My Alerts                                                       |                                      | is              | is not       |
      | cdd_gov2_user         | My Work->My Alerts->My Active Alerts                                     | My Alerts                            | is              | is           |
      | cdd_gov2_user         | My Work->My Alerts->Create Alert                                         | Create Alert                         | is              | is           |
      | cdd_gov2_user         | My Work->Get Next Alert                                                  |                                      | is              | is not       |
      | cdd_gov2_user         | My Work->Get Next TF Alert                                               |                                      | is not          | is not       |
      | cdd_gov2_user         | My Work->Get Next SP Alert                                               |                                      | is not          | is not       |
      | cdd_gov2_user         | My Work->My Cases                                                        |                                      | is not          | is not       |
      | cdd_gov2_user         | My Work->My Cases->My Active Cases                                       | My Cases                             | is not          | is not       |
      | cdd_gov2_user         | My Work->My Cases->Create Case                                           | Create Case                          | is not          | is not       |
      | cdd_gov2_user         | My Work->My Minor Groups                                                 |                                      | is not          | is not       |
      | cdd_gov2_user         | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                      | is not          | is not       |
      | cdd_gov2_user         | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                   | is not          | is not       |
      | cdd_gov2_user         | My Work->My Delegated Tasks                                              |                                      | is              | is not       |
      | cdd_gov2_user         | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                   | is              | is           |
      | cdd_gov2_user         | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                   | is              | is           |
      | cdd_gov2_user         | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                   | is              | is           |
      | cdd_gov2_user         | My Work->My Tasks                                                        |                                      | is              | is not       |
      | cdd_gov2_user         | My Work->My Tasks->Daily View                                            | My Tasks                             | is              | is           |
      | cdd_gov2_user         | My Work->My Tasks->Weekly View                                           | My Tasks                             | is              | is           |
      | cdd_gov2_user         | My Work->My Tasks->Overdue                                               | My Tasks                             | is              | is           |
      | cdd_gov2_user         | My Work->My Notifications                                                |                                      | is              | is not       |
      | cdd_gov2_user         | My Work->My Notifications->Inbox                                         | Notifications                        | is              | is           |
      | cdd_gov2_user         | My Work->My Notifications->Sent Items                                    | Notifications                        | is              | is           |
      | cdd_gov2_user         | My Work->My Notifications->Deleted Items                                 | Notifications                        | is not          | is not       |
      | cdd_gov2_user         | Group Work                                                               |                                      | is              | is not       |
      | cdd_gov2_user         | Group Work->All Alerts                                                   | Search Alerts                        | is              | is           |
      | cdd_gov2_user         | Group Work->Alerting Subjects                                            | Alerting Subjects                    | is              | is           |
      | cdd_gov2_user         | Group Work->All Cases                                                    | Search All Cases                     | is not          | is not       |
      | cdd_gov2_user         | Group Work->All Minor Groups                                             | Search Minor Groups                  | is not          | is not       |
      | cdd_gov2_user         | Group Work->Transaction Worklist                                         | Transaction Worklist                 | is              | is           |
      | cdd_gov2_user         | Group Work->All Screening Batches                                        | All Screening Batches                | is              | is           |
      | cdd_gov2_user         | Back Office                                                              |                                      | is              | is not       |
      | cdd_gov2_user         | Back Office->Subjects                                                    | Search Subjects                      | is              | is           |
      | cdd_gov2_user         | Back Office->Subjects->Customers                                         | Search Subjects                      | is              | is           |
      | cdd_gov2_user         | Back Office->Subjects->Associated Parties                                | Search Subjects                      | is              | is           |
      | cdd_gov2_user         | Back Office->Subjects->Counterparties                                    | Search Subjects                      | is              | is           |
      | cdd_gov2_user         | Back Office->Accounts                                                    | Search Accounts                      | is              | is           |
      | cdd_gov2_user         | Back Office->Transactions                                                | Search Transactions                  | is              | is           |
      | cdd_gov2_user         | Back Office->Cards                                                       | Search Cards                         | is              | is           |
      | cdd_gov2_user         | Dashboards                                                               |                                      | is not          | is not       |
      | cdd_gov2_user         | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard              | is not          | is not       |
      | cdd_gov2_user         | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                     | is              | is           |
      | cdd_gov2_user         | Dashboards->Sanction & PEP MIS Alerts                                    | Sanction & PEP MIS                   | is              | is           |
      | cdd_gov2_user         | Services Manager                                                         |                                      | is not          | is not       |
      | cdd_gov2_user         | Services Manager->Services Configuration                                 | Services Manager                     | is not          | is not       |
      | cdd_gov2_user         | Services Manager->Import Configuration                                   | Import Configuration                 | is not          | is not       |
      | cdd_gov2_user         | Services Manager->Export Configuration                                   | Services Manager                     | is not          | is not       |
      | cdd_gov2_user         | Services Manager->Reload Configuration                                   |                                      | is not          | is not       |
      | cdd_gov2_user         | Services Manager->Send Test Message                                      | Send Real-Time Message               | is not          | is not       |
      | cdd_gov2_user         | Services Manager->Error Log                                              | Services Manager Error Log           | is not          | is not       |
      | cdd_gov2_user         | Services Manager->Operations->Monitoring                                 | Operational Monitoring               | is not          | is not       |
      | cdd_gov2_user         | Services Manager->Acquisition Progress                                   | Acquisition Progress                 | is not          | is not       |
      | cdd_gov2_user         | Command And Control                                                      |                                      | is not          | is not       |
      | cdd_gov2_user         | Command And Control->Configuration                                       | Command And Control                  | is not          | is not       |
      | cdd_gov2_user         | Command And Control->Export Configuration                                | Command And Control                  | is not          | is not       |
      | cdd_gov2_user         | Command And Control->Import Configuration                                | Import Configuration                 | is not          | is not       |
      | cdd_gov2_user         | Command And Control->Reload Configuration                                |                                      | is not          | is not       |
      | cdd_gov2_user         | Command And Control->Report Builder                                      | Report Builder                       | is              | is           |
      | cdd_gov2_user         | Administration                                                           |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Authentication                                           |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Authentication->Users                                    | Users                                | is not          | is not       |
      | cdd_gov2_user         | Administration->Authentication->Groups                                   | Groups                               | is not          | is not       |
      | cdd_gov2_user         | Administration->User Monitoring                                          |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Authorisation                                            |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Auditing                                                 |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Auditing->Audit Log Search                               | Audit Log Search                     | is not          | is not       |
      | cdd_gov2_user         | Administration->Auditing->Audit Configuration                            | Audit Configuration                  | is not          | is not       |
      | cdd_gov2_user         | Administration->Security                                                 |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Session Management                                       |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Scheduler                                                |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Connectivity                                             |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Maintenance                                              |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                   | is not          | is not       |
      | cdd_gov2_user         | Administration->System                                                   |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Config Management                                        |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Operations                                               |                                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Operations->Lock Manager                                 | Lock Manager                         | is              | is           |
      | cdd_gov2_user         | Administration->Operations->System Metrics                               | System Metrics                       | is not          | is not       |
      | cdd_gov2_user         | Administration->Operations->Server States                                | Server States                        | is not          | is not       |
      | cdd_gov2_user         | Administration->Operations->Database Release History                     | Database Release History             | is not          | is not       |
      | cdd_gov2_user         | Administration->Operations->Login Notices                                | Login Notices                        | is not          | is not       |
      | cdd_gov2_user         | Administration->Batch Process Monitor                                    | Batch Processes                      | is not          | is not       |
      | cdd_gov2_user         | Administration->Queuing and Routing                                      |                                      | is              | is not       |
      | cdd_gov2_user         | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                        | is              | is           |
      | cdd_gov2_user         | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                   | is              | is           |
      | cdd_gov2_user         | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                         | is              | is           |
      | cdd_gov2_user         | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                   | is              | is           |
      | cdd_gov2_user         | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration  | is              | is           |
      | cdd_gov2_user         | Administration->Queuing and Routing->Export Configuration                | Export Configuration                 | is              | is           |
      | cdd_gov2_user         | Watchlist Manager->Lists                                                 |                                      | is              | is not       |
      | cdd_gov2_user         | Watchlist Manager->Administration                                        |                                      | is              | is not       |
      | cdd_gov2_user         | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager              | is              | is           |
      | cdd_gov2_user         | Watchlist Manager->Administration->Model Repository                      | Model Repository                     | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Administration->Text Normalization Rule Sets          | Text Normalization Rule Sets         | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules  | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test              | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                          | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report              | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                        | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                     | is              | is           |
      | cdd_gov2_user         | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing             | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing            | is              | is           |
      | cdd_gov2_user         | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                | is              | is           |
      | cdd_gov2_user         | Watchlist Manager->Ad hoc Lookup                                         | Ad hoc Lookup                        | is              | is           |
      | cdd_gov2_user         | Watchlist Manager->Email Admin Table                                     | Email Request Admin Table            | is not          | is not       |
      | cdd_gov2_user         | Watchlist Manager->Test Message                                          | Test Message                         | is              | is           |
