#mvn clean verify -Dtags="@15" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@15
@WLM
@Permissions
@WLM
@Screens
@BasePlat
@MainMenu

Feature: 15 Main Menu Negative

  Background:
    Given I open NetReveal Environment

  @15-1
  @Visibility
  @Negative
  @CreateAlertScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-1 Verify that logged user cannot see Create Alert screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "My Work->My Alerts->Create Alert"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |
      | WLM Real-Time L1 Supervisor                   |

  @15-2
  @Visibility
  @Negative
  @PerformanceProcedures
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-2 Verify that logged user cannot see Performance procedures menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Performance procedures"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-3
  @Visibility
  @Negative
  @AllEFiles
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-3 Verify that logged user can't see All E-Files menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Group Work->All E-Files"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-4
  @Visibility
  @Negative
  @EventsScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-4 Verify that logged user can't see Events screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Back Office->Events"
    And I log out
    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-5
  @Visibility
  @Negative
  @CardsScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-5 Verify that logged user can't see Cards screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Back Office->Cards"
    And I log out
    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-6
  @Visibility
  @Negative
  @AllMinorGroupsScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-6 Verify that logged user can't see All Minor Groups screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Group Work->All Minor Groups"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-7
  @Visibility
  @Negative
  @MyMinorGroupsScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-7 Verify that logged user can't see My Minor Groups screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "My Work->My Minor Groups"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-8
  @Visibility
  @Negative
  @CommandAndControl
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-8 Verify that logged user can't see Command And Control menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Command And Control"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-9
  @Negative
  @DisclosuresHomeScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-9 Verify that logged user can't see Disclosures: Home screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Group Work->Disclosures: Home"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-10
  @Visibility
  @Negative
  @AllDisclosuresScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-10 Verify that logged user can't see All Disclosures screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Group Work->All Disclosures"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-11
  @Visibility
  @Negative
  @MyDisclosures
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-11 Verify that logged user can't see My Disclosures menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "My Work->My Disclosures"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-12
  @Visibility
  @Negative
  @AllCasesScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-12 Verify that logged user can't see All Cases screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Group Work->All Cases"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-13
  @Visibility
  @Negative
  @MyCasesScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-13 Verify that logged user can't see My Cases in menu
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "My Work->My Cases"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-14
  @Visibility
  @Negative
  @QueuingAndRouting
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-14 Verify that logged user can't see Queuing and Routing menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Administration->Queuing and Routing"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-15
  @Visibility
  @Negative
  @Dashboards
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-15 Verify that logged user can't see Dashboards menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Dashboards"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @ignore
  @15-16
  @P2
  @AML
  @Visibility
  @Screens
  @Permissions
  @Negative
  @Functional
  Scenario Outline: 15-16 Verify that logged user with <User Role> role can't see <Menu Item> menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "<Menu Item>"
    And I log out

  @EBE000320-1520
  @1036-Workflows
  @AllAlertsScreen
  @MyAlertsScreen
  @KeyActionsSection
    Examples:
      | User Role                              | Menu Item              |
      | System Administration                  | Group Work->All Alerts |
      | System Administration                  | Group Work->All Cases  |
      | System Administration                  | My Work->My Alerts     |
      | System Administration                  | My Work->My Cases      |

      | User Administration                    | Group Work->All Alerts |
      | User Administration                    | Group Work->All Cases  |
      | User Administration                    | My Work->My Alerts     |
      | User Administration                    | My Work->My Cases      |

      | Administration Role                    | Group Work->All Alerts |
      | Administration Role                    | Group Work->All Cases  |
      | Administration Role                    | My Work->My Alerts     |
      | Administration Role                    | My Work->My Cases      |

      | Enterprise Investigation Administrator | Group Work->All Alerts |
      | Enterprise Investigation Administrator | Group Work->All Cases  |
      | Enterprise Investigation Administrator | My Work->My Alerts     |
      | Enterprise Investigation Administrator | My Work->My Cases      |

      | Nordea Local Administrator             | Group Work->All Alerts |
      | Nordea Local Administrator             | Group Work->All Cases  |
      | Nordea Local Administrator             | My Work->My Alerts     |
      | Nordea Local Administrator             | My Work->My Cases      |

      | Command and Control Report Builder     | Group Work->All Alerts |
      | Command and Control Report Builder     | Group Work->All Cases  |
      | Command and Control Report Builder     | My Work->My Alerts     |
      | Command and Control Report Builder     | My Work->My Cases      |

      | Command and Control Administrator      | Group Work->All Alerts |
      | Command and Control Administrator      | Group Work->All Cases  |
      | Command and Control Administrator      | My Work->My Alerts     |
      | Command and Control Administrator      | My Work->My Cases      |

      | Scenario Manager Lists - Denmark       | Group Work->All Alerts |
      | Scenario Manager Lists - Denmark       | Group Work->All Cases  |
      | Scenario Manager Lists - Denmark       | My Work->My Alerts     |
      | Scenario Manager Lists - Denmark       | My Work->My Cases      |

      | AML Scenario Manager                   | Group Work->All Alerts |
      | AML Scenario Manager                   | Group Work->All Cases  |
      | AML Scenario Manager                   | My Work->My Alerts     |
      | AML Scenario Manager                   | My Work->My Cases      |

  @SEPAL1Investigator
  @EBE000320-1630
    Examples:
      | User Role           | Menu Item                                  |
      | TSS L1 Investigator | My Work->My Alerts->Create Alert           |
      | TSS L1 Investigator | My Work->Get Next Alert                    |
      | TSS L1 Investigator | My Work->My Minor Groups                   |
      | TSS L1 Investigator | My Work->My Tasks                          |
      | TSS L1 Investigator | My Work->My Delegated Tasks                |
      | TSS L1 Investigator | My Work->My Notifications                  |
      | TSS L1 Investigator | My Work->My Disclosures                    |
      | TSS L1 Investigator | Group Work->Alerting Subjects              |
      | TSS L1 Investigator | Group Work->All Minor Groups               |
      | TSS L1 Investigator | Group Work->All Disclosures                |
      | TSS L1 Investigator | Back Office                                |
      | TSS L1 Investigator | Dashboards                                 |
      | TSS L1 Investigator | Administration                             |
      | TSS L1 Investigator | Application Builder                        |
      | TSS L1 Investigator | Workflow Configurator                      |
      | TSS L1 Investigator | Watchlist Manager                          |
      | TSS L1 Investigator | Scenario Manager                           |
      | TSS L1 Investigator | Scenario Manager - AML Suspicious Activity |
      | TSS L1 Investigator | Scenario Manager - CDD                     |
      | TSS L1 Investigator | Scenario Manager - Correspondent Banking   |
      | TSS L1 Investigator | Services Manager                           |
      | TSS L1 Investigator | Command And Control                        |
      | TSS L1 Investigator | Optimization                               |
      | TSS L1 Investigator | Performance procedures                     |

  @SEPAL1Investigator
  @EBE000320-1652
    Examples:
      | User Role                    | Menu Item                                  |
      | TSS L1 Investigator DK group | My Work->My Alerts->Create Alert           |
      | TSS L1 Investigator DK group | My Work->Get Next Alert                    |
      | TSS L1 Investigator DK group | My Work->My Minor Groups                   |
      | TSS L1 Investigator DK group | My Work->My Tasks                          |
      | TSS L1 Investigator DK group | My Work->My Delegated Tasks                |
      | TSS L1 Investigator DK group | My Work->My Notifications                  |
      | TSS L1 Investigator DK group | My Work->My Disclosures                    |
      | TSS L1 Investigator DK group | Group Work->Alerting Subjects              |
      | TSS L1 Investigator DK group | Group Work->All Minor Groups               |
      | TSS L1 Investigator DK group | Group Work->All Disclosures                |
      | TSS L1 Investigator DK group | Back Office                                |
      | TSS L1 Investigator DK group | Dashboards                                 |
      | TSS L1 Investigator DK group | Administration                             |
      | TSS L1 Investigator DK group | Application Builder                        |
      | TSS L1 Investigator DK group | Workflow Configurator                      |
      | TSS L1 Investigator DK group | Watchlist Manager                          |
      | TSS L1 Investigator DK group | Scenario Manager                           |
      | TSS L1 Investigator DK group | Scenario Manager - AML Suspicious Activity |
      | TSS L1 Investigator DK group | Scenario Manager - CDD                     |
      | TSS L1 Investigator DK group | Scenario Manager - Correspondent Banking   |
      | TSS L1 Investigator DK group | Services Manager                           |
      | TSS L1 Investigator DK group | Command And Control                        |
      | TSS L1 Investigator DK group | Optimization                               |
      | TSS L1 Investigator DK group | Performance procedures                     |

  @SEPAL1Trainee
  @EBE000320-1630
    Examples:
      | User Role      | Menu Item                                  |
      | TSS L1 Trainee | My Work->My Alerts->Create Alert           |
      | TSS L1 Trainee | My Work->Get Next Alert                    |
      | TSS L1 Trainee | My Work->My Minor Groups                   |
      | TSS L1 Trainee | My Work->My Tasks                          |
      | TSS L1 Trainee | My Work->My Delegated Tasks                |
      | TSS L1 Trainee | My Work->My Notifications                  |
      | TSS L1 Trainee | My Work->My Disclosures                    |
      | TSS L1 Trainee | Group Work->Alerting Subjects              |
      | TSS L1 Trainee | Group Work->All Minor Groups               |
      | TSS L1 Trainee | Group Work->All Disclosures                |
      | TSS L1 Trainee | Back Office                                |
      | TSS L1 Trainee | Dashboards                                 |
      | TSS L1 Trainee | Administration                             |
      | TSS L1 Trainee | Application Builder                        |
      | TSS L1 Trainee | Workflow Configurator                      |
      | TSS L1 Trainee | Watchlist Manager                          |
      | TSS L1 Trainee | Scenario Manager                           |
      | TSS L1 Trainee | Scenario Manager - AML Suspicious Activity |
      | TSS L1 Trainee | Scenario Manager - CDD                     |
      | TSS L1 Trainee | Scenario Manager - Correspondent Banking   |
      | TSS L1 Trainee | Services Manager                           |
      | TSS L1 Trainee | Command And Control                        |
      | TSS L1 Trainee | Optimization                               |
      | TSS L1 Trainee | Performance procedures                     |

  @SEPAL1Trainee
  @EBE000320-1652
    Examples:
      | User Role               | Menu Item                                  |
      | TSS L1 Trainee DK group | My Work->My Alerts->Create Alert           |
      | TSS L1 Trainee DK group | My Work->Get Next Alert                    |
      | TSS L1 Trainee DK group | My Work->My Minor Groups                   |
      | TSS L1 Trainee DK group | My Work->My Tasks                          |
      | TSS L1 Trainee DK group | My Work->My Delegated Tasks                |
      | TSS L1 Trainee DK group | My Work->My Notifications                  |
      | TSS L1 Trainee DK group | My Work->My Disclosures                    |
      | TSS L1 Trainee DK group | Group Work->Alerting Subjects              |
      | TSS L1 Trainee DK group | Group Work->All Minor Groups               |
      | TSS L1 Trainee DK group | Group Work->All Disclosures                |
      | TSS L1 Trainee DK group | Back Office                                |
      | TSS L1 Trainee DK group | Dashboards                                 |
      | TSS L1 Trainee DK group | Administration                             |
      | TSS L1 Trainee DK group | Application Builder                        |
      | TSS L1 Trainee DK group | Workflow Configurator                      |
      | TSS L1 Trainee DK group | Watchlist Manager                          |
      | TSS L1 Trainee DK group | Scenario Manager                           |
      | TSS L1 Trainee DK group | Scenario Manager - AML Suspicious Activity |
      | TSS L1 Trainee DK group | Scenario Manager - CDD                     |
      | TSS L1 Trainee DK group | Scenario Manager - Correspondent Banking   |
      | TSS L1 Trainee DK group | Services Manager                           |
      | TSS L1 Trainee DK group | Command And Control                        |
      | TSS L1 Trainee DK group | Optimization                               |

  @SEPAL1Supervisor
  @EBE000320-1630
    Examples:
      | User Role         | Menu Item                                                  |
      | TSS L1 Supervisor | Back Office                                                |
      | TSS L1 Supervisor | Application Builder                                        |
      | TSS L1 Supervisor | Workflow Configurator                                      |
      | TSS L1 Supervisor | Watchlist Manager                                          |
      | TSS L1 Supervisor | Scenario Manager                                           |
      | TSS L1 Supervisor | Scenario Manager - AML Suspicious Activity                 |
      | TSS L1 Supervisor | Scenario Manager - CDD                                     |
      | TSS L1 Supervisor | Scenario Manager - Correspondent Banking                   |
      | TSS L1 Supervisor | Services Manager                                           |
      | TSS L1 Supervisor | Optimization                                               |
      | TSS L1 Supervisor | Performance procedures                                     |
      | TSS L1 Supervisor | My Work->My Alerts                                         |
      | TSS L1 Supervisor | My Work->Get Next Alert                                    |
      | TSS L1 Supervisor | My Work->Get Next TF Alert                                 |
      | TSS L1 Supervisor | My Work->My Cases                                          |
      | TSS L1 Supervisor | My Work->My Minor Groups                                   |
      | TSS L1 Supervisor | My Work->My Tasks                                          |
      | TSS L1 Supervisor | My Work->My Delegated Tasks                                |
      | TSS L1 Supervisor | My Work->My Notifications                                  |
      | TSS L1 Supervisor | My Work->My Disclosures                                    |
      | TSS L1 Supervisor | Group Work->Alerting Subjects                              |
      | TSS L1 Supervisor | Group Work->All Minor Groups                               |
      | TSS L1 Supervisor | Group Work->All Disclosures                                |
      | TSS L1 Supervisor | Group Work->All Cases                                      |
      | TSS L1 Supervisor | Dashboards->Customer Risk Dashboard                        |
      | TSS L1 Supervisor | Dashboards->Alerts Dashboard                               |
      | TSS L1 Supervisor | Dashboards->Sanction & PEP MIS Alerts                      |
      | TSS L1 Supervisor | Administration->Queuing and Routing->Manage Workflow Rules |
      | TSS L1 Supervisor | Administration->Queuing and Routing->Manage Expressions    |
      | TSS L1 Supervisor | Administration->Queuing and Routing->Import Configuration  |
      | TSS L1 Supervisor | Administration->Queuing and Routing->Export Configuration  |
      | TSS L1 Supervisor | Administration->Auditing->Audit Configuration              |
      | TSS L1 Supervisor | Administration->Auditing->User Summary                     |
      | TSS L1 Supervisor | Administration->Auditing->Permission Analysis              |
      | TSS L1 Supervisor | Administration->Auditing->Role Analysis                    |
      | TSS L1 Supervisor | Administration->Operations->System Metrics                 |
      | TSS L1 Supervisor | Administration->Operations->Server States                  |
      | TSS L1 Supervisor | Administration->Operations->User Activity Traces           |
      | TSS L1 Supervisor | Administration->Operations->Tracing Parameters             |
      | TSS L1 Supervisor | Administration->Operations->Database Release History       |
      | TSS L1 Supervisor | Administration->Operations->Login Notices                  |
      | TSS L1 Supervisor | Administration->Authentication                             |
      | TSS L1 Supervisor | Administration->User Monitoring                            |
      | TSS L1 Supervisor | Administration->Authorisation                              |
      | TSS L1 Supervisor | Administration->Security                                   |
      | TSS L1 Supervisor | Administration->Session Management                         |
      | TSS L1 Supervisor | Administration->Scheduler                                  |
      | TSS L1 Supervisor | Administration->Connectivity                               |
      | TSS L1 Supervisor | Administration->Maintenance                                |
      | TSS L1 Supervisor | Administration->System                                     |
      | TSS L1 Supervisor | Administration->Config Management                          |
      | TSS L1 Supervisor | Administration->Batch Process Monitor                      |

  @SEPAL1Supervisor
  @EBE000320-1652
  @EBE000320-2287Regression
    Examples:
      | User Role                  | Menu Item                                                  |
      | TSS L1 Supervisor DK group | Back Office                                                |
      | TSS L1 Supervisor DK group | Application Builder                                        |
      | TSS L1 Supervisor DK group | Workflow Configurator                                      |
      | TSS L1 Supervisor DK group | Watchlist Manager                                          |
      | TSS L1 Supervisor DK group | Scenario Manager                                           |
      | TSS L1 Supervisor DK group | Scenario Manager - AML Suspicious Activity                 |
      | TSS L1 Supervisor DK group | Scenario Manager - CDD                                     |
      | TSS L1 Supervisor DK group | Scenario Manager - Correspondent Banking                   |
      | TSS L1 Supervisor DK group | Services Manager                                           |
      | TSS L1 Supervisor DK group | Optimization                                               |
      | TSS L1 Supervisor DK group | Performance procedures                                     |
      | TSS L1 Supervisor DK group | My Work->My Alerts                                         |
      | TSS L1 Supervisor DK group | My Work->Get Next Alert                                    |
      | TSS L1 Supervisor DK group | My Work->Get Next TF Alert                                 |
      | TSS L1 Supervisor DK group | My Work->My Cases                                          |
      | TSS L1 Supervisor DK group | My Work->My Minor Groups                                   |
      | TSS L1 Supervisor DK group | My Work->My Tasks                                          |
      | TSS L1 Supervisor DK group | My Work->My Delegated Tasks                                |
      | TSS L1 Supervisor DK group | My Work->My Notifications                                  |
      | TSS L1 Supervisor DK group | My Work->My Disclosures                                    |
      | TSS L1 Supervisor DK group | Group Work->Alerting Subjects                              |
      | TSS L1 Supervisor DK group | Group Work->All Minor Groups                               |
      | TSS L1 Supervisor DK group | Group Work->All Disclosures                                |
      | TSS L1 Supervisor DK group | Group Work->All Cases                                      |
      | TSS L1 Supervisor DK group | Dashboards->Customer Risk Dashboard                        |
      | TSS L1 Supervisor DK group | Dashboards->Alerts Dashboard                               |
      | TSS L1 Supervisor DK group | Dashboards->Sanction & PEP MIS Alerts                      |
      | TSS L1 Supervisor DK group | Administration->Queuing and Routing->Manage Workflow Rules |
      | TSS L1 Supervisor DK group | Administration->Queuing and Routing->Manage Expressions    |
      | TSS L1 Supervisor DK group | Administration->Queuing and Routing->Import Configuration  |
      | TSS L1 Supervisor DK group | Administration->Queuing and Routing->Export Configuration  |
      | TSS L1 Supervisor DK group | Administration->Auditing->Audit Configuration              |
      | TSS L1 Supervisor DK group | Administration->Auditing->User Summary                     |
      | TSS L1 Supervisor DK group | Administration->Auditing->Permission Analysis              |
      | TSS L1 Supervisor DK group | Administration->Auditing->Role Analysis                    |
      | TSS L1 Supervisor DK group | Administration->Operations->System Metrics                 |
      | TSS L1 Supervisor DK group | Administration->Operations->Server States                  |
      | TSS L1 Supervisor DK group | Administration->Operations->User Activity Traces           |
      | TSS L1 Supervisor DK group | Administration->Operations->Tracing Parameters             |
      | TSS L1 Supervisor DK group | Administration->Operations->Database Release History       |
      | TSS L1 Supervisor DK group | Administration->Operations->Login Notices                  |
      | TSS L1 Supervisor DK group | Administration->Authentication                             |
      | TSS L1 Supervisor DK group | Administration->User Monitoring                            |
      | TSS L1 Supervisor DK group | Administration->Authorisation                              |
      | TSS L1 Supervisor DK group | Administration->Security                                   |
      | TSS L1 Supervisor DK group | Administration->Session Management                         |
      | TSS L1 Supervisor DK group | Administration->Scheduler                                  |
      | TSS L1 Supervisor DK group | Administration->Connectivity                               |
      | TSS L1 Supervisor DK group | Administration->Maintenance                                |
      | TSS L1 Supervisor DK group | Administration->System                                     |
      | TSS L1 Supervisor DK group | Administration->Config Management                          |
      | TSS L1 Supervisor DK group | Administration->Batch Process Monitor                      |

  @SEPAL2Investigator
  @EBE000320-1630
    Examples:
      | User Role           | Menu Item                                  |
      | TSS L2 Investigator | Dashboards                                 |
      | TSS L2 Investigator | Administration                             |
      | TSS L2 Investigator | Application Builder                        |
      | TSS L2 Investigator | Workflow Configurator                      |
      | TSS L2 Investigator | Watchlist Manager                          |
      | TSS L2 Investigator | Scenario Manager                           |
      | TSS L2 Investigator | Scenario Manager - AML Suspicious Activity |
      | TSS L2 Investigator | Scenario Manager - CDD                     |
      | TSS L2 Investigator | Scenario Manager - Correspondent Banking   |
      | TSS L2 Investigator | Services Manager                           |
      | TSS L2 Investigator | Command And Control                        |
      | TSS L2 Investigator | Optimization                               |
      | TSS L2 Investigator | Performance procedures                     |
      | TSS L2 Investigator | My Work->My Alerts->Create Alert           |
      | TSS L2 Investigator | My Work->Get Next Alert                    |
      | TSS L2 Investigator | My Work->My Minor Groups                   |
      | TSS L2 Investigator | My Work->My Delegated Tasks                |
      | TSS L2 Investigator | My Work->My Disclosures                    |
      | TSS L2 Investigator | Group Work->Alerting Subjects              |
      | TSS L2 Investigator | Group Work->All Minor Groups               |
      | TSS L2 Investigator | Group Work->All Disclosures                |
      | TSS L2 Investigator | Back Office->Subjects->Counterparties      |
      | TSS L2 Investigator | Back Office->Accounts                      |
      | TSS L2 Investigator | Back Office->Transactions                  |
      | TSS L2 Investigator | Back Office->Cards                         |
      | TSS L2 Investigator | Back Office->Events                        |
      | TSS L2 Investigator | Back Office->Web Events                    |
      | TSS L2 Investigator | Back Office->Applications                  |

  @SEPAL2Investigator
  @EBE000320-1652
    Examples:
      | User Role                    | Menu Item                                  |
      | TSS L2 Investigator DK group | Dashboards                                 |
      | TSS L2 Investigator DK group | Administration                             |
      | TSS L2 Investigator DK group | Application Builder                        |
      | TSS L2 Investigator DK group | Workflow Configurator                      |
      | TSS L2 Investigator DK group | Watchlist Manager                          |
      | TSS L2 Investigator DK group | Scenario Manager                           |
      | TSS L2 Investigator DK group | Scenario Manager - AML Suspicious Activity |
      | TSS L2 Investigator DK group | Scenario Manager - CDD                     |
      | TSS L2 Investigator DK group | Scenario Manager - Correspondent Banking   |
      | TSS L2 Investigator DK group | Services Manager                           |
      | TSS L2 Investigator DK group | Command And Control                        |
      | TSS L2 Investigator DK group | Optimization                               |
      | TSS L2 Investigator DK group | Performance procedures                     |
      | TSS L2 Investigator DK group | My Work->My Alerts->Create Alert           |
      | TSS L2 Investigator DK group | My Work->Get Next Alert                    |
      | TSS L2 Investigator DK group | My Work->My Minor Groups                   |
      | TSS L2 Investigator DK group | My Work->My Delegated Tasks                |
      | TSS L2 Investigator DK group | My Work->My Disclosures                    |
      | TSS L2 Investigator DK group | Group Work->Alerting Subjects              |
      | TSS L2 Investigator DK group | Group Work->All Minor Groups               |
      | TSS L2 Investigator DK group | Group Work->All Disclosures                |
      | TSS L2 Investigator DK group | Back Office->Subjects->Counterparties      |
      | TSS L2 Investigator DK group | Back Office->Accounts                      |
      | TSS L2 Investigator DK group | Back Office->Transactions                  |
      | TSS L2 Investigator DK group | Back Office->Cards                         |
      | TSS L2 Investigator DK group | Back Office->Events                        |
      | TSS L2 Investigator DK group | Back Office->Web Events                    |
      | TSS L2 Investigator DK group | Back Office->Applications                  |

  @SEPAL2Trainee
  @EBE000320-1630
    Examples:
      | User Role      | Menu Item                                  |
      | TSS L2 Trainee | Dashboards                                 |
      | TSS L2 Trainee | Administration                             |
      | TSS L2 Trainee | Application Builder                        |
      | TSS L2 Trainee | Workflow Configurator                      |
      | TSS L2 Trainee | Watchlist Manager                          |
      | TSS L2 Trainee | Scenario Manager                           |
      | TSS L2 Trainee | Scenario Manager - AML Suspicious Activity |
      | TSS L2 Trainee | Scenario Manager - CDD                     |
      | TSS L2 Trainee | Scenario Manager - Correspondent Banking   |
      | TSS L2 Trainee | Services Manager                           |
      | TSS L2 Trainee | Command And Control                        |
      | TSS L2 Trainee | Optimization                               |
      | TSS L2 Trainee | Performance procedures                     |
      | TSS L2 Trainee | My Work->My Alerts->Create Alert           |
      | TSS L2 Trainee | My Work->Get Next Alert                    |
      | TSS L2 Trainee | My Work->My Minor Groups                   |
      | TSS L2 Trainee | My Work->My Delegated Tasks                |
      | TSS L2 Trainee | My Work->My Disclosures                    |
      | TSS L2 Trainee | Group Work->Alerting Subjects              |
      | TSS L2 Trainee | Group Work->All Minor Groups               |
      | TSS L2 Trainee | Group Work->All Disclosures                |
      | TSS L2 Trainee | Back Office->Subjects->Counterparties      |
      | TSS L2 Trainee | Back Office->Accounts                      |
      | TSS L2 Trainee | Back Office->Transactions                  |
      | TSS L2 Trainee | Back Office->Cards                         |
      | TSS L2 Trainee | Back Office->Events                        |
      | TSS L2 Trainee | Back Office->Web Events                    |
      | TSS L2 Trainee | Back Office->Applications                  |

  @SEPAL2Trainee
  @EBE000320-1652
    Examples:
      | User Role               | Menu Item                                  |
      | TSS L2 Trainee DK group | Dashboards                                 |
      | TSS L2 Trainee DK group | Administration                             |
      | TSS L2 Trainee DK group | Application Builder                        |
      | TSS L2 Trainee DK group | Workflow Configurator                      |
      | TSS L2 Trainee DK group | Watchlist Manager                          |
      | TSS L2 Trainee DK group | Scenario Manager                           |
      | TSS L2 Trainee DK group | Scenario Manager - AML Suspicious Activity |
      | TSS L2 Trainee DK group | Scenario Manager - CDD                     |
      | TSS L2 Trainee DK group | Scenario Manager - Correspondent Banking   |
      | TSS L2 Trainee DK group | Services Manager                           |
      | TSS L2 Trainee DK group | Command And Control                        |
      | TSS L2 Trainee DK group | Optimization                               |
      | TSS L2 Trainee DK group | Performance procedures                     |
      | TSS L2 Trainee DK group | My Work->My Alerts->Create Alert           |
      | TSS L2 Trainee DK group | My Work->Get Next Alert                    |
      | TSS L2 Trainee DK group | My Work->My Minor Groups                   |
      | TSS L2 Trainee DK group | My Work->My Delegated Tasks                |
      | TSS L2 Trainee DK group | My Work->My Disclosures                    |
      | TSS L2 Trainee DK group | Group Work->Alerting Subjects              |
      | TSS L2 Trainee DK group | Group Work->All Minor Groups               |
      | TSS L2 Trainee DK group | Group Work->All Disclosures                |
      | TSS L2 Trainee DK group | Back Office->Subjects->Counterparties      |
      | TSS L2 Trainee DK group | Back Office->Accounts                      |
      | TSS L2 Trainee DK group | Back Office->Transactions                  |
      | TSS L2 Trainee DK group | Back Office->Cards                         |
      | TSS L2 Trainee DK group | Back Office->Events                        |
      | TSS L2 Trainee DK group | Back Office->Web Events                    |
      | TSS L2 Trainee DK group | Back Office->Applications                  |

  @SEPAL2Supervisor
  @EBE000320-1630
    Examples:
      | User Role         | Menu Item                                                  |
      | TSS L2 Supervisor | Back Office                                                |
      | TSS L2 Supervisor | Application Builder                                        |
      | TSS L2 Supervisor | Workflow Configurator                                      |
      | TSS L2 Supervisor | Watchlist Manager                                          |
      | TSS L2 Supervisor | Scenario Manager                                           |
      | TSS L2 Supervisor | Scenario Manager - AML Suspicious Activity                 |
      | TSS L2 Supervisor | Scenario Manager - CDD                                     |
      | TSS L2 Supervisor | Scenario Manager - Correspondent Banking                   |
      | TSS L2 Supervisor | Services Manager                                           |
      | TSS L2 Supervisor | Optimization                                               |
      | TSS L2 Supervisor | Performance procedures                                     |
      | TSS L2 Supervisor | My Work->My Alerts                                         |
      | TSS L2 Supervisor | My Work->Get Next Alert                                    |
      | TSS L2 Supervisor | My Work->Get Next TF Alert                                 |
      | TSS L2 Supervisor | My Work->My Cases                                          |
      | TSS L2 Supervisor | My Work->My Minor Groups                                   |
      | TSS L2 Supervisor | My Work->My Disclosures                                    |
      | TSS L2 Supervisor | Group Work->Alerting Subjects                              |
      | TSS L2 Supervisor | Group Work->All Minor Groups                               |
      | TSS L2 Supervisor | Group Work->All Disclosures                                |
      | TSS L2 Supervisor | Group Work->All Cases                                      |
      | TSS L2 Supervisor | Dashboards->Customer Risk Dashboard                        |
      | TSS L2 Supervisor | Dashboards->Alerts Dashboard                               |
      | TSS L2 Supervisor | Dashboards->Sanction & PEP MIS Alerts                      |
      | TSS L2 Supervisor | Administration->Queuing and Routing->Manage Workflow Rules |
      | TSS L2 Supervisor | Administration->Queuing and Routing->Manage Expressions    |
      | TSS L2 Supervisor | Administration->Queuing and Routing->Import Configuration  |
      | TSS L2 Supervisor | Administration->Queuing and Routing->Export Configuration  |
      | TSS L2 Supervisor | Administration->Auditing->Audit Configuration              |
      | TSS L2 Supervisor | Administration->Auditing->User Summary                     |
      | TSS L2 Supervisor | Administration->Auditing->Permission Analysis              |
      | TSS L2 Supervisor | Administration->Auditing->Role Analysis                    |
      | TSS L2 Supervisor | Administration->Operations->System Metrics                 |
      | TSS L2 Supervisor | Administration->Operations->Server States                  |
      | TSS L2 Supervisor | Administration->Operations->User Activity Traces           |
      | TSS L2 Supervisor | Administration->Operations->Tracing Parameters             |
      | TSS L2 Supervisor | Administration->Operations->Database Release History       |
      | TSS L2 Supervisor | Administration->Operations->Login Notices                  |
      | TSS L2 Supervisor | Administration->Authentication                             |
      | TSS L2 Supervisor | Administration->User Monitoring                            |
      | TSS L2 Supervisor | Administration->Authorisation                              |
      | TSS L2 Supervisor | Administration->Security                                   |
      | TSS L2 Supervisor | Administration->Session Management                         |
      | TSS L2 Supervisor | Administration->Scheduler                                  |
      | TSS L2 Supervisor | Administration->Connectivity                               |
      | TSS L2 Supervisor | Administration->Maintenance                                |
      | TSS L2 Supervisor | Administration->System                                     |
      | TSS L2 Supervisor | Administration->Config Management                          |
      | TSS L2 Supervisor | Administration->Batch Process Monitor                      |

  @SEPAL2Supervisor
  @EBE000320-1652
  @EBE000320-2287Regression
    Examples:
      | User Role                  | Menu Item                                                  |
      | TSS L2 Supervisor DK group | Back Office                                                |
      | TSS L2 Supervisor DK group | Application Builder                                        |
      | TSS L2 Supervisor DK group | Workflow Configurator                                      |
      | TSS L2 Supervisor DK group | Watchlist Manager                                          |
      | TSS L2 Supervisor DK group | Scenario Manager                                           |
      | TSS L2 Supervisor DK group | Scenario Manager - AML Suspicious Activity                 |
      | TSS L2 Supervisor DK group | Scenario Manager - CDD                                     |
      | TSS L2 Supervisor DK group | Scenario Manager - Correspondent Banking                   |
      | TSS L2 Supervisor DK group | Services Manager                                           |
      | TSS L2 Supervisor DK group | Optimization                                               |
      | TSS L2 Supervisor DK group | Performance procedures                                     |
      | TSS L2 Supervisor DK group | My Work->My Alerts                                         |
      | TSS L2 Supervisor DK group | My Work->Get Next Alert                                    |
      | TSS L2 Supervisor DK group | My Work->Get Next TF Alert                                 |
      | TSS L2 Supervisor DK group | My Work->My Cases                                          |
      | TSS L2 Supervisor DK group | My Work->My Minor Groups                                   |
      | TSS L2 Supervisor DK group | My Work->My Disclosures                                    |
      | TSS L2 Supervisor DK group | Group Work->Alerting Subjects                              |
      | TSS L2 Supervisor DK group | Group Work->All Minor Groups                               |
      | TSS L2 Supervisor DK group | Group Work->All Disclosures                                |
      | TSS L2 Supervisor DK group | Group Work->All Cases                                      |
      | TSS L2 Supervisor DK group | Dashboards->Customer Risk Dashboard                        |
      | TSS L2 Supervisor DK group | Dashboards->Alerts Dashboard                               |
      | TSS L2 Supervisor DK group | Dashboards->Sanction & PEP MIS Alerts                      |
      | TSS L2 Supervisor DK group | Administration->Queuing and Routing->Manage Workflow Rules |
      | TSS L2 Supervisor DK group | Administration->Queuing and Routing->Manage Expressions    |
      | TSS L2 Supervisor DK group | Administration->Queuing and Routing->Import Configuration  |
      | TSS L2 Supervisor DK group | Administration->Queuing and Routing->Export Configuration  |
      | TSS L2 Supervisor DK group | Administration->Auditing->Audit Configuration              |
      | TSS L2 Supervisor DK group | Administration->Auditing->User Summary                     |
      | TSS L2 Supervisor DK group | Administration->Auditing->Permission Analysis              |
      | TSS L2 Supervisor DK group | Administration->Auditing->Role Analysis                    |
      | TSS L2 Supervisor DK group | Administration->Operations->System Metrics                 |
      | TSS L2 Supervisor DK group | Administration->Operations->Server States                  |
      | TSS L2 Supervisor DK group | Administration->Operations->User Activity Traces           |
      | TSS L2 Supervisor DK group | Administration->Operations->Tracing Parameters             |
      | TSS L2 Supervisor DK group | Administration->Operations->Database Release History       |
      | TSS L2 Supervisor DK group | Administration->Operations->Login Notices                  |
      | TSS L2 Supervisor DK group | Administration->Authentication                             |
      | TSS L2 Supervisor DK group | Administration->User Monitoring                            |
      | TSS L2 Supervisor DK group | Administration->Authorisation                              |
      | TSS L2 Supervisor DK group | Administration->Security                                   |
      | TSS L2 Supervisor DK group | Administration->Session Management                         |
      | TSS L2 Supervisor DK group | Administration->Scheduler                                  |
      | TSS L2 Supervisor DK group | Administration->Connectivity                               |
      | TSS L2 Supervisor DK group | Administration->Maintenance                                |
      | TSS L2 Supervisor DK group | Administration->System                                     |
      | TSS L2 Supervisor DK group | Administration->Config Management                          |
      | TSS L2 Supervisor DK group | Administration->Batch Process Monitor                      |

  @SEPAL3SanctionInvestigator
  @EBE000320-1630
    Examples:
      | User Role                    | Menu Item                                  |
      | TSS L3 Sanction Investigator | Dashboards                                 |
      | TSS L3 Sanction Investigator | Administration                             |
      | TSS L3 Sanction Investigator | Application Builder                        |
      | TSS L3 Sanction Investigator | Workflow Configurator                      |
      | TSS L3 Sanction Investigator | Watchlist Manager                          |
      | TSS L3 Sanction Investigator | Scenario Manager                           |
      | TSS L3 Sanction Investigator | Scenario Manager - AML Suspicious Activity |
      | TSS L3 Sanction Investigator | Scenario Manager - CDD                     |
      | TSS L3 Sanction Investigator | Scenario Manager - Correspondent Banking   |
      | TSS L3 Sanction Investigator | Services Manager                           |
      | TSS L3 Sanction Investigator | Command And Control                        |
      | TSS L3 Sanction Investigator | Optimization                               |
      | TSS L3 Sanction Investigator | Performance procedures                     |
      | TSS L3 Sanction Investigator | My Work->My Alerts->Create Alert           |
      | TSS L3 Sanction Investigator | My Work->Get Next Alert                    |
      | TSS L3 Sanction Investigator | My Work->My Minor Groups                   |
      | TSS L3 Sanction Investigator | My Work->My Delegated Tasks                |
      | TSS L3 Sanction Investigator | My Work->My Disclosures                    |
      | TSS L3 Sanction Investigator | Group Work->Alerting Subjects              |
      | TSS L3 Sanction Investigator | Group Work->All Minor Groups               |
      | TSS L3 Sanction Investigator | Group Work->All Disclosures                |
      | TSS L3 Sanction Investigator | Back Office->Subjects->Counterparties      |
      | TSS L3 Sanction Investigator | Back Office->Accounts                      |
      | TSS L3 Sanction Investigator | Back Office->Transactions                  |
      | TSS L3 Sanction Investigator | Back Office->Cards                         |
      | TSS L3 Sanction Investigator | Back Office->Events                        |
      | TSS L3 Sanction Investigator | Back Office->Web Events                    |
      | TSS L3 Sanction Investigator | Back Office->Applications                  |
      | TSS L3 Sanction Investigator | My Work->Get Next TF Alert                 |

  @SEPAL3SanctionInvestigator
  @EBE000320-1652
    Examples:
      | User Role                                     | Menu Item                                  |
      | Sanctions Response Unit Investigator DK group | Dashboards                                 |
      | Sanctions Response Unit Investigator DK group | Administration                             |
      | Sanctions Response Unit Investigator DK group | Application Builder                        |
      | Sanctions Response Unit Investigator DK group | Workflow Configurator                      |
      | Sanctions Response Unit Investigator DK group | Watchlist Manager                          |
      | Sanctions Response Unit Investigator DK group | Scenario Manager                           |
      | Sanctions Response Unit Investigator DK group | Scenario Manager - AML Suspicious Activity |
      | Sanctions Response Unit Investigator DK group | Scenario Manager - CDD                     |
      | Sanctions Response Unit Investigator DK group | Scenario Manager - Correspondent Banking   |
      | Sanctions Response Unit Investigator DK group | Services Manager                           |
      | Sanctions Response Unit Investigator DK group | Command And Control                        |
      | Sanctions Response Unit Investigator DK group | Optimization                               |
      | Sanctions Response Unit Investigator DK group | Performance procedures                     |
      | Sanctions Response Unit Investigator DK group | My Work->My Alerts->Create Alert           |
      | Sanctions Response Unit Investigator DK group | My Work->Get Next Alert                    |
      | Sanctions Response Unit Investigator DK group | My Work->My Minor Groups                   |
      | Sanctions Response Unit Investigator DK group | My Work->My Delegated Tasks                |
      | Sanctions Response Unit Investigator DK group | My Work->My Disclosures                    |
      | Sanctions Response Unit Investigator DK group | Group Work->Alerting Subjects              |
      | Sanctions Response Unit Investigator DK group | Group Work->All Minor Groups               |
      | Sanctions Response Unit Investigator DK group | Group Work->All Disclosures                |
      | Sanctions Response Unit Investigator DK group | Back Office->Subjects->Counterparties      |
      | Sanctions Response Unit Investigator DK group | Back Office->Accounts                      |
      | Sanctions Response Unit Investigator DK group | Back Office->Transactions                  |
      | Sanctions Response Unit Investigator DK group | Back Office->Cards                         |
      | Sanctions Response Unit Investigator DK group | Back Office->Events                        |
      | Sanctions Response Unit Investigator DK group | Back Office->Web Events                    |
      | Sanctions Response Unit Investigator DK group | Back Office->Applications                  |
      | Sanctions Response Unit Investigator DK group | My Work->Get Next TF Alert                 |

  @SEPAL3FraudInvestigator
  @EBE000320-1630
    Examples:
      | User Role                 | Menu Item                                  |
      | TSS L3 Fraud Investigator | Dashboards                                 |
      | TSS L3 Fraud Investigator | Administration                             |
      | TSS L3 Fraud Investigator | Application Builder                        |
      | TSS L3 Fraud Investigator | Workflow Configurator                      |
      | TSS L3 Fraud Investigator | Watchlist Manager                          |
      | TSS L3 Fraud Investigator | Scenario Manager                           |
      | TSS L3 Fraud Investigator | Scenario Manager - AML Suspicious Activity |
      | TSS L3 Fraud Investigator | Scenario Manager - CDD                     |
      | TSS L3 Fraud Investigator | Scenario Manager - Correspondent Banking   |
      | TSS L3 Fraud Investigator | Services Manager                           |
      | TSS L3 Fraud Investigator | Command And Control                        |
      | TSS L3 Fraud Investigator | Optimization                               |
      | TSS L3 Fraud Investigator | Performance procedures                     |
      | TSS L3 Fraud Investigator | My Work->My Alerts->Create Alert           |
      | TSS L3 Fraud Investigator | My Work->Get Next Alert                    |
      | TSS L3 Fraud Investigator | My Work->My Minor Groups                   |
      | TSS L3 Fraud Investigator | My Work->My Delegated Tasks                |
      | TSS L3 Fraud Investigator | My Work->My Disclosures                    |
      | TSS L3 Fraud Investigator | Group Work->Alerting Subjects              |
      | TSS L3 Fraud Investigator | Group Work->All Minor Groups               |
      | TSS L3 Fraud Investigator | Group Work->All Disclosures                |
      | TSS L3 Fraud Investigator | Back Office->Subjects->Counterparties      |
      | TSS L3 Fraud Investigator | Back Office->Accounts                      |
      | TSS L3 Fraud Investigator | Back Office->Transactions                  |
      | TSS L3 Fraud Investigator | Back Office->Cards                         |
      | TSS L3 Fraud Investigator | Back Office->Events                        |
      | TSS L3 Fraud Investigator | Back Office->Web Events                    |
      | TSS L3 Fraud Investigator | Back Office->Applications                  |
      | TSS L3 Fraud Investigator | My Work->Get Next TF Alert                 |

  @SEPAL3FraudInvestigator
  @EBE000320-1652
    Examples:
      | User Role                                 | Menu Item                                  |
      | Fraud Response Unit Investigator DK group | Dashboards                                 |
      | Fraud Response Unit Investigator DK group | Administration                             |
      | Fraud Response Unit Investigator DK group | Application Builder                        |
      | Fraud Response Unit Investigator DK group | Workflow Configurator                      |
      | Fraud Response Unit Investigator DK group | Watchlist Manager                          |
      | Fraud Response Unit Investigator DK group | Scenario Manager                           |
      | Fraud Response Unit Investigator DK group | Scenario Manager - AML Suspicious Activity |
      | Fraud Response Unit Investigator DK group | Scenario Manager - CDD                     |
      | Fraud Response Unit Investigator DK group | Scenario Manager - Correspondent Banking   |
      | Fraud Response Unit Investigator DK group | Services Manager                           |
      | Fraud Response Unit Investigator DK group | Command And Control                        |
      | Fraud Response Unit Investigator DK group | Optimization                               |
      | Fraud Response Unit Investigator DK group | Performance procedures                     |
      | Fraud Response Unit Investigator DK group | My Work->My Alerts->Create Alert           |
      | Fraud Response Unit Investigator DK group | My Work->Get Next Alert                    |
      | Fraud Response Unit Investigator DK group | My Work->My Minor Groups                   |
      | Fraud Response Unit Investigator DK group | My Work->My Delegated Tasks                |
      | Fraud Response Unit Investigator DK group | My Work->My Disclosures                    |
      | Fraud Response Unit Investigator DK group | Group Work->Alerting Subjects              |
      | Fraud Response Unit Investigator DK group | Group Work->All Minor Groups               |
      | Fraud Response Unit Investigator DK group | Group Work->All Disclosures                |
      | Fraud Response Unit Investigator DK group | Back Office->Subjects->Counterparties      |
      | Fraud Response Unit Investigator DK group | Back Office->Accounts                      |
      | Fraud Response Unit Investigator DK group | Back Office->Transactions                  |
      | Fraud Response Unit Investigator DK group | Back Office->Cards                         |
      | Fraud Response Unit Investigator DK group | Back Office->Events                        |
      | Fraud Response Unit Investigator DK group | Back Office->Web Events                    |
      | Fraud Response Unit Investigator DK group | Back Office->Applications                  |
      | Fraud Response Unit Investigator DK group | My Work->Get Next TF Alert                 |

  @SEPAL3SanctionTrainee
  @EBE000320-1630
    Examples:
      | User Role               | Menu Item                                  |
      | TSS L3 Sanction Trainee | Dashboards                                 |
      | TSS L3 Sanction Trainee | Administration                             |
      | TSS L3 Sanction Trainee | Application Builder                        |
      | TSS L3 Sanction Trainee | Workflow Configurator                      |
      | TSS L3 Sanction Trainee | Watchlist Manager                          |
      | TSS L3 Sanction Trainee | Scenario Manager                           |
      | TSS L3 Sanction Trainee | Scenario Manager - AML Suspicious Activity |
      | TSS L3 Sanction Trainee | Scenario Manager - CDD                     |
      | TSS L3 Sanction Trainee | Scenario Manager - Correspondent Banking   |
      | TSS L3 Sanction Trainee | Services Manager                           |
      | TSS L3 Sanction Trainee | Command And Control                        |
      | TSS L3 Sanction Trainee | Optimization                               |
      | TSS L3 Sanction Trainee | Performance procedures                     |
      | TSS L3 Sanction Trainee | My Work->My Alerts->Create Alert           |
      | TSS L3 Sanction Trainee | My Work->Get Next Alert                    |
      | TSS L3 Sanction Trainee | My Work->My Minor Groups                   |
      | TSS L3 Sanction Trainee | My Work->My Delegated Tasks                |
      | TSS L3 Sanction Trainee | My Work->My Disclosures                    |
      | TSS L3 Sanction Trainee | Group Work->Alerting Subjects              |
      | TSS L3 Sanction Trainee | Group Work->All Minor Groups               |
      | TSS L3 Sanction Trainee | Group Work->All Disclosures                |
      | TSS L3 Sanction Trainee | Back Office->Subjects->Counterparties      |
      | TSS L3 Sanction Trainee | Back Office->Accounts                      |
      | TSS L3 Sanction Trainee | Back Office->Transactions                  |
      | TSS L3 Sanction Trainee | Back Office->Cards                         |
      | TSS L3 Sanction Trainee | Back Office->Events                        |
      | TSS L3 Sanction Trainee | Back Office->Web Events                    |
      | TSS L3 Sanction Trainee | Back Office->Applications                  |
      | TSS L3 Sanction Trainee | My Work->Get Next TF Alert                 |

  @SEPAL3SanctionTrainee
  @EBE000320-1652
    Examples:
      | User Role                        | Menu Item                                  |
      | TSS L3 Sanction Trainee DK group | Dashboards                                 |
      | TSS L3 Sanction Trainee DK group | Administration                             |
      | TSS L3 Sanction Trainee DK group | Application Builder                        |
      | TSS L3 Sanction Trainee DK group | Workflow Configurator                      |
      | TSS L3 Sanction Trainee DK group | Watchlist Manager                          |
      | TSS L3 Sanction Trainee DK group | Scenario Manager                           |
      | TSS L3 Sanction Trainee DK group | Scenario Manager - AML Suspicious Activity |
      | TSS L3 Sanction Trainee DK group | Scenario Manager - CDD                     |
      | TSS L3 Sanction Trainee DK group | Scenario Manager - Correspondent Banking   |
      | TSS L3 Sanction Trainee DK group | Services Manager                           |
      | TSS L3 Sanction Trainee DK group | Command And Control                        |
      | TSS L3 Sanction Trainee DK group | Optimization                               |
      | TSS L3 Sanction Trainee DK group | Performance procedures                     |
      | TSS L3 Sanction Trainee DK group | My Work->My Alerts->Create Alert           |
      | TSS L3 Sanction Trainee DK group | My Work->Get Next Alert                    |
      | TSS L3 Sanction Trainee DK group | My Work->My Minor Groups                   |
      | TSS L3 Sanction Trainee DK group | My Work->My Delegated Tasks                |
      | TSS L3 Sanction Trainee DK group | My Work->My Disclosures                    |
      | TSS L3 Sanction Trainee DK group | Group Work->Alerting Subjects              |
      | TSS L3 Sanction Trainee DK group | Group Work->All Minor Groups               |
      | TSS L3 Sanction Trainee DK group | Group Work->All Disclosures                |
      | TSS L3 Sanction Trainee DK group | Back Office->Subjects->Counterparties      |
      | TSS L3 Sanction Trainee DK group | Back Office->Accounts                      |
      | TSS L3 Sanction Trainee DK group | Back Office->Transactions                  |
      | TSS L3 Sanction Trainee DK group | Back Office->Cards                         |
      | TSS L3 Sanction Trainee DK group | Back Office->Events                        |
      | TSS L3 Sanction Trainee DK group | Back Office->Web Events                    |
      | TSS L3 Sanction Trainee DK group | Back Office->Applications                  |
      | TSS L3 Sanction Trainee DK group | My Work->Get Next TF Alert                 |

  @SEPAL3FraudTrainee
  @EBE000320-1630
    Examples:
      | User Role            | Menu Item                                  |
      | TSS L3 Fraud Trainee | Dashboards                                 |
      | TSS L3 Fraud Trainee | Administration                             |
      | TSS L3 Fraud Trainee | Application Builder                        |
      | TSS L3 Fraud Trainee | Workflow Configurator                      |
      | TSS L3 Fraud Trainee | Watchlist Manager                          |
      | TSS L3 Fraud Trainee | Scenario Manager                           |
      | TSS L3 Fraud Trainee | Scenario Manager - AML Suspicious Activity |
      | TSS L3 Fraud Trainee | Scenario Manager - CDD                     |
      | TSS L3 Fraud Trainee | Scenario Manager - Correspondent Banking   |
      | TSS L3 Fraud Trainee | Services Manager                           |
      | TSS L3 Fraud Trainee | Command And Control                        |
      | TSS L3 Fraud Trainee | Optimization                               |
      | TSS L3 Fraud Trainee | Performance procedures                     |
      | TSS L3 Fraud Trainee | My Work->My Alerts->Create Alert           |
      | TSS L3 Fraud Trainee | My Work->Get Next Alert                    |
      | TSS L3 Fraud Trainee | My Work->My Minor Groups                   |
      | TSS L3 Fraud Trainee | My Work->My Delegated Tasks                |
      | TSS L3 Fraud Trainee | My Work->My Disclosures                    |
      | TSS L3 Fraud Trainee | Group Work->Alerting Subjects              |
      | TSS L3 Fraud Trainee | Group Work->All Minor Groups               |
      | TSS L3 Fraud Trainee | Group Work->All Disclosures                |
      | TSS L3 Fraud Trainee | Back Office->Subjects->Counterparties      |
      | TSS L3 Fraud Trainee | Back Office->Accounts                      |
      | TSS L3 Fraud Trainee | Back Office->Transactions                  |
      | TSS L3 Fraud Trainee | Back Office->Cards                         |
      | TSS L3 Fraud Trainee | Back Office->Events                        |
      | TSS L3 Fraud Trainee | Back Office->Web Events                    |
      | TSS L3 Fraud Trainee | Back Office->Applications                  |
      | TSS L3 Fraud Trainee | My Work->Get Next TF Alert                 |

  @SEPAL3FraudTrainee
  @EBE000320-1652
    Examples:
      | User Role                     | Menu Item                                  |
      | TSS L3 Fraud Trainee DK group | Dashboards                                 |
      | TSS L3 Fraud Trainee DK group | Administration                             |
      | TSS L3 Fraud Trainee DK group | Application Builder                        |
      | TSS L3 Fraud Trainee DK group | Workflow Configurator                      |
      | TSS L3 Fraud Trainee DK group | Watchlist Manager                          |
      | TSS L3 Fraud Trainee DK group | Scenario Manager                           |
      | TSS L3 Fraud Trainee DK group | Scenario Manager - AML Suspicious Activity |
      | TSS L3 Fraud Trainee DK group | Scenario Manager - CDD                     |
      | TSS L3 Fraud Trainee DK group | Scenario Manager - Correspondent Banking   |
      | TSS L3 Fraud Trainee DK group | Services Manager                           |
      | TSS L3 Fraud Trainee DK group | Command And Control                        |
      | TSS L3 Fraud Trainee DK group | Optimization                               |
      | TSS L3 Fraud Trainee DK group | Performance procedures                     |
      | TSS L3 Fraud Trainee DK group | My Work->My Alerts->Create Alert           |
      | TSS L3 Fraud Trainee DK group | My Work->Get Next Alert                    |
      | TSS L3 Fraud Trainee DK group | My Work->My Minor Groups                   |
      | TSS L3 Fraud Trainee DK group | My Work->My Delegated Tasks                |
      | TSS L3 Fraud Trainee DK group | My Work->My Disclosures                    |
      | TSS L3 Fraud Trainee DK group | Group Work->Alerting Subjects              |
      | TSS L3 Fraud Trainee DK group | Group Work->All Minor Groups               |
      | TSS L3 Fraud Trainee DK group | Group Work->All Disclosures                |
      | TSS L3 Fraud Trainee DK group | Back Office->Subjects->Counterparties      |
      | TSS L3 Fraud Trainee DK group | Back Office->Accounts                      |
      | TSS L3 Fraud Trainee DK group | Back Office->Transactions                  |
      | TSS L3 Fraud Trainee DK group | Back Office->Cards                         |
      | TSS L3 Fraud Trainee DK group | Back Office->Events                        |
      | TSS L3 Fraud Trainee DK group | Back Office->Web Events                    |
      | TSS L3 Fraud Trainee DK group | Back Office->Applications                  |
      | TSS L3 Fraud Trainee DK group | My Work->Get Next TF Alert                 |

  @SEPAL3Supervisor
  @EBE000320-1630
    Examples:
      | User Role         | Menu Item                                                  |
      | TSS L3 Supervisor | Back Office                                                |
      | TSS L3 Supervisor | Application Builder                                        |
      | TSS L3 Supervisor | Workflow Configurator                                      |
      | TSS L3 Supervisor | Watchlist Manager                                          |
      | TSS L3 Supervisor | Scenario Manager                                           |
      | TSS L3 Supervisor | Scenario Manager - AML Suspicious Activity                 |
      | TSS L3 Supervisor | Scenario Manager - CDD                                     |
      | TSS L3 Supervisor | Scenario Manager - Correspondent Banking                   |
      | TSS L3 Supervisor | Services Manager                                           |
      | TSS L3 Supervisor | Optimization                                               |
      | TSS L3 Supervisor | Performance procedures                                     |
      | TSS L3 Supervisor | My Work->My Alerts                                         |
      | TSS L3 Supervisor | My Work->Get Next Alert                                    |
      | TSS L3 Supervisor | My Work->Get Next TF Alert                                 |
      | TSS L3 Supervisor | My Work->My Cases                                          |
      | TSS L3 Supervisor | My Work->My Minor Groups                                   |
      | TSS L3 Supervisor | My Work->My Disclosures                                    |
      | TSS L3 Supervisor | Group Work->Alerting Subjects                              |
      | TSS L3 Supervisor | Group Work->All Minor Groups                               |
      | TSS L3 Supervisor | Group Work->All Disclosures                                |
      | TSS L3 Supervisor | Group Work->All Cases                                      |
      | TSS L3 Supervisor | Dashboards->Customer Risk Dashboard                        |
      | TSS L3 Supervisor | Dashboards->Alerts Dashboard                               |
      | TSS L3 Supervisor | Dashboards->Sanction & PEP MIS Alerts                      |
      | TSS L3 Supervisor | Administration->Queuing and Routing->Manage Workflow Rules |
      | TSS L3 Supervisor | Administration->Queuing and Routing->Manage Expressions    |
      | TSS L3 Supervisor | Administration->Queuing and Routing->Import Configuration  |
      | TSS L3 Supervisor | Administration->Queuing and Routing->Export Configuration  |
      | TSS L3 Supervisor | Administration->Auditing->Audit Configuration              |
      | TSS L3 Supervisor | Administration->Auditing->User Summary                     |
      | TSS L3 Supervisor | Administration->Auditing->Permission Analysis              |
      | TSS L3 Supervisor | Administration->Auditing->Role Analysis                    |
      | TSS L3 Supervisor | Administration->Operations->System Metrics                 |
      | TSS L3 Supervisor | Administration->Operations->Server States                  |
      | TSS L3 Supervisor | Administration->Operations->User Activity Traces           |
      | TSS L3 Supervisor | Administration->Operations->Tracing Parameters             |
      | TSS L3 Supervisor | Administration->Operations->Database Release History       |
      | TSS L3 Supervisor | Administration->Operations->Login Notices                  |
      | TSS L3 Supervisor | Administration->Authentication                             |
      | TSS L3 Supervisor | Administration->User Monitoring                            |
      | TSS L3 Supervisor | Administration->Authorisation                              |
      | TSS L3 Supervisor | Administration->Security                                   |
      | TSS L3 Supervisor | Administration->Session Management                         |
      | TSS L3 Supervisor | Administration->Scheduler                                  |
      | TSS L3 Supervisor | Administration->Connectivity                               |
      | TSS L3 Supervisor | Administration->Maintenance                                |
      | TSS L3 Supervisor | Administration->System                                     |
      | TSS L3 Supervisor | Administration->Config Management                          |
      | TSS L3 Supervisor | Administration->Batch Process Monitor                      |

  @SEPAL3Supervisor
  @EBE000320-1652
  @EBE000320-2287Regression
    Examples:
      | User Role                  | Menu Item                                                  |
      | TSS L3 Supervisor DK group | Back Office                                                |
      | TSS L3 Supervisor DK group | Application Builder                                        |
      | TSS L3 Supervisor DK group | Workflow Configurator                                      |
      | TSS L3 Supervisor DK group | Watchlist Manager                                          |
      | TSS L3 Supervisor DK group | Scenario Manager                                           |
      | TSS L3 Supervisor DK group | Scenario Manager - AML Suspicious Activity                 |
      | TSS L3 Supervisor DK group | Scenario Manager - CDD                                     |
      | TSS L3 Supervisor DK group | Scenario Manager - Correspondent Banking                   |
      | TSS L3 Supervisor DK group | Services Manager                                           |
      | TSS L3 Supervisor DK group | Optimization                                               |
      | TSS L3 Supervisor DK group | Performance procedures                                     |
      | TSS L3 Supervisor DK group | My Work->My Alerts                                         |
      | TSS L3 Supervisor DK group | My Work->Get Next Alert                                    |
      | TSS L3 Supervisor DK group | My Work->Get Next TF Alert                                 |
      | TSS L3 Supervisor DK group | My Work->My Cases                                          |
      | TSS L3 Supervisor DK group | My Work->My Minor Groups                                   |
      | TSS L3 Supervisor DK group | My Work->My Disclosures                                    |
      | TSS L3 Supervisor DK group | Group Work->Alerting Subjects                              |
      | TSS L3 Supervisor DK group | Group Work->All Minor Groups                               |
      | TSS L3 Supervisor DK group | Group Work->All Disclosures                                |
      | TSS L3 Supervisor DK group | Group Work->All Cases                                      |
      | TSS L3 Supervisor DK group | Dashboards->Customer Risk Dashboard                        |
      | TSS L3 Supervisor DK group | Dashboards->Alerts Dashboard                               |
      | TSS L3 Supervisor DK group | Dashboards->Sanction & PEP MIS Alerts                      |
      | TSS L3 Supervisor DK group | Administration->Queuing and Routing->Manage Workflow Rules |
      | TSS L3 Supervisor DK group | Administration->Queuing and Routing->Manage Expressions    |
      | TSS L3 Supervisor DK group | Administration->Queuing and Routing->Import Configuration  |
      | TSS L3 Supervisor DK group | Administration->Queuing and Routing->Export Configuration  |
      | TSS L3 Supervisor DK group | Administration->Auditing->Audit Configuration              |
      | TSS L3 Supervisor DK group | Administration->Auditing->User Summary                     |
      | TSS L3 Supervisor DK group | Administration->Auditing->Permission Analysis              |
      | TSS L3 Supervisor DK group | Administration->Auditing->Role Analysis                    |
      | TSS L3 Supervisor DK group | Administration->Operations->System Metrics                 |
      | TSS L3 Supervisor DK group | Administration->Operations->Server States                  |
      | TSS L3 Supervisor DK group | Administration->Operations->User Activity Traces           |
      | TSS L3 Supervisor DK group | Administration->Operations->Tracing Parameters             |
      | TSS L3 Supervisor DK group | Administration->Operations->Database Release History       |
      | TSS L3 Supervisor DK group | Administration->Operations->Login Notices                  |
      | TSS L3 Supervisor DK group | Administration->Authentication                             |
      | TSS L3 Supervisor DK group | Administration->User Monitoring                            |
      | TSS L3 Supervisor DK group | Administration->Authorisation                              |
      | TSS L3 Supervisor DK group | Administration->Security                                   |
      | TSS L3 Supervisor DK group | Administration->Session Management                         |
      | TSS L3 Supervisor DK group | Administration->Scheduler                                  |
      | TSS L3 Supervisor DK group | Administration->Connectivity                               |
      | TSS L3 Supervisor DK group | Administration->Maintenance                                |
      | TSS L3 Supervisor DK group | Administration->System                                     |
      | TSS L3 Supervisor DK group | Administration->Config Management                          |
      | TSS L3 Supervisor DK group | Administration->Batch Process Monitor                      |

  @WLMManualScreening
  @EBE000320-2389Regression
  @EBE000320-1630
    Examples:
      | User Role            | Menu Item                                  |
      | WLM Manual Screening | My Work                                    |
      | WLM Manual Screening | Group Work                                 |
      | WLM Manual Screening | Back Office                                |
      | WLM Manual Screening | Dashboards                                 |
      | WLM Manual Screening | Administration                             |
      | WLM Manual Screening | Application Builder                        |
      | WLM Manual Screening | Workflow Configurator                      |
      | WLM Manual Screening | Scenario Manager                           |
      | WLM Manual Screening | Scenario Manager - AML Suspicious Activity |
      | WLM Manual Screening | Scenario Manager - CDD                     |
      | WLM Manual Screening | Scenario Manager - Correspondent Banking   |
      | WLM Manual Screening | Services Manager                           |
      | WLM Manual Screening | Command And Control                        |
      | WLM Manual Screening | Optimization                               |
      | WLM Manual Screening | Performance procedures                     |
      | WLM Manual Screening | Watchlist Manager->Lists                   |
      | WLM Manual Screening | Watchlist Manager->Administration          |
      | WLM Manual Screening | Watchlist Manager->Business Areas          |
      | WLM Manual Screening | Watchlist Manager->Processing              |
      | WLM Manual Screening | Watchlist Manager->Match Exclusion         |
      | WLM Manual Screening | Watchlist Manager->Email Admin Table       |

  @WatchlistAdministrator
  @EBE000320-2389Regression
  @EBE000320-1630
    Examples:
      | User Role               | Menu Item                                                               |
      | Watchlist Administrator | My Work                                                                 |
      | Watchlist Administrator | Group Work                                                              |
      | Watchlist Administrator | Back Office                                                             |
      | Watchlist Administrator | Dashboards                                                              |
      | Watchlist Administrator | Administration                                                          |
      | Watchlist Administrator | Application Builder                                                     |
      | Watchlist Administrator | Workflow Configurator                                                   |
      | Watchlist Administrator | Scenario Manager                                                        |
      | Watchlist Administrator | Scenario Manager - AML Suspicious Activity                              |
      | Watchlist Administrator | Scenario Manager - CDD                                                  |
      | Watchlist Administrator | Scenario Manager - Correspondent Banking                                |
      | Watchlist Administrator | Services Manager                                                        |
      | Watchlist Administrator | Command And Control                                                     |
      | Watchlist Administrator | Optimization                                                            |
      | Watchlist Administrator | Performance procedures                                                  |
      | Watchlist Administrator | Watchlist Manager->Business Areas                                       |
      | Watchlist Administrator | Watchlist Manager->Ad hoc Lookup                                        |
      | Watchlist Administrator | Watchlist Manager->Match Exclusion                                      |
      | Watchlist Administrator | Watchlist Manager->Email Admin Table                                    |
      | Watchlist Administrator | Watchlist Manager->Lists->Worldcheck                                    |
      | Watchlist Administrator | Watchlist Manager->Lists->Accuity                                       |
      | Watchlist Administrator | Watchlist Manager->Administration->Data Source Manager                  |
      | Watchlist Administrator | Watchlist Manager->Administration->Data Source Checks                   |
      | Watchlist Administrator | Watchlist Manager->Administration->Data Labels                          |
      | Watchlist Administrator | Watchlist Manager->Administration->Export WLM config                    |
      | Watchlist Administrator | Watchlist Manager->Administration->Import WLM config                    |
      | Watchlist Administrator | Watchlist Manager->Administration->Check Reason Manager                 |
      | Watchlist Administrator | Watchlist Manager->Administration->Text Normalization Rule Sets         |
      | Watchlist Administrator | Watchlist Manager->Administration->Text Normalization Data Source Rules |
      | Watchlist Administrator | Watchlist Manager->Administration->Text Normalization Watch List Rules  |
      | Watchlist Administrator | Watchlist Manager->Administration->Text Normalization Test              |
      | Watchlist Administrator | Watchlist Manager->Administration->WLM Metrcis                          |
      | Watchlist Administrator | Watchlist Manager->Administration->WLM Indexes Metrcis                  |
      | Watchlist Administrator | Watchlist Manager->Administration->ReCalculate BO Screening Flag        |
      | Watchlist Administrator | Watchlist Manager->Processing->Batch Processing                         |
      | Watchlist Administrator | Watchlist Manager->Processing->Business Area Processing                 |

  @MatchExclusionAdministrator
  @EBE000320-1630
  @EBE000320-2389Regression
    Examples:
      | User Role                     | Menu Item                                                        |
      | Match Exclusion Administrator | My Work                                                          |
      | Match Exclusion Administrator | Group Work                                                       |
      | Match Exclusion Administrator | Back Office                                                      |
      | Match Exclusion Administrator | Dashboards                                                       |
      | Match Exclusion Administrator | Administration                                                   |
      | Match Exclusion Administrator | Application Builder                                              |
      | Match Exclusion Administrator | Workflow Configurator                                            |
      | Match Exclusion Administrator | Scenario Manager                                                 |
      | Match Exclusion Administrator | Scenario Manager - AML Suspicious Activity                       |
      | Match Exclusion Administrator | Scenario Manager - CDD                                           |
      | Match Exclusion Administrator | Scenario Manager - Correspondent Banking                         |
      | Match Exclusion Administrator | Services Manager                                                 |
      | Match Exclusion Administrator | Command And Control                                              |
      | Match Exclusion Administrator | Optimization                                                     |
      | Match Exclusion Administrator | Performance procedures                                           |
      | Match Exclusion Administrator | Watchlist Manager->Business Areas                                |
      | Match Exclusion Administrator | Watchlist Manager->Email Admin Table                             |
      | Match Exclusion Administrator | Watchlist Manager->Lists                                         |
      | Match Exclusion Administrator | Watchlist Manager->Ad hoc Lookup                                 |
      | Match Exclusion Administrator | Watchlist Manager->Administration->ReCalculate BO Screening Flag |
      | Match Exclusion Administrator | Watchlist Manager->Administration->Data Source Manager           |
      | Match Exclusion Administrator | Watchlist Manager->Administration->Data Source Checks            |
      | Match Exclusion Administrator | Watchlist Manager->Administration->Data Labels                   |
      | Match Exclusion Administrator | Watchlist Manager->Administration->Export WLM config             |
      | Match Exclusion Administrator | Watchlist Manager->Administration->Import WLM config             |
      | Match Exclusion Administrator | Watchlist Manager->Administration->Check Reason Manager          |
      | Match Exclusion Administrator | Watchlist Manager->Administration->WLM Metrcis                   |
      | Match Exclusion Administrator | Watchlist Manager->Administration->WLM Indexes Metrcis           |
      | Match Exclusion Administrator | Watchlist Manager->Processing->Batch Processing                  |
      | Match Exclusion Administrator | Watchlist Manager->Processing->Business Area Processing          |
      | Match Exclusion Administrator | Watchlist Manager->Match Exclusion->Ad Hoc Lookup                |

  @WLMScreeningAdministrator
  @EBE000320-1630
  @EBE000320-2389Regression
    Examples:
      | User Role                   | Menu Item                                                               |
      | WLM Screening Administrator | My Work                                                                 |
      | WLM Screening Administrator | Group Work                                                              |
      | WLM Screening Administrator | Back Office                                                             |
      | WLM Screening Administrator | Dashboards                                                              |
      | WLM Screening Administrator | Administration                                                          |
      | WLM Screening Administrator | Application Builder                                                     |
      | WLM Screening Administrator | Workflow Configurator                                                   |
      | WLM Screening Administrator | Scenario Manager                                                        |
      | WLM Screening Administrator | Scenario Manager - AML Suspicious Activity                              |
      | WLM Screening Administrator | Scenario Manager - CDD                                                  |
      | WLM Screening Administrator | Scenario Manager - Correspondent Banking                                |
      | WLM Screening Administrator | Services Manager                                                        |
      | WLM Screening Administrator | Command And Control                                                     |
      | WLM Screening Administrator | Optimization                                                            |
      | WLM Screening Administrator | Performance procedures                                                  |
      | WLM Screening Administrator | Watchlist Manager->Lists                                                |
      | WLM Screening Administrator | Watchlist Manager->Administration->ReCalculate BO Screening Flag        |
      | WLM Screening Administrator | Watchlist Manager->Administration->Text Normalization Rule Sets         |
      | WLM Screening Administrator | Watchlist Manager->Administration->Text Normalization Data Source Rules |
      | WLM Screening Administrator | Watchlist Manager->Administration->Text Normalization Watch List Rules  |
      | WLM Screening Administrator | Watchlist Manager->Administration->Text Normalization Test              |
      | WLM Screening Administrator | Watchlist Manager->Match Exclusion                                      |
      | WLM Screening Administrator | Watchlist Manager->Email Admin Table                                    |

  @WLMAlertInvestigationAdministrator
  @EBE000320-1630
  @EBE000320-2389Regression
    Examples:
      | User Role                             | Menu Item                                                |
      | WLM Alert Investigation Administrator | My Work                                                  |
      | WLM Alert Investigation Administrator | Group Work                                               |
      | WLM Alert Investigation Administrator | Back Office                                              |
      | WLM Alert Investigation Administrator | Dashboards                                               |
      | WLM Alert Investigation Administrator | Workflow Configurator                                    |
      | WLM Alert Investigation Administrator | Scenario Manager                                         |
      | WLM Alert Investigation Administrator | Scenario Manager - AML Suspicious Activity               |
      | WLM Alert Investigation Administrator | Scenario Manager - CDD                                   |
      | WLM Alert Investigation Administrator | Scenario Manager - Correspondent Banking                 |
      | WLM Alert Investigation Administrator | Services Manager                                         |
      | WLM Alert Investigation Administrator | Command And Control                                      |
      | WLM Alert Investigation Administrator | Optimization                                             |
      | WLM Alert Investigation Administrator | Performance procedures                                   |
      | WLM Alert Investigation Administrator | Watchlist Manager->Lists                                 |
      | WLM Alert Investigation Administrator | Watchlist Manager->Administration                        |
      | WLM Alert Investigation Administrator | Watchlist Manager->Business Areas                        |
      | WLM Alert Investigation Administrator | Watchlist Manager->Processing                            |
      | WLM Alert Investigation Administrator | Watchlist Manager->Match Exclusion                       |
      | WLM Alert Investigation Administrator | Administration->Authentication                           |
      | WLM Alert Investigation Administrator | Administration->User Monitoring                          |
      | WLM Alert Investigation Administrator | Administration->Authorisation                            |
      | WLM Alert Investigation Administrator | Administration->Auditing                                 |
      | WLM Alert Investigation Administrator | Administration->Security                                 |
      | WLM Alert Investigation Administrator | Administration->Session Management                       |
      | WLM Alert Investigation Administrator | Administration->Session Management                       |
      | WLM Alert Investigation Administrator | Administration->Operations                               |
      | WLM Alert Investigation Administrator | Application Builder->View All Applications               |
      | WLM Alert Investigation Administrator | Application Builder->Release Management Application      |
      | WLM Alert Investigation Administrator | Application Builder->New Application                     |
      | WLM Alert Investigation Administrator | Application Builder->Wizards                             |
      | WLM Alert Investigation Administrator | Application Builder->Import Application                  |
      | WLM Alert Investigation Administrator | Application Builder->Reload Applications                 |
      | WLM Alert Investigation Administrator | Application Builder->Search                              |
      | WLM Alert Investigation Administrator | Application Builder->Set up                              |
      | WLM Alert Investigation Administrator | Application Builder->Dashboard Manager                   |
      | WLM Alert Investigation Administrator | Application Builder->SQL Test Results                    |
      | WLM Alert Investigation Administrator | Application Builder->FTS Entity Configuration            |
      | WLM Alert Investigation Administrator | Application Builder->Procedures                          |
      | WLM Alert Investigation Administrator | Application Builder->Application Triggers                |
      | WLM Alert Investigation Administrator | Application Builder->Conflicts                           |
      | WLM Alert Investigation Administrator | Application Builder->Dependency Graph (for Oracle only)  |
      | WLM Alert Investigation Administrator | Application Builder->DB Objects Search (for Oracle only) |

  @EBE000320-1652
  @SEPAInternationalUnitsInvestigatorCN
    Examples:
      | User Role                                 | Menu Item                                            |
      | International Units Investigator CN group | Workflow Configurator                                |
      | International Units Investigator CN group | Watchlist Manager                                    |
      | International Units Investigator CN group | Scenario Manager                                     |
      | International Units Investigator CN group | Scenario Manager - AML Suspicious Activity           |
      | International Units Investigator CN group | Scenario Manager - CDD                               |
      | International Units Investigator CN group | Scenario Manager - Correspondent Banking             |
      | International Units Investigator CN group | Services Manager                                     |
      | International Units Investigator CN group | Optimization                                         |
      | International Units Investigator CN group | Performance procedures                               |
      | International Units Investigator CN group | My Work->My Alerts->Create Alert                     |
      | International Units Investigator CN group | My Work->Get Next TF Alert                           |
      | International Units Investigator CN group | My Work->My Minor Groups                             |
      | International Units Investigator CN group | Group Work->Alerting Subjects                        |
      | International Units Investigator CN group | Group Work->All Minor Groups                         |
      | International Units Investigator CN group | Back Office->Accounts                                |
      | International Units Investigator CN group | Back Office->Transactions                            |
      | International Units Investigator CN group | Back Office->Cards                                   |
      | International Units Investigator CN group | Back Office->Events                                  |
      | International Units Investigator CN group | Dashboards->Customer Risk Dashboard                  |
      | International Units Investigator CN group | Dashboards->Alert Dashboard                          |
      | International Units Investigator CN group | Dashboards->Sanction & PEP MIS Alerts                |
      | International Units Investigator CN group | Administration->Queuing and Routing                  |
      | International Units Investigator CN group | Administration->Auditing->Audit Log Search           |
      | International Units Investigator CN group | Administration->Auditing->Audit Configuration        |
      | International Units Investigator CN group | Administration->Auditing->User Summary               |
      | International Units Investigator CN group | Administration->Auditing->Permission Analysis        |
      | International Units Investigator CN group | Administration->Auditing->Role Analysis              |
      | International Units Investigator CN group | Administration->Operations->System Metrics           |
      | International Units Investigator CN group | Administration->Operations->Server States            |
      | International Units Investigator CN group | Administration->Operations->User Activity Traces     |
      | International Units Investigator CN group | Administration->Operations->Tracing Parameters       |
      | International Units Investigator CN group | Administration->Operations->Database Release History |
      | International Units Investigator CN group | Administration->Operations->Login Notices            |
      | International Units Investigator CN group | Administration->Authentication                       |
      | International Units Investigator CN group | Administration->User Monitoring                      |
      | International Units Investigator CN group | Administration->Authorisation                        |
      | International Units Investigator CN group | Administration->Security                             |
      | International Units Investigator CN group | Administration->Session Management                   |
      | International Units Investigator CN group | Administration->Scheduler                            |
      | International Units Investigator CN group | Administration->Connectivity                         |
      | International Units Investigator CN group | Administration->Maintenance                          |
      | International Units Investigator CN group | Administration->System                               |
      | International Units Investigator CN group | Administration->Config Management                    |
      | International Units Investigator CN group | Administration->Batch Process Monitor                |

  @EBE000320-1652
  @SEPAInternationalUnitsInvestigatorGB
    Examples:
      | User Role                                 | Menu Item                                            |
      | International Units Investigator GB group | Workflow Configurator                                |
      | International Units Investigator GB group | Watchlist Manager                                    |
      | International Units Investigator GB group | Scenario Manager                                     |
      | International Units Investigator GB group | Scenario Manager - AML Suspicious Activity           |
      | International Units Investigator GB group | Scenario Manager - CDD                               |
      | International Units Investigator GB group | Scenario Manager - Correspondent Banking             |
      | International Units Investigator GB group | Services Manager                                     |
      | International Units Investigator GB group | Optimization                                         |
      | International Units Investigator GB group | Performance procedures                               |
      | International Units Investigator GB group | My Work->My Alerts->Create Alert                     |
      | International Units Investigator GB group | My Work->Get Next TF Alert                           |
      | International Units Investigator GB group | My Work->My Minor Groups                             |
      | International Units Investigator GB group | Group Work->Alerting Subjects                        |
      | International Units Investigator GB group | Group Work->All Minor Groups                         |
      | International Units Investigator GB group | Back Office->Accounts                                |
      | International Units Investigator GB group | Back Office->Transactions                            |
      | International Units Investigator GB group | Back Office->Cards                                   |
      | International Units Investigator GB group | Back Office->Events                                  |
      | International Units Investigator GB group | Dashboards->Customer Risk Dashboard                  |
      | International Units Investigator GB group | Dashboards->Alert Dashboard                          |
      | International Units Investigator GB group | Dashboards->Sanction & PEP MIS Alerts                |
      | International Units Investigator GB group | Administration->Queuing and Routing                  |
      | International Units Investigator GB group | Administration->Auditing->Audit Log Search           |
      | International Units Investigator GB group | Administration->Auditing->Audit Configuration        |
      | International Units Investigator GB group | Administration->Auditing->User Summary               |
      | International Units Investigator GB group | Administration->Auditing->Permission Analysis        |
      | International Units Investigator GB group | Administration->Auditing->Role Analysis              |
      | International Units Investigator GB group | Administration->Operations->System Metrics           |
      | International Units Investigator GB group | Administration->Operations->Server States            |
      | International Units Investigator GB group | Administration->Operations->User Activity Traces     |
      | International Units Investigator GB group | Administration->Operations->Tracing Parameters       |
      | International Units Investigator GB group | Administration->Operations->Database Release History |
      | International Units Investigator GB group | Administration->Operations->Login Notices            |
      | International Units Investigator GB group | Administration->Authentication                       |
      | International Units Investigator GB group | Administration->User Monitoring                      |
      | International Units Investigator GB group | Administration->Authorisation                        |
      | International Units Investigator GB group | Administration->Security                             |
      | International Units Investigator GB group | Administration->Session Management                   |
      | International Units Investigator GB group | Administration->Scheduler                            |
      | International Units Investigator GB group | Administration->Connectivity                         |
      | International Units Investigator GB group | Administration->Maintenance                          |
      | International Units Investigator GB group | Administration->System                               |
      | International Units Investigator GB group | Administration->Config Management                    |
      | International Units Investigator GB group | Administration->Batch Process Monitor                |

  @EBE000320-2287
  @EBE000320-2287UC4
  @WLMReportingGB
    Examples:
      | User Role              | Menu Item                                  |
      | WLM Reporting GB group | My Work                                    |
      | WLM Reporting GB group | Group Work                                 |
      | WLM Reporting GB group | Back Office                                |
      | WLM Reporting GB group | Dashboards                                 |
      | WLM Reporting GB group | Administration                             |
      | WLM Reporting GB group | Application Builder                        |
      | WLM Reporting GB group | Workflow Configurator                      |
      | WLM Reporting GB group | Watchlist Manager                          |
      | WLM Reporting GB group | Scenario Manager                           |
      | WLM Reporting GB group | Scenario Manager - AML Suspicious Activity |
      | WLM Reporting GB group | Scenario Manager - CDD                     |
      | WLM Reporting GB group | Scenario Manager - Correspondent Banking   |
      | WLM Reporting GB group | Services Manager                           |
      | WLM Reporting GB group | Command And Control->Configuration         |
      | WLM Reporting GB group | Command And Control->Export Configuration  |
      | WLM Reporting GB group | Command And Control->Import Configuration  |
      | WLM Reporting GB group | Command And Control->Reload Configuration  |
      | WLM Reporting GB group | Command And Control->Metric Jobs           |
      | WLM Reporting GB group | Optimization                               |
      | WLM Reporting GB group | Performance procedures                     |

  @EBE000320-2287
  @EBE000320-2287UC4
  @WLMReportingAdministrationNordeaGroup
    Examples:
      | User Role                                 | Menu Item                                  |
      | WLM Reporting Administration Nordea Group | My Work                                    |
      | WLM Reporting Administration Nordea Group | Group Work                                 |
      | WLM Reporting Administration Nordea Group | Back Office                                |
      | WLM Reporting Administration Nordea Group | Dashboards                                 |
      | WLM Reporting Administration Nordea Group | Administration                             |
      | WLM Reporting Administration Nordea Group | Application Builder                        |
      | WLM Reporting Administration Nordea Group | Workflow Configurator                      |
      | WLM Reporting Administration Nordea Group | Watchlist Manager                          |
      | WLM Reporting Administration Nordea Group | Scenario Manager                           |
      | WLM Reporting Administration Nordea Group | Scenario Manager - AML Suspicious Activity |
      | WLM Reporting Administration Nordea Group | Scenario Manager - CDD                     |
      | WLM Reporting Administration Nordea Group | Scenario Manager - Correspondent Banking   |
      | WLM Reporting Administration Nordea Group | Services Manager                           |
      | WLM Reporting Administration Nordea Group | Optimization                               |
      | WLM Reporting Administration Nordea Group | Performance procedures                     |

  @EBE000320-2287
  @EBE000320-2287UC4
  @WLMReportingAdministrationNordicGroup
    Examples:
      | User Role                                 | Menu Item                                  |
      | WLM Reporting Administration Nordic Group | My Work                                    |
      | WLM Reporting Administration Nordic Group | Group Work                                 |
      | WLM Reporting Administration Nordic Group | Back Office                                |
      | WLM Reporting Administration Nordic Group | Dashboards                                 |
      | WLM Reporting Administration Nordic Group | Administration                             |
      | WLM Reporting Administration Nordic Group | Application Builder                        |
      | WLM Reporting Administration Nordic Group | Workflow Configurator                      |
      | WLM Reporting Administration Nordic Group | Watchlist Manager                          |
      | WLM Reporting Administration Nordic Group | Scenario Manager                           |
      | WLM Reporting Administration Nordic Group | Scenario Manager - AML Suspicious Activity |
      | WLM Reporting Administration Nordic Group | Scenario Manager - CDD                     |
      | WLM Reporting Administration Nordic Group | Scenario Manager - Correspondent Banking   |
      | WLM Reporting Administration Nordic Group | Services Manager                           |
      | WLM Reporting Administration Nordic Group | Optimization                               |
      | WLM Reporting Administration Nordic Group | Performance procedures                     |

  @EBE000320-2873
  @CPL
    Examples:
      | User Role         | Menu Item                             |
      | CPL Administrator | Watchlist Manager->Add Payment to CPL |

  @EBE000320-2826
  @WlmUserAdministration
    Examples:
      | User Role                  | Menu Item                                    |
      | qa_wlm_user_administration | Administration->Authentication->LDAP Servers |

  @EBE000320-3537
    Examples:
      | User Role                  | Menu Item                             |
      | AML Investigator Role      | Back Office->Subjects->Counterparties |
      | AML Supervisor Role        | Back Office->Subjects->Counterparties |
      | AML Quality Assurance Role | Back Office->Subjects->Counterparties |
      | AML Read-Only Role         | Back Office->Subjects->Counterparties |
      | AML Read-Only Role         | My Work->My Alerts->Create Alert      |
      | Group CRO Role             | Back Office->Subjects->Counterparties |

  @EBE000320-3488
    Examples:
      | User Role                          | Menu Item                             |
      | AML Investigator Nordea Bank Group | Back Office->Subjects->Counterparties |

  @EBE000320-3478
    Examples:
      | User Role             | Menu Item                             |
      | AML Supervisors Group | Back Office->Subjects->Counterparties |

  @EBE000320-3411
    Examples:
      | User Role              | Menu Item                             |
      | MLRO Nordea Bank Group | Back Office->Subjects->Counterparties |

  @EBE000320-3404
    Examples:
      | User Role                              | Menu Item                  |
      | AML Supervisor Nordea Bank CN group    | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank CN group    | My Work->Get Next TF Alert |
      | AML Supervisor Nordea Bank DE group    | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank DE group    | My Work->Get Next TF Alert |
      | AML Supervisor Nordea Bank DK group    | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank DK group    | My Work->Get Next TF Alert |
      | AML Supervisor Nordea Bank FCIIA group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank FCIIA group | My Work->Get Next TF Alert |
      | AML Supervisor Nordea Bank FI group    | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank FI group    | My Work->Get Next TF Alert |
      | AML Supervisor Nordea Bank GB group    | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank GB group    | My Work->Get Next TF Alert |
      | AML Supervisor Nordea Bank LU group    | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank LU group    | My Work->Get Next TF Alert |
      | AML Supervisor Nordea Bank NO group    | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank NO group    | My Work->Get Next TF Alert |
      | AML Supervisor Nordea Bank PL group    | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank PL group    | My Work->Get Next TF Alert |
      | AML Supervisor Nordea Bank SE group    | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank SE group    | My Work->Get Next TF Alert |
      | AML Supervisor Nordea Bank SG group    | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank SG group    | My Work->Get Next TF Alert |
      | MLRO group                             | My Work->Get Next Alert    |
      | MLRO group                             | My Work->Get Next TF Alert |

  @EBE000320-3430
    Examples:
      | User Role                      | Menu Item  |
      | FACP Application Support group | Group Work |

  @15-17
  @ignore
  @Functional
  @Negative
  @Screens
  @Permissions
  @Visibility
  Scenario Outline: 15-17 Verify that the "<User>" user can see the "<Menu Item>" menu item, but does not have permission to open it
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "<Menu Item>"
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | CFG-10040 - Your privileges do not allow you to process information on this screen. |
    And I am on Main Menu
    And I log out

  @P3
  @EBE000320-3409
    Examples:
      | User                                   | Menu Item                        |
      | AML Supervisor                         | My Work->My Alerts->Create Alert |
      | AML Supervisor                         | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank CN group    | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank CN group    | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank DE group    | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank DE group    | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank DK group    | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank DK group    | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank FCIIA group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank FCIIA group | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank FI group    | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank FI group    | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank GB group    | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank GB group    | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank LU group    | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank LU group    | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank NO group    | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank NO group    | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank PL group    | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank PL group    | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank SE group    | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank SE group    | My Work->My Cases->Create Case   |
      | AML Supervisor Nordea Bank SG group    | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank SG group    | My Work->My Cases->Create Case   |
      | MLRO group                             | My Work->My Alerts->Create Alert |
      | MLRO group                             | My Work->My Cases->Create Case   |