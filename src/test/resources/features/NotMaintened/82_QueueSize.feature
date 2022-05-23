#mvn clean verify -Dtags="@82-1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@XX-11" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@EBE000320-2520
@ignore
@NetReveal
@P2
@82
@EBE000320-2662

Feature: Verify that dedicated users see correct queue size and correct amount of subscribers

  Background:
    Given I open NetReveal Environment

  @82-1
  @Positive
  Scenario: Verify that business role L1 TSS Supervisor / L2 TSS Supervisor sees correct queue size
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    Then I assert that screen ID of the page contains: "wqr_manage_queues_screen"
    When I select "WL_Trx_Alert" from Entity dropdown on Manage Queues screen
    And I enter "L1 ALL types of SEPA CREDIT TRANSFER and DIRECT DEBIT" in the Queue Name field on Manage Queues screen
    And I click button with label: "Search"
    Then I assert that Matching Queues section contains "1" entry on Manage Queues screen
    When I click on Queue Size hyperlink for first matching queue on Manage Queues screen
    Then I assert that first matching queue size is not equal to "0" on Manage Queues screen
    When I save queue size from popup on Manage Queues screen
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "qa_queue_size_l1_supervisor_1_all"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    Then I assert that screen ID of the page contains: "wqr_manage_queues_screen"
    When I select "WL_Trx_Alert" from Entity dropdown on Manage Queues screen
    And I enter "L1 ALL types of SEPA CREDIT TRANSFER and DIRECT DEBIT" in the Queue Name field on Manage Queues screen
    And I click button with label: "Search"
    Then I assert that Matching Queues section contains "1" entry on Manage Queues screen
    When I click on Queue Size hyperlink for first matching queue on Manage Queues screen
    Then I assert that first matching queue size is not equal to "0" on Manage Queues screen
    And I assert that first matching queue size is equal to saved queue size on Manage Queues screen
    When I close queue size popup on Manage Queues screen
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "qa_queue_size_l2_supervisor_1_all"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    Then I assert that screen ID of the page contains: "wqr_manage_queues_screen"
    When I select "WL_Trx_Alert" from Entity dropdown on Manage Queues screen
    And I enter "L1 ALL types of SEPA CREDIT TRANSFER and DIRECT DEBIT" in the Queue Name field on Manage Queues screen
    And I click button with label: "Search"
    Then I assert that Matching Queues section contains "1" entry on Manage Queues screen
    When I click on Queue Size hyperlink for first matching queue on Manage Queues screen
    Then I assert that first matching queue size is not equal to "0" on Manage Queues screen
    And I assert that first matching queue size is equal to saved queue size on Manage Queues screen
    When I close queue size popup on Manage Queues screen
    And I am on Main Menu
    And I log out

  @82-2
  @Positive
  Scenario: Verify that modification to queue subscribers is reflected in what the supervisors see
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    Then I assert that screen ID of the page contains: "wqr_manage_queues_screen"
    When I select "WL_Trx_Alert" from Entity dropdown on Manage Queues screen
    And I enter "L1 ALL types of SEPA CREDIT TRANSFER and DIRECT DEBIT" in the Queue Name field on Manage Queues screen
    And I click button with label: "Search"
    Then I assert that Matching Queues section contains "1" entry on Manage Queues screen
    When I click on Queue Size hyperlink for first matching queue on Manage Queues screen
    Then I assert that first matching queue size is not equal to "0" on Manage Queues screen
    When I save queue size from popup on Manage Queues screen
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "qa_queue_size_l1_investigator_2_all"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Data Source            | SWIFT_MX               |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Sweden     |
      | Active/Inactive        | Active                 |
      | Status                 | L1 New                 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "NSI - Vessel not Individual" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L1 Released" on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "qa_queue_size_l1_supervisor_1_all"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    Then I assert that screen ID of the page contains: "wqr_manage_queues_screen"
    When I select "WL_Trx_Alert" from Entity dropdown on Manage Queues screen
    And I enter "L1 ALL types of SEPA CREDIT TRANSFER and DIRECT DEBIT" in the Queue Name field on Manage Queues screen
    And I click button with label: "Search"
    Then I assert that Matching Queues section contains "1" entry on Manage Queues screen
    When I click on Queue Size hyperlink for first matching queue on Manage Queues screen
    Then I assert that first matching queue size is not equal to "0" on Manage Queues screen
    And I assert that first matching queue size is reduced by "1" on Manage Queues screen
    When I close queue size popup on Manage Queues screen
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "qa_queue_size_l2_supervisor_1_all"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    Then I assert that screen ID of the page contains: "wqr_manage_queues_screen"
    When I select "WL_Trx_Alert" from Entity dropdown on Manage Queues screen
    And I enter "L1 ALL types of SEPA CREDIT TRANSFER and DIRECT DEBIT" in the Queue Name field on Manage Queues screen
    And I click button with label: "Search"
    Then I assert that Matching Queues section contains "1" entry on Manage Queues screen
    When I click on Queue Size hyperlink for first matching queue on Manage Queues screen
    Then I assert that first matching queue size is not equal to "0" on Manage Queues screen
    And I assert that first matching queue size is reduced by "1" on Manage Queues screen
    When I close queue size popup on Manage Queues screen
    And I am on Main Menu
    And I log out

  @82-3a
  @Positive
  Scenario Outline: Verify that <User> can open <Page> item from menu and verify that it is displayed correctly
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the title of the page contains: "<Title>"
    And I am on Main Menu
    And I log out
    Examples:
      | User                              | Page                                                    | Title                                         |
      | qa_queue_size_l1_supervisor_1_all | Change Password                                         | Change Password                               |
      | qa_queue_size_l1_supervisor_1_all | My Work->Home                                           | EIM                                           |
      | qa_queue_size_l1_supervisor_1_all | Group Work->All Alerts                                  | EIM: Search Alerts                            |
      | qa_queue_size_l1_supervisor_1_all | Group Work->Transaction Worklist                        | EIM: Transaction Worklist                     |
      | qa_queue_size_l1_supervisor_1_all | Group Work->All Screening Batches                       | EIM: All Screening Batches                    |
      | qa_queue_size_l1_supervisor_1_all | Dashboards->Transaction Filtering MIS                   | EIM: MIS Report: Transaction Filtering        |
      | qa_queue_size_l1_supervisor_1_all | Dashboards->Transaction Filtering MIS Alerts            | EIM: MIS Alerts Report: Transaction Filtering |
      | qa_queue_size_l1_supervisor_1_all | Command And Control->Configuration                      | Command And Control                           |
      | qa_queue_size_l1_supervisor_1_all | Command And Control->Export Configuration               | Command And Control                           |
      | qa_queue_size_l1_supervisor_1_all | Command And Control->Import Configuration               | Import Configuration                          |
      | qa_queue_size_l1_supervisor_1_all | Command And Control->Report Builder                     | Report Builder                                |
      | qa_queue_size_l1_supervisor_1_all | Command And Control->Metric Jobs                        | Metric Populator Jobs                         |
      | qa_queue_size_l1_supervisor_1_all | Administration->Queuing and Routing->Manage Queues      | Manage Queues                                 |
      | qa_queue_size_l1_supervisor_1_all | Administration->Queuing and Routing->Manage Subscribers | Manage Subscribers                            |
      | qa_queue_size_l1_supervisor_1_all | Administration->Auditing->Audit Log Search              | Audit Log Search                              |
      | qa_queue_size_l1_supervisor_1_all | Administration->Operations->Lock Manager                | Lock Manager                                  |

      | qa_queue_size_l2_supervisor_1_all | Change Password                                         | Change Password                               |
      | qa_queue_size_l2_supervisor_1_all | My Work->Home                                           | EIM                                           |
      | qa_queue_size_l2_supervisor_1_all | Group Work->All Alerts                                  | EIM: Search Alerts                            |
      | qa_queue_size_l2_supervisor_1_all | Group Work->Transaction Worklist                        | EIM: Transaction Worklist                     |
      | qa_queue_size_l2_supervisor_1_all | Group Work->All Screening Batches                       | EIM: All Screening Batches                    |
      | qa_queue_size_l2_supervisor_1_all | Dashboards->Transaction Filtering MIS                   | EIM: MIS Report: Transaction Filtering        |
      | qa_queue_size_l2_supervisor_1_all | Dashboards->Transaction Filtering MIS Alerts            | EIM: MIS Alerts Report: Transaction Filtering |
      | qa_queue_size_l2_supervisor_1_all | Command And Control->Configuration                      | Command And Control                           |
      | qa_queue_size_l2_supervisor_1_all | Command And Control->Export Configuration               | Command And Control                           |
      | qa_queue_size_l2_supervisor_1_all | Command And Control->Import Configuration               | Import Configuration                          |
      | qa_queue_size_l2_supervisor_1_all | Command And Control->Report Builder                     | Report Builder                                |
      | qa_queue_size_l2_supervisor_1_all | Command And Control->Metric Jobs                        | Metric Populator Jobs                         |
      | qa_queue_size_l2_supervisor_1_all | Administration->Queuing and Routing->Manage Queues      | Manage Queues                                 |
      | qa_queue_size_l2_supervisor_1_all | Administration->Queuing and Routing->Manage Subscribers | Manage Subscribers                            |
      | qa_queue_size_l2_supervisor_1_all | Administration->Auditing->Audit Log Search              | Audit Log Search                              |
      | qa_queue_size_l2_supervisor_1_all | Administration->Operations->Lock Manager                | Lock Manager                                  |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Tasks->Daily View                           | EIM: My Tasks                                 |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Tasks->Weekly View                          | EIM: My Tasks                                 |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Tasks->Overdue                              | EIM: My Tasks                                 |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Notifications->Inbox                        | EIM: Notifications                            |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Notifications->Sent Items                   | EIM: Notifications                            |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Notifications->Deleted Items                | EIM: Notifications                            |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Delegated Tasks->Daily View                 | EIM: My Delegated Tasks                       |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Delegated Tasks->Weekly View                | EIM: My Delegated Tasks                       |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Delegated Tasks->Overdue                    | EIM: My Delegated Tasks                       |

  @82-3b
  @Negative
  Scenario Outline: Verify that <User> role can't see <Menu item> menu items
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "<Menu Item>"
    And I log out
    Examples:
      | User                              | Menu Item                                                  |
      | qa_queue_size_l1_supervisor_1_all | Back Office                                                |
      | qa_queue_size_l1_supervisor_1_all | Application Builder                                        |
      | qa_queue_size_l1_supervisor_1_all | Workflow Configurator                                      |
      | qa_queue_size_l1_supervisor_1_all | Watchlist Manager                                          |
      | qa_queue_size_l1_supervisor_1_all | Scenario Manager                                           |
      | qa_queue_size_l1_supervisor_1_all | Scenario Manager - AML Suspicious Activity                 |
      | qa_queue_size_l1_supervisor_1_all | Scenario Manager - CDD                                     |
      | qa_queue_size_l1_supervisor_1_all | Scenario Manager - Correspondent Banking                   |
      | qa_queue_size_l1_supervisor_1_all | Services Manager                                           |
      | qa_queue_size_l1_supervisor_1_all | Optimization                                               |
      | qa_queue_size_l1_supervisor_1_all | Performance procedures                                     |
      | qa_queue_size_l1_supervisor_1_all | My Work->My Alerts                                         |
      | qa_queue_size_l1_supervisor_1_all | My Work->Get Next Alert                                    |
      | qa_queue_size_l1_supervisor_1_all | My Work->Get Next TF Alert                                 |
      | qa_queue_size_l1_supervisor_1_all | My Work->My Cases                                          |
      | qa_queue_size_l1_supervisor_1_all | My Work->My Minor Groups                                   |
      | qa_queue_size_l1_supervisor_1_all | My Work->My Tasks                                          |
      | qa_queue_size_l1_supervisor_1_all | My Work->My Delegated Tasks                                |
      | qa_queue_size_l1_supervisor_1_all | My Work->My Notifications                                  |
      | qa_queue_size_l1_supervisor_1_all | My Work->My Disclosures                                    |
      | qa_queue_size_l1_supervisor_1_all | Group Work->Alerting Subjects                              |
      | qa_queue_size_l1_supervisor_1_all | Group Work->All Minor Groups                               |
      | qa_queue_size_l1_supervisor_1_all | Group Work->All Disclosures                                |
      | qa_queue_size_l1_supervisor_1_all | Group Work->All Cases                                      |
      | qa_queue_size_l1_supervisor_1_all | Dashboards->Customer Risk Dashboard                        |
      | qa_queue_size_l1_supervisor_1_all | Dashboards->Alerts Dashboard                               |
      | qa_queue_size_l1_supervisor_1_all | Dashboards->Sanction & PEP MIS Alerts                      |
      | qa_queue_size_l1_supervisor_1_all | Administration->Queuing and Routing->Manage Workflow Rules |
      | qa_queue_size_l1_supervisor_1_all | Administration->Queuing and Routing->Manage Expressions    |
      | qa_queue_size_l1_supervisor_1_all | Administration->Queuing and Routing->Import Configuration  |
      | qa_queue_size_l1_supervisor_1_all | Administration->Queuing and Routing->Export Configuration  |
      | qa_queue_size_l1_supervisor_1_all | Administration->Auditing->Audit Configuration              |
      | qa_queue_size_l1_supervisor_1_all | Administration->Auditing->User Summary                     |
      | qa_queue_size_l1_supervisor_1_all | Administration->Auditing->Permission Analysis              |
      | qa_queue_size_l1_supervisor_1_all | Administration->Auditing->Role Analysis                    |
      | qa_queue_size_l1_supervisor_1_all | Administration->Operations->System Metrics                 |
      | qa_queue_size_l1_supervisor_1_all | Administration->Operations->Server States                  |
      | qa_queue_size_l1_supervisor_1_all | Administration->Operations->User Activity Traces           |
      | qa_queue_size_l1_supervisor_1_all | Administration->Operations->Tracing Parameters             |
      | qa_queue_size_l1_supervisor_1_all | Administration->Operations->Database Release History       |
      | qa_queue_size_l1_supervisor_1_all | Administration->Operations->Login Notices                  |
      | qa_queue_size_l1_supervisor_1_all | Administration->Authentication                             |
      | qa_queue_size_l1_supervisor_1_all | Administration->User Monitoring                            |
      | qa_queue_size_l1_supervisor_1_all | Administration->Authorisation                              |
      | qa_queue_size_l1_supervisor_1_all | Administration->Security                                   |
      | qa_queue_size_l1_supervisor_1_all | Administration->Session Management                         |
      | qa_queue_size_l1_supervisor_1_all | Administration->Scheduler                                  |
      | qa_queue_size_l1_supervisor_1_all | Administration->Connectivity                               |
      | qa_queue_size_l1_supervisor_1_all | Administration->Maintenance                                |
      | qa_queue_size_l1_supervisor_1_all | Administration->System                                     |
      | qa_queue_size_l1_supervisor_1_all | Administration->Config Management                          |
      | qa_queue_size_l1_supervisor_1_all | Administration->Batch Process Monitor                      |

      | qa_queue_size_l2_supervisor_1_all | Back Office                                                |
      | qa_queue_size_l2_supervisor_1_all | Application Builder                                        |
      | qa_queue_size_l2_supervisor_1_all | Workflow Configurator                                      |
      | qa_queue_size_l2_supervisor_1_all | Watchlist Manager                                          |
      | qa_queue_size_l2_supervisor_1_all | Scenario Manager                                           |
      | qa_queue_size_l2_supervisor_1_all | Scenario Manager - AML Suspicious Activity                 |
      | qa_queue_size_l2_supervisor_1_all | Scenario Manager - CDD                                     |
      | qa_queue_size_l2_supervisor_1_all | Scenario Manager - Correspondent Banking                   |
      | qa_queue_size_l2_supervisor_1_all | Services Manager                                           |
      | qa_queue_size_l2_supervisor_1_all | Optimization                                               |
      | qa_queue_size_l2_supervisor_1_all | Performance procedures                                     |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Alerts                                         |
      | qa_queue_size_l2_supervisor_1_all | My Work->Get Next Alert                                    |
      | qa_queue_size_l2_supervisor_1_all | My Work->Get Next TF Alert                                 |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Cases                                          |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Minor Groups                                   |
      | qa_queue_size_l2_supervisor_1_all | My Work->My Disclosures                                    |
      | qa_queue_size_l2_supervisor_1_all | Group Work->Alerting Subjects                              |
      | qa_queue_size_l2_supervisor_1_all | Group Work->All Minor Groups                               |
      | qa_queue_size_l2_supervisor_1_all | Group Work->All Disclosures                                |
      | qa_queue_size_l2_supervisor_1_all | Group Work->All Cases                                      |
      | qa_queue_size_l2_supervisor_1_all | Dashboards->Customer Risk Dashboard                        |
      | qa_queue_size_l2_supervisor_1_all | Dashboards->Alerts Dashboard                               |
      | qa_queue_size_l2_supervisor_1_all | Dashboards->Sanction & PEP MIS Alerts                      |
      | qa_queue_size_l2_supervisor_1_all | Administration->Queuing and Routing->Manage Workflow Rules |
      | qa_queue_size_l2_supervisor_1_all | Administration->Queuing and Routing->Manage Expressions    |
      | qa_queue_size_l2_supervisor_1_all | Administration->Queuing and Routing->Import Configuration  |
      | qa_queue_size_l2_supervisor_1_all | Administration->Queuing and Routing->Export Configuration  |
      | qa_queue_size_l2_supervisor_1_all | Administration->Auditing->Audit Configuration              |
      | qa_queue_size_l2_supervisor_1_all | Administration->Auditing->User Summary                     |
      | qa_queue_size_l2_supervisor_1_all | Administration->Auditing->Permission Analysis              |
      | qa_queue_size_l2_supervisor_1_all | Administration->Auditing->Role Analysis                    |
      | qa_queue_size_l2_supervisor_1_all | Administration->Operations->System Metrics                 |
      | qa_queue_size_l2_supervisor_1_all | Administration->Operations->Server States                  |
      | qa_queue_size_l2_supervisor_1_all | Administration->Operations->User Activity Traces           |
      | qa_queue_size_l2_supervisor_1_all | Administration->Operations->Tracing Parameters             |
      | qa_queue_size_l2_supervisor_1_all | Administration->Operations->Database Release History       |
      | qa_queue_size_l2_supervisor_1_all | Administration->Operations->Login Notices                  |
      | qa_queue_size_l2_supervisor_1_all | Administration->Authentication                             |
      | qa_queue_size_l2_supervisor_1_all | Administration->User Monitoring                            |
      | qa_queue_size_l2_supervisor_1_all | Administration->Authorisation                              |
      | qa_queue_size_l2_supervisor_1_all | Administration->Security                                   |
      | qa_queue_size_l2_supervisor_1_all | Administration->Session Management                         |
      | qa_queue_size_l2_supervisor_1_all | Administration->Scheduler                                  |
      | qa_queue_size_l2_supervisor_1_all | Administration->Connectivity                               |
      | qa_queue_size_l2_supervisor_1_all | Administration->Maintenance                                |
      | qa_queue_size_l2_supervisor_1_all | Administration->System                                     |
      | qa_queue_size_l2_supervisor_1_all | Administration->Config Management                          |
      | qa_queue_size_l2_supervisor_1_all | Administration->Batch Process Monitor                      |