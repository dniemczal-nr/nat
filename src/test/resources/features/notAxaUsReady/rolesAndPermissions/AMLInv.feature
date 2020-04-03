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

Feature: NetReveal User Roles Access test - AML Inv

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "axagcinvasia"
    And I am on Main Menu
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

      | Back Office->Subjects->Customers                                          | INS: Search Subjects                            |
      | Back Office->Subjects->Associated Parties                                 | INS: Search Subjects                            |
      | Back Office->Events                                                       | INS: Search Events                              |
      | Back Office->Operations                                                   | Operation Search                                |
      | Back Office->Policies                                                     | Insurance Investigator: Policy Search           |

      | Dashboards->Alerts Dashboard                                              | INS: Alerts Dashboard                           |

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "indonesiainvestigator"
    And I am on Main Menu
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

      | Back Office->Subjects->Customers                                          | INS: Search Subjects                            |
      | Back Office->Subjects->Associated Parties                                 | INS: Search Subjects                            |
      | Back Office->Events                                                       | INS: Search Events                              |
      | Back Office->Operations                                                   | Operation Search                                |
      | Back Office->Policies                                                     | Insurance Investigator: Policy Search           |

      | Dashboards->Alerts Dashboard                                              | INS: Alerts Dashboard                           |

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "amleuropeinv"
    And I am on Main Menu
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

      | Back Office->Subjects->Customers                                          | INS: Search Subjects                            |
      | Back Office->Subjects->Associated Parties                                 | INS: Search Subjects                            |
      | Back Office->Events                                                       | INS: Search Events                              |
      | Back Office->Operations                                                   | Operation Search                                |
      | Back Office->Policies                                                     | Insurance Investigator: Policy Search           |

      | Dashboards->Alerts Dashboard                                              | INS: Alerts Dashboard                           |