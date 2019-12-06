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
@ignore

Feature: NetReveal User Roles Access test - WLM Sup

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_asia_wlm_sup"

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                                                                      | title                                           |
      | My Work->Home                                                             | EIM                                             |
      | My Work->My Alerts->My Active Alerts                                      | INS: My Alerts                                  |
      | My Work->My Alerts->Create Alert                                          | INS: Create Alert                               |
      | My Work->Get Next Alert                                                   |                                                 |
      | My Work->My Cases->My Active Cases                                        | INS: My Cases                                   |
      | My Work->My Cases->Create Case                                            | INS: Create Case                                |
      | My Work->My Minor Groups->My Minor Groups                                 | INS: My Minor Groups                            |
      | My Work->My Minor Groups->Create Minor Group                              | INS: Create Minor Group                         |
      | My Work->My Tasks->Daily View                                             | INS: My Tasks                                   |
      | My Work->My Tasks->Weekly View                                            | INS: My Tasks                                   |
      | My Work->My Tasks->Overdue                                                | INS: My Tasks                                   |
      | My Work->My Delegated Tasks->Daily View                                   | INS: My Delegated Tasks                         |
      | My Work->My Delegated Tasks->Weekly View                                  | INS: My Delegated Tasks                         |
      | My Work->My Delegated Tasks->Overdue                                      | INS: My Delegated Tasks                         |
      | My Work->My Notifications->Inbox                                          | INS: Notifications                              |
      | My Work->My Notifications->Sent Items                                     | INS: Notifications                              |
      | My Work->My Notifications->Deleted Items                                  | INS: Notifications                              |

      | Group Work->All Alerts                                                    | INS: Search Alerts                              |
      | Group Work->Alerting Subjects                                             | INS: Alerting Subjects                          |
      | Group Work->All Cases                                                     | INS: Search All Cases                           |
      | Group Work->All Minor Groups                                              | INS: Search Minor Groups                        |
      | Group Work->Transaction Worklist                                          | INS: Transaction Worklist                       |
      | Group Work->All Screening Batches                                         | INS: All Screening Batches                      |

      | Back Office->Subjects->Customers                                          | INS: Search Subjects                            |
      | Back Office->Subjects->Associated Parties                                 | INS: Search Subjects                            |
      | Back Office->Accounts                                                     | INS: Search Accounts                            |
      | Back Office->Transactions                                                 | INS: Search Transactions                        |
      | Back Office->Cards                                                        | INS: Search Cards                               |
      | Back Office->Events                                                       | INS: Search Events                              |
      | Back Office->Operations                                                   | Operation Search                                |
      | Back Office->Policies                                                     | Insurance Investigator: Policy Search           |

      | Dashboards->Customer Risk Dashboard                                       | INS: Customer Risk Dashboard                    |
      | Dashboards->Alerts Dashboard                                              | INS: Alerts Dashboard                           |
      | Dashboards->Cases Dashboard                                               | INS: Cases Dashboard                            |
      | Dashboards->Transaction Filtering MIS                                     | INS: MIS Report: Transaction Filtering          |
      | Dashboards->Transaction Filtering MIS Alerts                              | INS: MIS Alerts Report: Transaction Filtering   |
      | Dashboards->Sanction & PEP MIS Alerts                                     | INS: Sanction & PEP MIS                         |

      | Administration->Queueing and Routing->Manage Queues                       | Manage Queues                                   |
      | Administration->Queueing and Routing->Manage Subscribers                  | Manage Subscribers                              |
      | Administration->Queueing and Routing->Manage Workflow Rules               | Manage Rules                                    |
      | Administration->Queueing and Routing->Manage Expressions                  | Manage Expressions                              |
      | Administration->Queueing and Routing->Import Configuration                | Import Workflow Rules Configuration             |
      | Administration->Queueing and Routing->Export Configuration                | Export Configuration                            |
      | Administration->Queueing and Routing->Reload Configuration                |                                                 |

      | Watchlist Manager->Ad hoc Lookup                                          | Ad hoc Lookup                                   |
      | Watchlist Manager->Email Admin Table                                      | Email Request Admin Table                       |