#mvn clean verify -Dtags="@15" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@15

Feature: 15 Main Menu Negative

  Background:
    Given I open NetReveal Environment

  @15-16
  @Permissions
  @MainMenu
  @Negative
  @Visibility
  Scenario Outline: 15-16 Verify that logged user with <User Role> role can't see <Menu Item> menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "<Menu Item>"
    And I log out


  @EBE000320-1036
  @EIM
  @BasePlat
  @Roles
  @SystemAdministrationRole
    Examples:
      | User Role                  | Menu Item              |
      | System Administration Role | Group Work->All Alerts |
      | System Administration Role | Group Work->All Cases  |
      | System Administration Role | My Work->My Alerts     |
      | System Administration Role | My Work->My Cases      |

  @EBE000320-1036
  @EIM
  @BasePlat
  @Roles
  @UserAdministrationRole
    Examples:
      | User Role                | Menu Item              |
      | User Administration Role | Group Work->All Alerts |
      | User Administration Role | Group Work->All Cases  |
      | User Administration Role | My Work->My Alerts     |
      | User Administration Role | My Work->My Cases      |

  @EBE000320-1036
  @EIM
  @BasePlat
  @Roles
  @EnterpriseInvestigationAdministratorRole
    Examples:
      | User Role                                   | Menu Item              |
      | Enterprise Investigation Administrator Role | Group Work->All Alerts |
      | Enterprise Investigation Administrator Role | Group Work->All Cases  |
      | Enterprise Investigation Administrator Role | My Work->My Alerts     |
      | Enterprise Investigation Administrator Role | My Work->My Cases      |

  @EBE000320-1036
  @EIM
  @BasePlat
  @Roles
  @NordeaLocalAdministratorRole
    Examples:
      | User Role                       | Menu Item              |
      | Nordea Local Administrator Role | Group Work->All Alerts |
      | Nordea Local Administrator Role | Group Work->All Cases  |
      | Nordea Local Administrator Role | My Work->My Alerts     |
      | Nordea Local Administrator Role | My Work->My Cases      |

  @EBE000320-1036
  @EIM
  @BasePlat
  @Roles
  @CommandAndControlReportBuilderRole
    Examples:
      | User Role                               | Menu Item              |
      | Command and Control Report Builder Role | Group Work->All Alerts |
      | Command and Control Report Builder Role | Group Work->All Cases  |
      | Command and Control Report Builder Role | My Work->My Alerts     |
      | Command and Control Report Builder Role | My Work->My Cases      |

  @EBE000320-1036
  @EIM
  @BasePlat
  @Roles
  @CommandAndControlAdministratorRole
    Examples:
      | User Role                              | Menu Item              |
      | Command and Control Administrator Role | Group Work->All Alerts |
      | Command and Control Administrator Role | Group Work->All Cases  |
      | Command and Control Administrator Role | My Work->My Alerts     |
      | Command and Control Administrator Role | My Work->My Cases      |

  @EBE000320-1036
  @AML
  @BasePlat
  @Roles
  @ScenarioManagerListsDenmarkRole
    Examples:
      | User Role                             | Menu Item              |
      | Scenario Manager Lists - Denmark Role | Group Work->All Alerts |
      | Scenario Manager Lists - Denmark Role | Group Work->All Cases  |
      | Scenario Manager Lists - Denmark Role | My Work->My Alerts     |
      | Scenario Manager Lists - Denmark Role | My Work->My Cases      |

  @EBE000320-1036
  @AML
  @BasePlat
  @Roles
  @AmlScenarioManagerRole
    Examples:
      | User Role                 | Menu Item              |
      | AML Scenario Manager Role | Group Work->All Alerts |
      | AML Scenario Manager Role | Group Work->All Cases  |
      | AML Scenario Manager Role | My Work->My Alerts     |
      | AML Scenario Manager Role | My Work->My Cases      |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L1InvestigatorRole
    Examples:
      | User Role            | Menu Item                                  |
      | L1 Investigator Role | My Work->My Alerts->Create Alert           |
      | L1 Investigator Role | My Work->Get Next Alert                    |
      | L1 Investigator Role | My Work->My Minor Groups                   |
      | L1 Investigator Role | My Work->My Tasks                          |
      | L1 Investigator Role | My Work->My Delegated Tasks                |
      | L1 Investigator Role | My Work->My Notifications                  |
      | L1 Investigator Role | My Work->My Disclosures                    |
      | L1 Investigator Role | Group Work->Alerting Subjects              |
      | L1 Investigator Role | Group Work->All Minor Groups               |
      | L1 Investigator Role | Group Work->All Disclosures                |
      | L1 Investigator Role | Back Office                                |
      | L1 Investigator Role | Dashboards                                 |
      | L1 Investigator Role | Administration                             |
      | L1 Investigator Role | Application Builder                        |
      | L1 Investigator Role | Workflow Configurator                      |
      | L1 Investigator Role | Watchlist Manager                          |
      | L1 Investigator Role | Scenario Manager                           |
      | L1 Investigator Role | Scenario Manager - AML Suspicious Activity |
      | L1 Investigator Role | Scenario Manager - CDD                     |
      | L1 Investigator Role | Scenario Manager - Correspondent Banking   |
      | L1 Investigator Role | Services Manager                           |
      | L1 Investigator Role | Command And Control                        |
      | L1 Investigator Role | Optimization                               |
      | L1 Investigator Role | Performance procedures                     |

  @EBE000320-1652
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L1TssInvestigatorDkGroup
    Examples:
      | User Role                    | Menu Item                                  |
      | L1 TSS Investigator DK group | My Work->My Alerts->Create Alert           |
      | L1 TSS Investigator DK group | My Work->Get Next Alert                    |
      | L1 TSS Investigator DK group | My Work->Get Next Alert                    |
      | L1 TSS Investigator DK group | My Work->My Minor Groups                   |
      | L1 TSS Investigator DK group | My Work->My Tasks                          |
      | L1 TSS Investigator DK group | My Work->My Delegated Tasks                |
      | L1 TSS Investigator DK group | My Work->My Notifications                  |
      | L1 TSS Investigator DK group | My Work->My Disclosures                    |
      | L1 TSS Investigator DK group | Group Work->Alerting Subjects              |
      | L1 TSS Investigator DK group | Group Work->All Minor Groups               |
      | L1 TSS Investigator DK group | Group Work->All Disclosures                |
      | L1 TSS Investigator DK group | Back Office                                |
      | L1 TSS Investigator DK group | Dashboards                                 |
      | L1 TSS Investigator DK group | Administration                             |
      | L1 TSS Investigator DK group | Application Builder                        |
      | L1 TSS Investigator DK group | Workflow Configurator                      |
      | L1 TSS Investigator DK group | Watchlist Manager                          |
      | L1 TSS Investigator DK group | Scenario Manager                           |
      | L1 TSS Investigator DK group | Scenario Manager - AML Suspicious Activity |
      | L1 TSS Investigator DK group | Scenario Manager - CDD                     |
      | L1 TSS Investigator DK group | Scenario Manager - Correspondent Banking   |
      | L1 TSS Investigator DK group | Services Manager                           |
      | L1 TSS Investigator DK group | Command And Control                        |
      | L1 TSS Investigator DK group | Optimization                               |
      | L1 TSS Investigator DK group | Performance procedures                     |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L1TraineeRole
    Examples:
      | User Role       | Menu Item                                  |
      | L1 Trainee Role | My Work->My Alerts->Create Alert           |
      | L1 Trainee Role | My Work->Get Next Alert                    |
      | L1 Trainee Role | My Work->My Minor Groups                   |
      | L1 Trainee Role | My Work->My Tasks                          |
      | L1 Trainee Role | My Work->My Delegated Tasks                |
      | L1 Trainee Role | My Work->My Notifications                  |
      | L1 Trainee Role | My Work->My Disclosures                    |
      | L1 Trainee Role | Group Work->Alerting Subjects              |
      | L1 Trainee Role | Group Work->All Minor Groups               |
      | L1 Trainee Role | Group Work->All Disclosures                |
      | L1 Trainee Role | Back Office                                |
      | L1 Trainee Role | Dashboards                                 |
      | L1 Trainee Role | Administration                             |
      | L1 Trainee Role | Application Builder                        |
      | L1 Trainee Role | Workflow Configurator                      |
      | L1 Trainee Role | Watchlist Manager                          |
      | L1 Trainee Role | Scenario Manager                           |
      | L1 Trainee Role | Scenario Manager - AML Suspicious Activity |
      | L1 Trainee Role | Scenario Manager - CDD                     |
      | L1 Trainee Role | Scenario Manager - Correspondent Banking   |
      | L1 Trainee Role | Services Manager                           |
      | L1 Trainee Role | Command And Control                        |
      | L1 Trainee Role | Optimization                               |
      | L1 Trainee Role | Performance procedures                     |

  @EBE000320-1652
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L1TssTraineeDkGroup
    Examples:
      | User Role               | Menu Item                                  |
      | L1 TSS Trainee DK group | My Work->My Alerts->Create Alert           |
      | L1 TSS Trainee DK group | My Work->Get Next Alert                    |
      | L1 TSS Trainee DK group | My Work->My Minor Groups                   |
      | L1 TSS Trainee DK group | My Work->My Tasks                          |
      | L1 TSS Trainee DK group | My Work->My Delegated Tasks                |
      | L1 TSS Trainee DK group | My Work->My Notifications                  |
      | L1 TSS Trainee DK group | My Work->My Disclosures                    |
      | L1 TSS Trainee DK group | Group Work->Alerting Subjects              |
      | L1 TSS Trainee DK group | Group Work->All Minor Groups               |
      | L1 TSS Trainee DK group | Group Work->All Disclosures                |
      | L1 TSS Trainee DK group | Back Office                                |
      | L1 TSS Trainee DK group | Dashboards                                 |
      | L1 TSS Trainee DK group | Administration                             |
      | L1 TSS Trainee DK group | Application Builder                        |
      | L1 TSS Trainee DK group | Workflow Configurator                      |
      | L1 TSS Trainee DK group | Watchlist Manager                          |
      | L1 TSS Trainee DK group | Scenario Manager                           |
      | L1 TSS Trainee DK group | Scenario Manager - AML Suspicious Activity |
      | L1 TSS Trainee DK group | Scenario Manager - CDD                     |
      | L1 TSS Trainee DK group | Scenario Manager - Correspondent Banking   |
      | L1 TSS Trainee DK group | Services Manager                           |
      | L1 TSS Trainee DK group | Command And Control                        |
      | L1 TSS Trainee DK group | Optimization                               |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L1SupervisorRole
    Examples:
      | User Role          | Menu Item                                                  |
      | L1 Supervisor Role | Back Office                                                |
      | L1 Supervisor Role | Application Builder                                        |
      | L1 Supervisor Role | Workflow Configurator                                      |
      | L1 Supervisor Role | Watchlist Manager                                          |
      | L1 Supervisor Role | Scenario Manager                                           |
      | L1 Supervisor Role | Scenario Manager - AML Suspicious Activity                 |
      | L1 Supervisor Role | Scenario Manager - CDD                                     |
      | L1 Supervisor Role | Scenario Manager - Correspondent Banking                   |
      | L1 Supervisor Role | Services Manager                                           |
      | L1 Supervisor Role | Optimization                                               |
      | L1 Supervisor Role | Performance procedures                                     |
      | L1 Supervisor Role | My Work->My Alerts                                         |
      | L1 Supervisor Role | My Work->Get Next Alert                                    |
      | L1 Supervisor Role | My Work->Get Next TF Alert                                 |
      | L1 Supervisor Role | My Work->My Cases                                          |
      | L1 Supervisor Role | My Work->My Minor Groups                                   |
      | L1 Supervisor Role | My Work->My Tasks                                          |
      | L1 Supervisor Role | My Work->My Delegated Tasks                                |
      | L1 Supervisor Role | My Work->My Notifications                                  |
      | L1 Supervisor Role | My Work->My Disclosures                                    |
      | L1 Supervisor Role | Group Work->Alerting Subjects                              |
      | L1 Supervisor Role | Group Work->All Minor Groups                               |
      | L1 Supervisor Role | Group Work->All Disclosures                                |
      | L1 Supervisor Role | Group Work->All Cases                                      |
      | L1 Supervisor Role | Dashboards->Customer Risk Dashboard                        |
      | L1 Supervisor Role | Dashboards->Alerts Dashboard                               |
      | L1 Supervisor Role | Dashboards->Sanction & PEP MIS Alerts                      |
      | L1 Supervisor Role | Administration->Queuing and Routing->Manage Workflow Rules |
      | L1 Supervisor Role | Administration->Queuing and Routing->Manage Expressions    |
      | L1 Supervisor Role | Administration->Queuing and Routing->Import Configuration  |
      | L1 Supervisor Role | Administration->Queuing and Routing->Export Configuration  |
      | L1 Supervisor Role | Administration->Auditing->Audit Configuration              |
      | L1 Supervisor Role | Administration->Auditing->User Summary                     |
      | L1 Supervisor Role | Administration->Auditing->Permission Analysis              |
      | L1 Supervisor Role | Administration->Auditing->Role Analysis                    |
      | L1 Supervisor Role | Administration->Operations->System Metrics                 |
      | L1 Supervisor Role | Administration->Operations->Server States                  |
      | L1 Supervisor Role | Administration->Operations->User Activity Traces           |
      | L1 Supervisor Role | Administration->Operations->Tracing Parameters             |
      | L1 Supervisor Role | Administration->Operations->Database Release History       |
      | L1 Supervisor Role | Administration->Operations->Login Notices                  |
      | L1 Supervisor Role | Administration->Authentication                             |
      | L1 Supervisor Role | Administration->User Monitoring                            |
      | L1 Supervisor Role | Administration->Authorisation                              |
      | L1 Supervisor Role | Administration->Security                                   |
      | L1 Supervisor Role | Administration->Session Management                         |
      | L1 Supervisor Role | Administration->Scheduler                                  |
      | L1 Supervisor Role | Administration->Connectivity                               |
      | L1 Supervisor Role | Administration->Maintenance                                |
      | L1 Supervisor Role | Administration->System                                     |
      | L1 Supervisor Role | Administration->Config Management                          |
      | L1 Supervisor Role | Administration->Batch Process Monitor                      |

  @EBE000320-1652
  @EBE000320-2287
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L1TssSupervisorDkGroup
    Examples:
      | User Role                  | Menu Item                                                  |
      | L1 TSS Supervisor DK group | Back Office                                                |
      | L1 TSS Supervisor DK group | Application Builder                                        |
      | L1 TSS Supervisor DK group | Workflow Configurator                                      |
      | L1 TSS Supervisor DK group | Watchlist Manager                                          |
      | L1 TSS Supervisor DK group | Scenario Manager                                           |
      | L1 TSS Supervisor DK group | Scenario Manager - AML Suspicious Activity                 |
      | L1 TSS Supervisor DK group | Scenario Manager - CDD                                     |
      | L1 TSS Supervisor DK group | Scenario Manager - Correspondent Banking                   |
      | L1 TSS Supervisor DK group | Services Manager                                           |
      | L1 TSS Supervisor DK group | Optimization                                               |
      | L1 TSS Supervisor DK group | Performance procedures                                     |
      | L1 TSS Supervisor DK group | My Work->My Alerts                                         |
      | L1 TSS Supervisor DK group | My Work->Get Next Alert                                    |
      | L1 TSS Supervisor DK group | My Work->Get Next TF Alert                                 |
      | L1 TSS Supervisor DK group | My Work->My Cases                                          |
      | L1 TSS Supervisor DK group | My Work->My Minor Groups                                   |
      | L1 TSS Supervisor DK group | My Work->My Tasks                                          |
      | L1 TSS Supervisor DK group | My Work->My Delegated Tasks                                |
      | L1 TSS Supervisor DK group | My Work->My Notifications                                  |
      | L1 TSS Supervisor DK group | My Work->My Disclosures                                    |
      | L1 TSS Supervisor DK group | Group Work->Alerting Subjects                              |
      | L1 TSS Supervisor DK group | Group Work->All Minor Groups                               |
      | L1 TSS Supervisor DK group | Group Work->All Disclosures                                |
      | L1 TSS Supervisor DK group | Group Work->All Cases                                      |
      | L1 TSS Supervisor DK group | Dashboards->Customer Risk Dashboard                        |
      | L1 TSS Supervisor DK group | Dashboards->Alerts Dashboard                               |
      | L1 TSS Supervisor DK group | Dashboards->Sanction & PEP MIS Alerts                      |
      | L1 TSS Supervisor DK group | Administration->Queuing and Routing->Manage Workflow Rules |
      | L1 TSS Supervisor DK group | Administration->Queuing and Routing->Manage Expressions    |
      | L1 TSS Supervisor DK group | Administration->Queuing and Routing->Import Configuration  |
      | L1 TSS Supervisor DK group | Administration->Queuing and Routing->Export Configuration  |
      | L1 TSS Supervisor DK group | Administration->Auditing->Audit Configuration              |
      | L1 TSS Supervisor DK group | Administration->Auditing->User Summary                     |
      | L1 TSS Supervisor DK group | Administration->Auditing->Permission Analysis              |
      | L1 TSS Supervisor DK group | Administration->Auditing->Role Analysis                    |
      | L1 TSS Supervisor DK group | Administration->Operations->System Metrics                 |
      | L1 TSS Supervisor DK group | Administration->Operations->Server States                  |
      | L1 TSS Supervisor DK group | Administration->Operations->User Activity Traces           |
      | L1 TSS Supervisor DK group | Administration->Operations->Tracing Parameters             |
      | L1 TSS Supervisor DK group | Administration->Operations->Database Release History       |
      | L1 TSS Supervisor DK group | Administration->Operations->Login Notices                  |
      | L1 TSS Supervisor DK group | Administration->Authentication                             |
      | L1 TSS Supervisor DK group | Administration->User Monitoring                            |
      | L1 TSS Supervisor DK group | Administration->Authorisation                              |
      | L1 TSS Supervisor DK group | Administration->Security                                   |
      | L1 TSS Supervisor DK group | Administration->Session Management                         |
      | L1 TSS Supervisor DK group | Administration->Scheduler                                  |
      | L1 TSS Supervisor DK group | Administration->Connectivity                               |
      | L1 TSS Supervisor DK group | Administration->Maintenance                                |
      | L1 TSS Supervisor DK group | Administration->System                                     |
      | L1 TSS Supervisor DK group | Administration->Config Management                          |
      | L1 TSS Supervisor DK group | Administration->Batch Process Monitor                      |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L2InvestigatorRole
    Examples:
      | User Role            | Menu Item                                  |
      | L2 Investigator Role | Dashboards                                 |
      | L2 Investigator Role | Administration                             |
      | L2 Investigator Role | Application Builder                        |
      | L2 Investigator Role | Workflow Configurator                      |
      | L2 Investigator Role | Watchlist Manager                          |
      | L2 Investigator Role | Scenario Manager                           |
      | L2 Investigator Role | Scenario Manager - AML Suspicious Activity |
      | L2 Investigator Role | Scenario Manager - CDD                     |
      | L2 Investigator Role | Scenario Manager - Correspondent Banking   |
      | L2 Investigator Role | Services Manager                           |
      | L2 Investigator Role | Command And Control                        |
      | L2 Investigator Role | Optimization                               |
      | L2 Investigator Role | Performance procedures                     |
      | L2 Investigator Role | My Work->My Alerts->Create Alert           |
      | L2 Investigator Role | My Work->Get Next Alert                    |
      | L2 Investigator Role | My Work->My Minor Groups                   |
      | L2 Investigator Role | My Work->My Delegated Tasks                |
      | L2 Investigator Role | My Work->My Disclosures                    |
      | L2 Investigator Role | Group Work->Alerting Subjects              |
      | L2 Investigator Role | Group Work->All Minor Groups               |
      | L2 Investigator Role | Group Work->All Disclosures                |
      | L2 Investigator Role | Back Office->Subjects->Counterparties      |
      | L2 Investigator Role | Back Office->Accounts                      |
      | L2 Investigator Role | Back Office->Transactions                  |
      | L2 Investigator Role | Back Office->Cards                         |
      | L2 Investigator Role | Back Office->Events                        |
      | L2 Investigator Role | Back Office->Web Events                    |
      | L2 Investigator Role | Back Office->Applications                  |

  @EBE000320-1652
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L2TssInvestigatorDkGroup
    Examples:
      | User Role                    | Menu Item                                  |
      | L2 TSS Investigator DK group | Dashboards                                 |
      | L2 TSS Investigator DK group | Administration                             |
      | L2 TSS Investigator DK group | Application Builder                        |
      | L2 TSS Investigator DK group | Workflow Configurator                      |
      | L2 TSS Investigator DK group | Watchlist Manager                          |
      | L2 TSS Investigator DK group | Scenario Manager                           |
      | L2 TSS Investigator DK group | Scenario Manager - AML Suspicious Activity |
      | L2 TSS Investigator DK group | Scenario Manager - CDD                     |
      | L2 TSS Investigator DK group | Scenario Manager - Correspondent Banking   |
      | L2 TSS Investigator DK group | Services Manager                           |
      | L2 TSS Investigator DK group | Command And Control                        |
      | L2 TSS Investigator DK group | Optimization                               |
      | L2 TSS Investigator DK group | Performance procedures                     |
      | L2 TSS Investigator DK group | My Work->My Alerts->Create Alert           |
      | L2 TSS Investigator DK group | My Work->Get Next Alert                    |
      | L2 TSS Investigator DK group | My Work->My Minor Groups                   |
      | L2 TSS Investigator DK group | My Work->My Delegated Tasks                |
      | L2 TSS Investigator DK group | My Work->My Disclosures                    |
      | L2 TSS Investigator DK group | Group Work->Alerting Subjects              |
      | L2 TSS Investigator DK group | Group Work->All Minor Groups               |
      | L2 TSS Investigator DK group | Group Work->All Disclosures                |
      | L2 TSS Investigator DK group | Back Office->Subjects->Counterparties      |
      | L2 TSS Investigator DK group | Back Office->Accounts                      |
      | L2 TSS Investigator DK group | Back Office->Transactions                  |
      | L2 TSS Investigator DK group | Back Office->Cards                         |
      | L2 TSS Investigator DK group | Back Office->Events                        |
      | L2 TSS Investigator DK group | Back Office->Web Events                    |
      | L2 TSS Investigator DK group | Back Office->Applications                  |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L2TraineeRole
    Examples:
      | User Role       | Menu Item                                  |
      | L2 Trainee Role | Dashboards                                 |
      | L2 Trainee Role | Administration                             |
      | L2 Trainee Role | Application Builder                        |
      | L2 Trainee Role | Workflow Configurator                      |
      | L2 Trainee Role | Watchlist Manager                          |
      | L2 Trainee Role | Scenario Manager                           |
      | L2 Trainee Role | Scenario Manager - AML Suspicious Activity |
      | L2 Trainee Role | Scenario Manager - CDD                     |
      | L2 Trainee Role | Scenario Manager - Correspondent Banking   |
      | L2 Trainee Role | Services Manager                           |
      | L2 Trainee Role | Command And Control                        |
      | L2 Trainee Role | Optimization                               |
      | L2 Trainee Role | Performance procedures                     |
      | L2 Trainee Role | My Work->My Alerts->Create Alert           |
      | L2 Trainee Role | My Work->Get Next Alert                    |
      | L2 Trainee Role | My Work->My Minor Groups                   |
      | L2 Trainee Role | My Work->My Delegated Tasks                |
      | L2 Trainee Role | My Work->My Disclosures                    |
      | L2 Trainee Role | Group Work->Alerting Subjects              |
      | L2 Trainee Role | Group Work->All Minor Groups               |
      | L2 Trainee Role | Group Work->All Disclosures                |
      | L2 Trainee Role | Back Office->Subjects->Counterparties      |
      | L2 Trainee Role | Back Office->Accounts                      |
      | L2 Trainee Role | Back Office->Transactions                  |
      | L2 Trainee Role | Back Office->Cards                         |
      | L2 Trainee Role | Back Office->Events                        |
      | L2 Trainee Role | Back Office->Web Events                    |
      | L2 Trainee Role | Back Office->Applications                  |

  @EBE000320-1652
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L2TssTraineeDkGroup
    Examples:
      | User Role               | Menu Item                                  |
      | L2 TSS Trainee DK group | Dashboards                                 |
      | L2 TSS Trainee DK group | Administration                             |
      | L2 TSS Trainee DK group | Application Builder                        |
      | L2 TSS Trainee DK group | Workflow Configurator                      |
      | L2 TSS Trainee DK group | Watchlist Manager                          |
      | L2 TSS Trainee DK group | Scenario Manager                           |
      | L2 TSS Trainee DK group | Scenario Manager - AML Suspicious Activity |
      | L2 TSS Trainee DK group | Scenario Manager - CDD                     |
      | L2 TSS Trainee DK group | Scenario Manager - Correspondent Banking   |
      | L2 TSS Trainee DK group | Services Manager                           |
      | L2 TSS Trainee DK group | Command And Control                        |
      | L2 TSS Trainee DK group | Optimization                               |
      | L2 TSS Trainee DK group | Performance procedures                     |
      | L2 TSS Trainee DK group | My Work->My Alerts->Create Alert           |
      | L2 TSS Trainee DK group | My Work->Get Next Alert                    |
      | L2 TSS Trainee DK group | My Work->My Minor Groups                   |
      | L2 TSS Trainee DK group | My Work->My Delegated Tasks                |
      | L2 TSS Trainee DK group | My Work->My Disclosures                    |
      | L2 TSS Trainee DK group | Group Work->Alerting Subjects              |
      | L2 TSS Trainee DK group | Group Work->All Minor Groups               |
      | L2 TSS Trainee DK group | Group Work->All Disclosures                |
      | L2 TSS Trainee DK group | Back Office->Subjects->Counterparties      |
      | L2 TSS Trainee DK group | Back Office->Accounts                      |
      | L2 TSS Trainee DK group | Back Office->Transactions                  |
      | L2 TSS Trainee DK group | Back Office->Cards                         |
      | L2 TSS Trainee DK group | Back Office->Events                        |
      | L2 TSS Trainee DK group | Back Office->Web Events                    |
      | L2 TSS Trainee DK group | Back Office->Applications                  |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L2SupervisorRole
    Examples:
      | User Role          | Menu Item                                                  |
      | L2 Supervisor Role | Back Office                                                |
      | L2 Supervisor Role | Application Builder                                        |
      | L2 Supervisor Role | Workflow Configurator                                      |
      | L2 Supervisor Role | Watchlist Manager                                          |
      | L2 Supervisor Role | Scenario Manager                                           |
      | L2 Supervisor Role | Scenario Manager - AML Suspicious Activity                 |
      | L2 Supervisor Role | Scenario Manager - CDD                                     |
      | L2 Supervisor Role | Scenario Manager - Correspondent Banking                   |
      | L2 Supervisor Role | Services Manager                                           |
      | L2 Supervisor Role | Optimization                                               |
      | L2 Supervisor Role | Performance procedures                                     |
      | L2 Supervisor Role | My Work->My Alerts                                         |
      | L2 Supervisor Role | My Work->Get Next Alert                                    |
      | L2 Supervisor Role | My Work->Get Next TF Alert                                 |
      | L2 Supervisor Role | My Work->My Cases                                          |
      | L2 Supervisor Role | My Work->My Minor Groups                                   |
      | L2 Supervisor Role | My Work->My Disclosures                                    |
      | L2 Supervisor Role | Group Work->Alerting Subjects                              |
      | L2 Supervisor Role | Group Work->All Minor Groups                               |
      | L2 Supervisor Role | Group Work->All Disclosures                                |
      | L2 Supervisor Role | Group Work->All Cases                                      |
      | L2 Supervisor Role | Dashboards->Customer Risk Dashboard                        |
      | L2 Supervisor Role | Dashboards->Alerts Dashboard                               |
      | L2 Supervisor Role | Dashboards->Sanction & PEP MIS Alerts                      |
      | L2 Supervisor Role | Administration->Queuing and Routing->Manage Workflow Rules |
      | L2 Supervisor Role | Administration->Queuing and Routing->Manage Expressions    |
      | L2 Supervisor Role | Administration->Queuing and Routing->Import Configuration  |
      | L2 Supervisor Role | Administration->Queuing and Routing->Export Configuration  |
      | L2 Supervisor Role | Administration->Auditing->Audit Configuration              |
      | L2 Supervisor Role | Administration->Auditing->User Summary                     |
      | L2 Supervisor Role | Administration->Auditing->Permission Analysis              |
      | L2 Supervisor Role | Administration->Auditing->Role Analysis                    |
      | L2 Supervisor Role | Administration->Operations->System Metrics                 |
      | L2 Supervisor Role | Administration->Operations->Server States                  |
      | L2 Supervisor Role | Administration->Operations->User Activity Traces           |
      | L2 Supervisor Role | Administration->Operations->Tracing Parameters             |
      | L2 Supervisor Role | Administration->Operations->Database Release History       |
      | L2 Supervisor Role | Administration->Operations->Login Notices                  |
      | L2 Supervisor Role | Administration->Authentication                             |
      | L2 Supervisor Role | Administration->User Monitoring                            |
      | L2 Supervisor Role | Administration->Authorisation                              |
      | L2 Supervisor Role | Administration->Security                                   |
      | L2 Supervisor Role | Administration->Session Management                         |
      | L2 Supervisor Role | Administration->Scheduler                                  |
      | L2 Supervisor Role | Administration->Connectivity                               |
      | L2 Supervisor Role | Administration->Maintenance                                |
      | L2 Supervisor Role | Administration->System                                     |
      | L2 Supervisor Role | Administration->Config Management                          |
      | L2 Supervisor Role | Administration->Batch Process Monitor                      |

  @EBE000320-1652
  @EBE000320-2287
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L2TssSupervisorDkGroup
    Examples:
      | User Role                  | Menu Item                                                  |
      | L2 TSS Supervisor DK group | Back Office                                                |
      | L2 TSS Supervisor DK group | Application Builder                                        |
      | L2 TSS Supervisor DK group | Workflow Configurator                                      |
      | L2 TSS Supervisor DK group | Watchlist Manager                                          |
      | L2 TSS Supervisor DK group | Scenario Manager                                           |
      | L2 TSS Supervisor DK group | Scenario Manager - AML Suspicious Activity                 |
      | L2 TSS Supervisor DK group | Scenario Manager - CDD                                     |
      | L2 TSS Supervisor DK group | Scenario Manager - Correspondent Banking                   |
      | L2 TSS Supervisor DK group | Services Manager                                           |
      | L2 TSS Supervisor DK group | Optimization                                               |
      | L2 TSS Supervisor DK group | Performance procedures                                     |
      | L2 TSS Supervisor DK group | My Work->My Alerts                                         |
      | L2 TSS Supervisor DK group | My Work->Get Next Alert                                    |
      | L2 TSS Supervisor DK group | My Work->Get Next TF Alert                                 |
      | L2 TSS Supervisor DK group | My Work->My Cases                                          |
      | L2 TSS Supervisor DK group | My Work->My Minor Groups                                   |
      | L2 TSS Supervisor DK group | My Work->My Disclosures                                    |
      | L2 TSS Supervisor DK group | Group Work->Alerting Subjects                              |
      | L2 TSS Supervisor DK group | Group Work->All Minor Groups                               |
      | L2 TSS Supervisor DK group | Group Work->All Disclosures                                |
      | L2 TSS Supervisor DK group | Group Work->All Cases                                      |
      | L2 TSS Supervisor DK group | Dashboards->Customer Risk Dashboard                        |
      | L2 TSS Supervisor DK group | Dashboards->Alerts Dashboard                               |
      | L2 TSS Supervisor DK group | Dashboards->Sanction & PEP MIS Alerts                      |
      | L2 TSS Supervisor DK group | Administration->Queuing and Routing->Manage Workflow Rules |
      | L2 TSS Supervisor DK group | Administration->Queuing and Routing->Manage Expressions    |
      | L2 TSS Supervisor DK group | Administration->Queuing and Routing->Import Configuration  |
      | L2 TSS Supervisor DK group | Administration->Queuing and Routing->Export Configuration  |
      | L2 TSS Supervisor DK group | Administration->Auditing->Audit Configuration              |
      | L2 TSS Supervisor DK group | Administration->Auditing->User Summary                     |
      | L2 TSS Supervisor DK group | Administration->Auditing->Permission Analysis              |
      | L2 TSS Supervisor DK group | Administration->Auditing->Role Analysis                    |
      | L2 TSS Supervisor DK group | Administration->Operations->System Metrics                 |
      | L2 TSS Supervisor DK group | Administration->Operations->Server States                  |
      | L2 TSS Supervisor DK group | Administration->Operations->User Activity Traces           |
      | L2 TSS Supervisor DK group | Administration->Operations->Tracing Parameters             |
      | L2 TSS Supervisor DK group | Administration->Operations->Database Release History       |
      | L2 TSS Supervisor DK group | Administration->Operations->Login Notices                  |
      | L2 TSS Supervisor DK group | Administration->Authentication                             |
      | L2 TSS Supervisor DK group | Administration->User Monitoring                            |
      | L2 TSS Supervisor DK group | Administration->Authorisation                              |
      | L2 TSS Supervisor DK group | Administration->Security                                   |
      | L2 TSS Supervisor DK group | Administration->Session Management                         |
      | L2 TSS Supervisor DK group | Administration->Scheduler                                  |
      | L2 TSS Supervisor DK group | Administration->Connectivity                               |
      | L2 TSS Supervisor DK group | Administration->Maintenance                                |
      | L2 TSS Supervisor DK group | Administration->System                                     |
      | L2 TSS Supervisor DK group | Administration->Config Management                          |
      | L2 TSS Supervisor DK group | Administration->Batch Process Monitor                      |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L3SanctionInvestigatorRole
    Examples:
      | User Role                     | Menu Item                                  |
      | L3 Sanction Investigator Role | Dashboards                                 |
      | L3 Sanction Investigator Role | Administration                             |
      | L3 Sanction Investigator Role | Application Builder                        |
      | L3 Sanction Investigator Role | Workflow Configurator                      |
      | L3 Sanction Investigator Role | Watchlist Manager                          |
      | L3 Sanction Investigator Role | Scenario Manager                           |
      | L3 Sanction Investigator Role | Scenario Manager - AML Suspicious Activity |
      | L3 Sanction Investigator Role | Scenario Manager - CDD                     |
      | L3 Sanction Investigator Role | Scenario Manager - Correspondent Banking   |
      | L3 Sanction Investigator Role | Services Manager                           |
      | L3 Sanction Investigator Role | Command And Control                        |
      | L3 Sanction Investigator Role | Optimization                               |
      | L3 Sanction Investigator Role | Performance procedures                     |
      | L3 Sanction Investigator Role | My Work->My Alerts->Create Alert           |
      | L3 Sanction Investigator Role | My Work->Get Next Alert                    |
      | L3 Sanction Investigator Role | My Work->My Minor Groups                   |
      | L3 Sanction Investigator Role | My Work->My Delegated Tasks                |
      | L3 Sanction Investigator Role | My Work->My Disclosures                    |
      | L3 Sanction Investigator Role | Group Work->Alerting Subjects              |
      | L3 Sanction Investigator Role | Group Work->All Minor Groups               |
      | L3 Sanction Investigator Role | Group Work->All Disclosures                |
      | L3 Sanction Investigator Role | Back Office->Subjects->Counterparties      |
      | L3 Sanction Investigator Role | Back Office->Accounts                      |
      | L3 Sanction Investigator Role | Back Office->Transactions                  |
      | L3 Sanction Investigator Role | Back Office->Cards                         |
      | L3 Sanction Investigator Role | Back Office->Events                        |
      | L3 Sanction Investigator Role | Back Office->Web Events                    |
      | L3 Sanction Investigator Role | Back Office->Applications                  |
      | L3 Sanction Investigator Role | My Work->Get Next TF Alert                 |

  @EBE000320-1652
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L3TssSanctionInvestigatorDkGroup
    Examples:
      | User Role                             | Menu Item                                  |
      | L3 TSS Sanction Investigator DK group | Dashboards                                 |
      | L3 TSS Sanction Investigator DK group | Administration                             |
      | L3 TSS Sanction Investigator DK group | Application Builder                        |
      | L3 TSS Sanction Investigator DK group | Workflow Configurator                      |
      | L3 TSS Sanction Investigator DK group | Watchlist Manager                          |
      | L3 TSS Sanction Investigator DK group | Scenario Manager                           |
      | L3 TSS Sanction Investigator DK group | Scenario Manager - AML Suspicious Activity |
      | L3 TSS Sanction Investigator DK group | Scenario Manager - CDD                     |
      | L3 TSS Sanction Investigator DK group | Scenario Manager - Correspondent Banking   |
      | L3 TSS Sanction Investigator DK group | Services Manager                           |
      | L3 TSS Sanction Investigator DK group | Command And Control                        |
      | L3 TSS Sanction Investigator DK group | Optimization                               |
      | L3 TSS Sanction Investigator DK group | Performance procedures                     |
      | L3 TSS Sanction Investigator DK group | My Work->My Alerts->Create Alert           |
      | L3 TSS Sanction Investigator DK group | My Work->Get Next Alert                    |
      | L3 TSS Sanction Investigator DK group | My Work->My Minor Groups                   |
      | L3 TSS Sanction Investigator DK group | My Work->My Delegated Tasks                |
      | L3 TSS Sanction Investigator DK group | My Work->My Disclosures                    |
      | L3 TSS Sanction Investigator DK group | Group Work->Alerting Subjects              |
      | L3 TSS Sanction Investigator DK group | Group Work->All Minor Groups               |
      | L3 TSS Sanction Investigator DK group | Group Work->All Disclosures                |
      | L3 TSS Sanction Investigator DK group | Back Office->Subjects->Counterparties      |
      | L3 TSS Sanction Investigator DK group | Back Office->Accounts                      |
      | L3 TSS Sanction Investigator DK group | Back Office->Transactions                  |
      | L3 TSS Sanction Investigator DK group | Back Office->Cards                         |
      | L3 TSS Sanction Investigator DK group | Back Office->Events                        |
      | L3 TSS Sanction Investigator DK group | Back Office->Web Events                    |
      | L3 TSS Sanction Investigator DK group | Back Office->Applications                  |
      | L3 TSS Sanction Investigator DK group | My Work->Get Next TF Alert                 |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L3FraudInvestigatorRole
    Examples:
      | User Role                  | Menu Item                                  |
      | L3 Fraud Investigator Role | Dashboards                                 |
      | L3 Fraud Investigator Role | Administration                             |
      | L3 Fraud Investigator Role | Application Builder                        |
      | L3 Fraud Investigator Role | Workflow Configurator                      |
      | L3 Fraud Investigator Role | Watchlist Manager                          |
      | L3 Fraud Investigator Role | Scenario Manager                           |
      | L3 Fraud Investigator Role | Scenario Manager - AML Suspicious Activity |
      | L3 Fraud Investigator Role | Scenario Manager - CDD                     |
      | L3 Fraud Investigator Role | Scenario Manager - Correspondent Banking   |
      | L3 Fraud Investigator Role | Services Manager                           |
      | L3 Fraud Investigator Role | Command And Control                        |
      | L3 Fraud Investigator Role | Optimization                               |
      | L3 Fraud Investigator Role | Performance procedures                     |
      | L3 Fraud Investigator Role | My Work->My Alerts->Create Alert           |
      | L3 Fraud Investigator Role | My Work->Get Next Alert                    |
      | L3 Fraud Investigator Role | My Work->My Minor Groups                   |
      | L3 Fraud Investigator Role | My Work->My Delegated Tasks                |
      | L3 Fraud Investigator Role | My Work->My Disclosures                    |
      | L3 Fraud Investigator Role | Group Work->Alerting Subjects              |
      | L3 Fraud Investigator Role | Group Work->All Minor Groups               |
      | L3 Fraud Investigator Role | Group Work->All Disclosures                |
      | L3 Fraud Investigator Role | Back Office->Subjects->Counterparties      |
      | L3 Fraud Investigator Role | Back Office->Accounts                      |
      | L3 Fraud Investigator Role | Back Office->Transactions                  |
      | L3 Fraud Investigator Role | Back Office->Cards                         |
      | L3 Fraud Investigator Role | Back Office->Events                        |
      | L3 Fraud Investigator Role | Back Office->Web Events                    |
      | L3 Fraud Investigator Role | Back Office->Applications                  |
      | L3 Fraud Investigator Role | My Work->Get Next TF Alert                 |

  @EBE000320-1652
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L3TssFraudInvestigatorDkGroup
    Examples:
      | User Role                          | Menu Item                                  |
      | L3 TSS Fraud Investigator DK group | Dashboards                                 |
      | L3 TSS Fraud Investigator DK group | Administration                             |
      | L3 TSS Fraud Investigator DK group | Application Builder                        |
      | L3 TSS Fraud Investigator DK group | Workflow Configurator                      |
      | L3 TSS Fraud Investigator DK group | Watchlist Manager                          |
      | L3 TSS Fraud Investigator DK group | Scenario Manager                           |
      | L3 TSS Fraud Investigator DK group | Scenario Manager - AML Suspicious Activity |
      | L3 TSS Fraud Investigator DK group | Scenario Manager - CDD                     |
      | L3 TSS Fraud Investigator DK group | Scenario Manager - Correspondent Banking   |
      | L3 TSS Fraud Investigator DK group | Services Manager                           |
      | L3 TSS Fraud Investigator DK group | Command And Control                        |
      | L3 TSS Fraud Investigator DK group | Optimization                               |
      | L3 TSS Fraud Investigator DK group | Performance procedures                     |
      | L3 TSS Fraud Investigator DK group | My Work->My Alerts->Create Alert           |
      | L3 TSS Fraud Investigator DK group | My Work->Get Next Alert                    |
      | L3 TSS Fraud Investigator DK group | My Work->My Minor Groups                   |
      | L3 TSS Fraud Investigator DK group | My Work->My Delegated Tasks                |
      | L3 TSS Fraud Investigator DK group | My Work->My Disclosures                    |
      | L3 TSS Fraud Investigator DK group | Group Work->Alerting Subjects              |
      | L3 TSS Fraud Investigator DK group | Group Work->All Minor Groups               |
      | L3 TSS Fraud Investigator DK group | Group Work->All Disclosures                |
      | L3 TSS Fraud Investigator DK group | Back Office->Subjects->Counterparties      |
      | L3 TSS Fraud Investigator DK group | Back Office->Accounts                      |
      | L3 TSS Fraud Investigator DK group | Back Office->Transactions                  |
      | L3 TSS Fraud Investigator DK group | Back Office->Cards                         |
      | L3 TSS Fraud Investigator DK group | Back Office->Events                        |
      | L3 TSS Fraud Investigator DK group | Back Office->Web Events                    |
      | L3 TSS Fraud Investigator DK group | Back Office->Applications                  |
      | L3 TSS Fraud Investigator DK group | My Work->Get Next TF Alert                 |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L3SanctionTraineeRole
    Examples:
      | User Role                | Menu Item                                  |
      | L3 Sanction Trainee Role | Dashboards                                 |
      | L3 Sanction Trainee Role | Administration                             |
      | L3 Sanction Trainee Role | Application Builder                        |
      | L3 Sanction Trainee Role | Workflow Configurator                      |
      | L3 Sanction Trainee Role | Watchlist Manager                          |
      | L3 Sanction Trainee Role | Scenario Manager                           |
      | L3 Sanction Trainee Role | Scenario Manager - AML Suspicious Activity |
      | L3 Sanction Trainee Role | Scenario Manager - CDD                     |
      | L3 Sanction Trainee Role | Scenario Manager - Correspondent Banking   |
      | L3 Sanction Trainee Role | Services Manager                           |
      | L3 Sanction Trainee Role | Command And Control                        |
      | L3 Sanction Trainee Role | Optimization                               |
      | L3 Sanction Trainee Role | Performance procedures                     |
      | L3 Sanction Trainee Role | My Work->My Alerts->Create Alert           |
      | L3 Sanction Trainee Role | My Work->Get Next Alert                    |
      | L3 Sanction Trainee Role | My Work->My Minor Groups                   |
      | L3 Sanction Trainee Role | My Work->My Delegated Tasks                |
      | L3 Sanction Trainee Role | My Work->My Disclosures                    |
      | L3 Sanction Trainee Role | Group Work->Alerting Subjects              |
      | L3 Sanction Trainee Role | Group Work->All Minor Groups               |
      | L3 Sanction Trainee Role | Group Work->All Disclosures                |
      | L3 Sanction Trainee Role | Back Office->Subjects->Counterparties      |
      | L3 Sanction Trainee Role | Back Office->Accounts                      |
      | L3 Sanction Trainee Role | Back Office->Transactions                  |
      | L3 Sanction Trainee Role | Back Office->Cards                         |
      | L3 Sanction Trainee Role | Back Office->Events                        |
      | L3 Sanction Trainee Role | Back Office->Web Events                    |
      | L3 Sanction Trainee Role | Back Office->Applications                  |
      | L3 Sanction Trainee Role | My Work->Get Next TF Alert                 |

  @EBE000320-1652
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L3TssSanctionTraineeDkGroup
    Examples:
      | User Role                        | Menu Item                                  |
      | L3 TSS Sanction Trainee DK group | Dashboards                                 |
      | L3 TSS Sanction Trainee DK group | Administration                             |
      | L3 TSS Sanction Trainee DK group | Application Builder                        |
      | L3 TSS Sanction Trainee DK group | Workflow Configurator                      |
      | L3 TSS Sanction Trainee DK group | Watchlist Manager                          |
      | L3 TSS Sanction Trainee DK group | Scenario Manager                           |
      | L3 TSS Sanction Trainee DK group | Scenario Manager - AML Suspicious Activity |
      | L3 TSS Sanction Trainee DK group | Scenario Manager - CDD                     |
      | L3 TSS Sanction Trainee DK group | Scenario Manager - Correspondent Banking   |
      | L3 TSS Sanction Trainee DK group | Services Manager                           |
      | L3 TSS Sanction Trainee DK group | Command And Control                        |
      | L3 TSS Sanction Trainee DK group | Optimization                               |
      | L3 TSS Sanction Trainee DK group | Performance procedures                     |
      | L3 TSS Sanction Trainee DK group | My Work->My Alerts->Create Alert           |
      | L3 TSS Sanction Trainee DK group | My Work->Get Next Alert                    |
      | L3 TSS Sanction Trainee DK group | My Work->My Minor Groups                   |
      | L3 TSS Sanction Trainee DK group | My Work->My Delegated Tasks                |
      | L3 TSS Sanction Trainee DK group | My Work->My Disclosures                    |
      | L3 TSS Sanction Trainee DK group | Group Work->Alerting Subjects              |
      | L3 TSS Sanction Trainee DK group | Group Work->All Minor Groups               |
      | L3 TSS Sanction Trainee DK group | Group Work->All Disclosures                |
      | L3 TSS Sanction Trainee DK group | Back Office->Subjects->Counterparties      |
      | L3 TSS Sanction Trainee DK group | Back Office->Accounts                      |
      | L3 TSS Sanction Trainee DK group | Back Office->Transactions                  |
      | L3 TSS Sanction Trainee DK group | Back Office->Cards                         |
      | L3 TSS Sanction Trainee DK group | Back Office->Events                        |
      | L3 TSS Sanction Trainee DK group | Back Office->Web Events                    |
      | L3 TSS Sanction Trainee DK group | Back Office->Applications                  |
      | L3 TSS Sanction Trainee DK group | My Work->Get Next TF Alert                 |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L3FraudTraineeRole
    Examples:
      | User Role             | Menu Item                                  |
      | L3 Fraud Trainee Role | Dashboards                                 |
      | L3 Fraud Trainee Role | Administration                             |
      | L3 Fraud Trainee Role | Application Builder                        |
      | L3 Fraud Trainee Role | Workflow Configurator                      |
      | L3 Fraud Trainee Role | Watchlist Manager                          |
      | L3 Fraud Trainee Role | Scenario Manager                           |
      | L3 Fraud Trainee Role | Scenario Manager - AML Suspicious Activity |
      | L3 Fraud Trainee Role | Scenario Manager - CDD                     |
      | L3 Fraud Trainee Role | Scenario Manager - Correspondent Banking   |
      | L3 Fraud Trainee Role | Services Manager                           |
      | L3 Fraud Trainee Role | Command And Control                        |
      | L3 Fraud Trainee Role | Optimization                               |
      | L3 Fraud Trainee Role | Performance procedures                     |
      | L3 Fraud Trainee Role | My Work->My Alerts->Create Alert           |
      | L3 Fraud Trainee Role | My Work->Get Next Alert                    |
      | L3 Fraud Trainee Role | My Work->My Minor Groups                   |
      | L3 Fraud Trainee Role | My Work->My Delegated Tasks                |
      | L3 Fraud Trainee Role | My Work->My Disclosures                    |
      | L3 Fraud Trainee Role | Group Work->Alerting Subjects              |
      | L3 Fraud Trainee Role | Group Work->All Minor Groups               |
      | L3 Fraud Trainee Role | Group Work->All Disclosures                |
      | L3 Fraud Trainee Role | Back Office->Subjects->Counterparties      |
      | L3 Fraud Trainee Role | Back Office->Accounts                      |
      | L3 Fraud Trainee Role | Back Office->Transactions                  |
      | L3 Fraud Trainee Role | Back Office->Cards                         |
      | L3 Fraud Trainee Role | Back Office->Events                        |
      | L3 Fraud Trainee Role | Back Office->Web Events                    |
      | L3 Fraud Trainee Role | Back Office->Applications                  |
      | L3 Fraud Trainee Role | My Work->Get Next TF Alert                 |

  @EBE000320-1652
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L3TssFraudTraineeDkGroup
    Examples:
      | User Role                     | Menu Item                                  |
      | L3 TSS Fraud Trainee DK group | Dashboards                                 |
      | L3 TSS Fraud Trainee DK group | Administration                             |
      | L3 TSS Fraud Trainee DK group | Application Builder                        |
      | L3 TSS Fraud Trainee DK group | Workflow Configurator                      |
      | L3 TSS Fraud Trainee DK group | Watchlist Manager                          |
      | L3 TSS Fraud Trainee DK group | Scenario Manager                           |
      | L3 TSS Fraud Trainee DK group | Scenario Manager - AML Suspicious Activity |
      | L3 TSS Fraud Trainee DK group | Scenario Manager - CDD                     |
      | L3 TSS Fraud Trainee DK group | Scenario Manager - Correspondent Banking   |
      | L3 TSS Fraud Trainee DK group | Services Manager                           |
      | L3 TSS Fraud Trainee DK group | Command And Control                        |
      | L3 TSS Fraud Trainee DK group | Optimization                               |
      | L3 TSS Fraud Trainee DK group | Performance procedures                     |
      | L3 TSS Fraud Trainee DK group | My Work->My Alerts->Create Alert           |
      | L3 TSS Fraud Trainee DK group | My Work->Get Next Alert                    |
      | L3 TSS Fraud Trainee DK group | My Work->My Minor Groups                   |
      | L3 TSS Fraud Trainee DK group | My Work->My Delegated Tasks                |
      | L3 TSS Fraud Trainee DK group | My Work->My Disclosures                    |
      | L3 TSS Fraud Trainee DK group | Group Work->Alerting Subjects              |
      | L3 TSS Fraud Trainee DK group | Group Work->All Minor Groups               |
      | L3 TSS Fraud Trainee DK group | Group Work->All Disclosures                |
      | L3 TSS Fraud Trainee DK group | Back Office->Subjects->Counterparties      |
      | L3 TSS Fraud Trainee DK group | Back Office->Accounts                      |
      | L3 TSS Fraud Trainee DK group | Back Office->Transactions                  |
      | L3 TSS Fraud Trainee DK group | Back Office->Cards                         |
      | L3 TSS Fraud Trainee DK group | Back Office->Events                        |
      | L3 TSS Fraud Trainee DK group | Back Office->Web Events                    |
      | L3 TSS Fraud Trainee DK group | Back Office->Applications                  |
      | L3 TSS Fraud Trainee DK group | My Work->Get Next TF Alert                 |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @L3SupervisorRole
    Examples:
      | User Role          | Menu Item                                                  |
      | L3 Supervisor Role | Back Office                                                |
      | L3 Supervisor Role | Application Builder                                        |
      | L3 Supervisor Role | Workflow Configurator                                      |
      | L3 Supervisor Role | Watchlist Manager                                          |
      | L3 Supervisor Role | Scenario Manager                                           |
      | L3 Supervisor Role | Scenario Manager - AML Suspicious Activity                 |
      | L3 Supervisor Role | Scenario Manager - CDD                                     |
      | L3 Supervisor Role | Scenario Manager - Correspondent Banking                   |
      | L3 Supervisor Role | Services Manager                                           |
      | L3 Supervisor Role | Optimization                                               |
      | L3 Supervisor Role | Performance procedures                                     |
      | L3 Supervisor Role | My Work->My Alerts                                         |
      | L3 Supervisor Role | My Work->Get Next Alert                                    |
      | L3 Supervisor Role | My Work->Get Next TF Alert                                 |
      | L3 Supervisor Role | My Work->My Cases                                          |
      | L3 Supervisor Role | My Work->My Minor Groups                                   |
      | L3 Supervisor Role | My Work->My Disclosures                                    |
      | L3 Supervisor Role | Group Work->Alerting Subjects                              |
      | L3 Supervisor Role | Group Work->All Minor Groups                               |
      | L3 Supervisor Role | Group Work->All Disclosures                                |
      | L3 Supervisor Role | Group Work->All Cases                                      |
      | L3 Supervisor Role | Dashboards->Customer Risk Dashboard                        |
      | L3 Supervisor Role | Dashboards->Alerts Dashboard                               |
      | L3 Supervisor Role | Dashboards->Sanction & PEP MIS Alerts                      |
      | L3 Supervisor Role | Administration->Queuing and Routing->Manage Workflow Rules |
      | L3 Supervisor Role | Administration->Queuing and Routing->Manage Expressions    |
      | L3 Supervisor Role | Administration->Queuing and Routing->Import Configuration  |
      | L3 Supervisor Role | Administration->Queuing and Routing->Export Configuration  |
      | L3 Supervisor Role | Administration->Auditing->Audit Configuration              |
      | L3 Supervisor Role | Administration->Auditing->User Summary                     |
      | L3 Supervisor Role | Administration->Auditing->Permission Analysis              |
      | L3 Supervisor Role | Administration->Auditing->Role Analysis                    |
      | L3 Supervisor Role | Administration->Operations->System Metrics                 |
      | L3 Supervisor Role | Administration->Operations->Server States                  |
      | L3 Supervisor Role | Administration->Operations->User Activity Traces           |
      | L3 Supervisor Role | Administration->Operations->Tracing Parameters             |
      | L3 Supervisor Role | Administration->Operations->Database Release History       |
      | L3 Supervisor Role | Administration->Operations->Login Notices                  |
      | L3 Supervisor Role | Administration->Authentication                             |
      | L3 Supervisor Role | Administration->User Monitoring                            |
      | L3 Supervisor Role | Administration->Authorisation                              |
      | L3 Supervisor Role | Administration->Security                                   |
      | L3 Supervisor Role | Administration->Session Management                         |
      | L3 Supervisor Role | Administration->Scheduler                                  |
      | L3 Supervisor Role | Administration->Connectivity                               |
      | L3 Supervisor Role | Administration->Maintenance                                |
      | L3 Supervisor Role | Administration->System                                     |
      | L3 Supervisor Role | Administration->Config Management                          |
      | L3 Supervisor Role | Administration->Batch Process Monitor                      |

  @EBE000320-1652
  @EBE000320-2287
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L3TssSupervisorDkGroup
    Examples:
      | User Role                  | Menu Item                                                  |
      | L3 TSS Supervisor DK group | Back Office                                                |
      | L3 TSS Supervisor DK group | Application Builder                                        |
      | L3 TSS Supervisor DK group | Workflow Configurator                                      |
      | L3 TSS Supervisor DK group | Watchlist Manager                                          |
      | L3 TSS Supervisor DK group | Scenario Manager                                           |
      | L3 TSS Supervisor DK group | Scenario Manager - AML Suspicious Activity                 |
      | L3 TSS Supervisor DK group | Scenario Manager - CDD                                     |
      | L3 TSS Supervisor DK group | Scenario Manager - Correspondent Banking                   |
      | L3 TSS Supervisor DK group | Services Manager                                           |
      | L3 TSS Supervisor DK group | Optimization                                               |
      | L3 TSS Supervisor DK group | Performance procedures                                     |
      | L3 TSS Supervisor DK group | My Work->My Alerts                                         |
      | L3 TSS Supervisor DK group | My Work->Get Next Alert                                    |
      | L3 TSS Supervisor DK group | My Work->Get Next TF Alert                                 |
      | L3 TSS Supervisor DK group | My Work->My Cases                                          |
      | L3 TSS Supervisor DK group | My Work->My Minor Groups                                   |
      | L3 TSS Supervisor DK group | My Work->My Disclosures                                    |
      | L3 TSS Supervisor DK group | Group Work->Alerting Subjects                              |
      | L3 TSS Supervisor DK group | Group Work->All Minor Groups                               |
      | L3 TSS Supervisor DK group | Group Work->All Disclosures                                |
      | L3 TSS Supervisor DK group | Group Work->All Cases                                      |
      | L3 TSS Supervisor DK group | Dashboards->Customer Risk Dashboard                        |
      | L3 TSS Supervisor DK group | Dashboards->Alerts Dashboard                               |
      | L3 TSS Supervisor DK group | Dashboards->Sanction & PEP MIS Alerts                      |
      | L3 TSS Supervisor DK group | Administration->Queuing and Routing->Manage Workflow Rules |
      | L3 TSS Supervisor DK group | Administration->Queuing and Routing->Manage Expressions    |
      | L3 TSS Supervisor DK group | Administration->Queuing and Routing->Import Configuration  |
      | L3 TSS Supervisor DK group | Administration->Queuing and Routing->Export Configuration  |
      | L3 TSS Supervisor DK group | Administration->Auditing->Audit Configuration              |
      | L3 TSS Supervisor DK group | Administration->Auditing->User Summary                     |
      | L3 TSS Supervisor DK group | Administration->Auditing->Permission Analysis              |
      | L3 TSS Supervisor DK group | Administration->Auditing->Role Analysis                    |
      | L3 TSS Supervisor DK group | Administration->Operations->System Metrics                 |
      | L3 TSS Supervisor DK group | Administration->Operations->Server States                  |
      | L3 TSS Supervisor DK group | Administration->Operations->User Activity Traces           |
      | L3 TSS Supervisor DK group | Administration->Operations->Tracing Parameters             |
      | L3 TSS Supervisor DK group | Administration->Operations->Database Release History       |
      | L3 TSS Supervisor DK group | Administration->Operations->Login Notices                  |
      | L3 TSS Supervisor DK group | Administration->Authentication                             |
      | L3 TSS Supervisor DK group | Administration->User Monitoring                            |
      | L3 TSS Supervisor DK group | Administration->Authorisation                              |
      | L3 TSS Supervisor DK group | Administration->Security                                   |
      | L3 TSS Supervisor DK group | Administration->Session Management                         |
      | L3 TSS Supervisor DK group | Administration->Scheduler                                  |
      | L3 TSS Supervisor DK group | Administration->Connectivity                               |
      | L3 TSS Supervisor DK group | Administration->Maintenance                                |
      | L3 TSS Supervisor DK group | Administration->System                                     |
      | L3 TSS Supervisor DK group | Administration->Config Management                          |
      | L3 TSS Supervisor DK group | Administration->Batch Process Monitor                      |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @WLMManualScreeningRole
  @temp_EBE000320-2389Regression
    Examples:
      | User Role                 | Menu Item                                  |
      | WLM Manual Screening Role | My Work                                    |
      | WLM Manual Screening Role | Group Work                                 |
      | WLM Manual Screening Role | Back Office                                |
      | WLM Manual Screening Role | Dashboards                                 |
      | WLM Manual Screening Role | Administration                             |
      | WLM Manual Screening Role | Application Builder                        |
      | WLM Manual Screening Role | Workflow Configurator                      |
      | WLM Manual Screening Role | Scenario Manager                           |
      | WLM Manual Screening Role | Scenario Manager - AML Suspicious Activity |
      | WLM Manual Screening Role | Scenario Manager - CDD                     |
      | WLM Manual Screening Role | Scenario Manager - Correspondent Banking   |
      | WLM Manual Screening Role | Services Manager                           |
      | WLM Manual Screening Role | Command And Control                        |
      | WLM Manual Screening Role | Optimization                               |
      | WLM Manual Screening Role | Performance procedures                     |
      | WLM Manual Screening Role | Watchlist Manager->Lists                   |
      | WLM Manual Screening Role | Watchlist Manager->Administration          |
      | WLM Manual Screening Role | Watchlist Manager->Business Areas          |
      | WLM Manual Screening Role | Watchlist Manager->Processing              |
      | WLM Manual Screening Role | Watchlist Manager->Match Exclusion         |
      | WLM Manual Screening Role | Watchlist Manager->Email Admin Table       |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @WatchlistAdministratorRole
  @temp_EBE000320-2389Regression
    Examples:
      | User Role                    | Menu Item                                                               |
      | Watchlist Administrator Role | My Work                                                                 |
      | Watchlist Administrator Role | Group Work                                                              |
      | Watchlist Administrator Role | Back Office                                                             |
      | Watchlist Administrator Role | Dashboards                                                              |
      | Watchlist Administrator Role | Administration                                                          |
      | Watchlist Administrator Role | Application Builder                                                     |
      | Watchlist Administrator Role | Workflow Configurator                                                   |
      | Watchlist Administrator Role | Scenario Manager                                                        |
      | Watchlist Administrator Role | Scenario Manager - AML Suspicious Activity                              |
      | Watchlist Administrator Role | Scenario Manager - CDD                                                  |
      | Watchlist Administrator Role | Scenario Manager - Correspondent Banking                                |
      | Watchlist Administrator Role | Services Manager                                                        |
      | Watchlist Administrator Role | Command And Control                                                     |
      | Watchlist Administrator Role | Optimization                                                            |
      | Watchlist Administrator Role | Performance procedures                                                  |
      | Watchlist Administrator Role | Watchlist Manager->Business Areas                                       |
      | Watchlist Administrator Role | Watchlist Manager->Ad hoc Lookup                                        |
      | Watchlist Administrator Role | Watchlist Manager->Match Exclusion                                      |
      | Watchlist Administrator Role | Watchlist Manager->Email Admin Table                                    |
      | Watchlist Administrator Role | Watchlist Manager->Lists->Worldcheck                                    |
      | Watchlist Administrator Role | Watchlist Manager->Lists->Accuity                                       |
      | Watchlist Administrator Role | Watchlist Manager->Administration->Data Source Manager                  |
      | Watchlist Administrator Role | Watchlist Manager->Administration->Data Source Checks                   |
      | Watchlist Administrator Role | Watchlist Manager->Administration->Data Labels                          |
      | Watchlist Administrator Role | Watchlist Manager->Administration->Export WLM config                    |
      | Watchlist Administrator Role | Watchlist Manager->Administration->Import WLM config                    |
      | Watchlist Administrator Role | Watchlist Manager->Administration->Check Reason Manager                 |
      | Watchlist Administrator Role | Watchlist Manager->Administration->Text Normalization Rule Sets         |
      | Watchlist Administrator Role | Watchlist Manager->Administration->Text Normalization Data Source Rules |
      | Watchlist Administrator Role | Watchlist Manager->Administration->Text Normalization Watch List Rules  |
      | Watchlist Administrator Role | Watchlist Manager->Administration->Text Normalization Test              |
      | Watchlist Administrator Role | Watchlist Manager->Administration->WLM Metrcis                          |
      | Watchlist Administrator Role | Watchlist Manager->Administration->WLM Indexes Metrcis                  |
      | Watchlist Administrator Role | Watchlist Manager->Administration->ReCalculate BO Screening Flag        |
      | Watchlist Administrator Role | Watchlist Manager->Processing->Batch Processing                         |
      | Watchlist Administrator Role | Watchlist Manager->Processing->Business Area Processing                 |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @MatchExclusionAdministratorRole
  @temp_EBE000320-2389Regression
    Examples:
      | User Role                          | Menu Item                                                        |
      | Match Exclusion Administrator Role | My Work                                                          |
      | Match Exclusion Administrator Role | Group Work                                                       |
      | Match Exclusion Administrator Role | Back Office                                                      |
      | Match Exclusion Administrator Role | Dashboards                                                       |
      | Match Exclusion Administrator Role | Administration                                                   |
      | Match Exclusion Administrator Role | Application Builder                                              |
      | Match Exclusion Administrator Role | Workflow Configurator                                            |
      | Match Exclusion Administrator Role | Scenario Manager                                                 |
      | Match Exclusion Administrator Role | Scenario Manager - AML Suspicious Activity                       |
      | Match Exclusion Administrator Role | Scenario Manager - CDD                                           |
      | Match Exclusion Administrator Role | Scenario Manager - Correspondent Banking                         |
      | Match Exclusion Administrator Role | Services Manager                                                 |
      | Match Exclusion Administrator Role | Command And Control                                              |
      | Match Exclusion Administrator Role | Optimization                                                     |
      | Match Exclusion Administrator Role | Performance procedures                                           |
      | Match Exclusion Administrator Role | Watchlist Manager->Business Areas                                |
      | Match Exclusion Administrator Role | Watchlist Manager->Email Admin Table                             |
      | Match Exclusion Administrator Role | Watchlist Manager->Lists                                         |
      | Match Exclusion Administrator Role | Watchlist Manager->Ad hoc Lookup                                 |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->ReCalculate BO Screening Flag |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->Data Source Manager           |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->Data Source Checks            |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->Data Labels                   |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->Export WLM config             |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->Import WLM config             |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->Check Reason Manager          |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->WLM Metrcis                   |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->WLM Indexes Metrcis           |
      | Match Exclusion Administrator Role | Watchlist Manager->Processing->Batch Processing                  |
      | Match Exclusion Administrator Role | Watchlist Manager->Processing->Business Area Processing          |
      | Match Exclusion Administrator Role | Watchlist Manager->Match Exclusion->Ad Hoc Lookup                |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @WLMScreeningAdministratorRole
  @temp_EBE000320-2389Regression
    Examples:
      | User Role                        | Menu Item                                                               |
      | WLM Screening Administrator Role | My Work                                                                 |
      | WLM Screening Administrator Role | Group Work                                                              |
      | WLM Screening Administrator Role | Back Office                                                             |
      | WLM Screening Administrator Role | Dashboards                                                              |
      | WLM Screening Administrator Role | Administration                                                          |
      | WLM Screening Administrator Role | Application Builder                                                     |
      | WLM Screening Administrator Role | Workflow Configurator                                                   |
      | WLM Screening Administrator Role | Scenario Manager                                                        |
      | WLM Screening Administrator Role | Scenario Manager - AML Suspicious Activity                              |
      | WLM Screening Administrator Role | Scenario Manager - CDD                                                  |
      | WLM Screening Administrator Role | Scenario Manager - Correspondent Banking                                |
      | WLM Screening Administrator Role | Services Manager                                                        |
      | WLM Screening Administrator Role | Command And Control                                                     |
      | WLM Screening Administrator Role | Optimization                                                            |
      | WLM Screening Administrator Role | Performance procedures                                                  |
      | WLM Screening Administrator Role | Watchlist Manager->Lists                                                |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->ReCalculate BO Screening Flag        |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->Text Normalization Rule Sets         |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->Text Normalization Data Source Rules |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->Text Normalization Watch List Rules  |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->Text Normalization Test              |
      | WLM Screening Administrator Role | Watchlist Manager->Match Exclusion                                      |
      | WLM Screening Administrator Role | Watchlist Manager->Email Admin Table                                    |

  @EBE000320-1630
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @WLMAlertInvestigationAdministratorRole
  @temp_EBE000320-2389Regression
    Examples:
      | User Role                                  | Menu Item                                                |
      | WLM Alert Investigation Administrator Role | My Work                                                  |
      | WLM Alert Investigation Administrator Role | Group Work                                               |
      | WLM Alert Investigation Administrator Role | Back Office                                              |
      | WLM Alert Investigation Administrator Role | Dashboards                                               |
      | WLM Alert Investigation Administrator Role | Workflow Configurator                                    |
      | WLM Alert Investigation Administrator Role | Scenario Manager                                         |
      | WLM Alert Investigation Administrator Role | Scenario Manager - AML Suspicious Activity               |
      | WLM Alert Investigation Administrator Role | Scenario Manager - CDD                                   |
      | WLM Alert Investigation Administrator Role | Scenario Manager - Correspondent Banking                 |
      | WLM Alert Investigation Administrator Role | Services Manager                                         |
      | WLM Alert Investigation Administrator Role | Command And Control                                      |
      | WLM Alert Investigation Administrator Role | Optimization                                             |
      | WLM Alert Investigation Administrator Role | Performance procedures                                   |
      | WLM Alert Investigation Administrator Role | Watchlist Manager->Lists                                 |
      | WLM Alert Investigation Administrator Role | Watchlist Manager->Administration                        |
      | WLM Alert Investigation Administrator Role | Watchlist Manager->Business Areas                        |
      | WLM Alert Investigation Administrator Role | Watchlist Manager->Processing                            |
      | WLM Alert Investigation Administrator Role | Watchlist Manager->Match Exclusion                       |
      | WLM Alert Investigation Administrator Role | Administration->Authentication                           |
      | WLM Alert Investigation Administrator Role | Administration->User Monitoring                          |
      | WLM Alert Investigation Administrator Role | Administration->Authorisation                            |
      | WLM Alert Investigation Administrator Role | Administration->Auditing                                 |
      | WLM Alert Investigation Administrator Role | Administration->Security                                 |
      | WLM Alert Investigation Administrator Role | Administration->Session Management                       |
      | WLM Alert Investigation Administrator Role | Administration->Operations                               |
      | WLM Alert Investigation Administrator Role | Application Builder->View All Applications               |
      | WLM Alert Investigation Administrator Role | Application Builder->Release Management Application      |
      | WLM Alert Investigation Administrator Role | Application Builder->New Application                     |
      | WLM Alert Investigation Administrator Role | Application Builder->Wizards                             |
      | WLM Alert Investigation Administrator Role | Application Builder->Import Application                  |
      | WLM Alert Investigation Administrator Role | Application Builder->Reload Applications                 |
      | WLM Alert Investigation Administrator Role | Application Builder->Search                              |
      | WLM Alert Investigation Administrator Role | Application Builder->Set up                              |
      | WLM Alert Investigation Administrator Role | Application Builder->Dashboard Manager                   |
      | WLM Alert Investigation Administrator Role | Application Builder->SQL Test Results                    |
      | WLM Alert Investigation Administrator Role | Application Builder->FTS Entity Configuration            |
      | WLM Alert Investigation Administrator Role | Application Builder->Procedures                          |
      | WLM Alert Investigation Administrator Role | Application Builder->Application Triggers                |
      | WLM Alert Investigation Administrator Role | Application Builder->Conflicts                           |
      | WLM Alert Investigation Administrator Role | Application Builder->Dependency Graph (for Oracle only)  |
      | WLM Alert Investigation Administrator Role | Application Builder->DB Objects Search (for Oracle only) |

  @EBE000320-1652
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @L3TssInternationalUnitsInvestigatorCnGroup
    Examples:
      | User Role                                        | Menu Item                                            |
      | L3 TSS International Units Investigator CN group | Workflow Configurator                                |
      | L3 TSS International Units Investigator CN group | Watchlist Manager                                    |
      | L3 TSS International Units Investigator CN group | Scenario Manager                                     |
      | L3 TSS International Units Investigator CN group | Scenario Manager - AML Suspicious Activity           |
      | L3 TSS International Units Investigator CN group | Scenario Manager - CDD                               |
      | L3 TSS International Units Investigator CN group | Scenario Manager - Correspondent Banking             |
      | L3 TSS International Units Investigator CN group | Services Manager                                     |
      | L3 TSS International Units Investigator CN group | Optimization                                         |
      | L3 TSS International Units Investigator CN group | Performance procedures                               |
      | L3 TSS International Units Investigator CN group | My Work->My Alerts->Create Alert                     |
      | L3 TSS International Units Investigator CN group | My Work->Get Next Alert                              |
      | L3 TSS International Units Investigator CN group | My Work->Get Next TF Alert                           |
      | L3 TSS International Units Investigator CN group | My Work->My Minor Groups                             |
      | L3 TSS International Units Investigator CN group | Group Work->Alerting Subjects                        |
      | L3 TSS International Units Investigator CN group | Group Work->All Minor Groups                         |
      | L3 TSS International Units Investigator CN group | Back Office->Accounts                                |
      | L3 TSS International Units Investigator CN group | Back Office->Transactions                            |
      | L3 TSS International Units Investigator CN group | Back Office->Cards                                   |
      | L3 TSS International Units Investigator CN group | Back Office->Events                                  |
      | L3 TSS International Units Investigator CN group | Dashboards->Customer Risk Dashboard                  |
      | L3 TSS International Units Investigator CN group | Dashboards->Alert Dashboard                          |
      | L3 TSS International Units Investigator CN group | Dashboards->Sanction & PEP MIS Alerts                |
      | L3 TSS International Units Investigator CN group | Administration->Queuing and Routing                  |
      | L3 TSS International Units Investigator CN group | Administration->Auditing->Audit Configuration        |
      | L3 TSS International Units Investigator CN group | Administration->Auditing->User Summary               |
      | L3 TSS International Units Investigator CN group | Administration->Auditing->Permission Analysis        |
      | L3 TSS International Units Investigator CN group | Administration->Auditing->Role Analysis              |
      | L3 TSS International Units Investigator CN group | Administration->Operations->System Metrics           |
      | L3 TSS International Units Investigator CN group | Administration->Operations->Server States            |
      | L3 TSS International Units Investigator CN group | Administration->Operations->User Activity Traces     |
      | L3 TSS International Units Investigator CN group | Administration->Operations->Tracing Parameters       |
      | L3 TSS International Units Investigator CN group | Administration->Operations->Database Release History |
      | L3 TSS International Units Investigator CN group | Administration->Operations->Login Notices            |
      | L3 TSS International Units Investigator CN group | Administration->Authentication                       |
      | L3 TSS International Units Investigator CN group | Administration->User Monitoring                      |
      | L3 TSS International Units Investigator CN group | Administration->Authorisation                        |
      | L3 TSS International Units Investigator CN group | Administration->Security                             |
      | L3 TSS International Units Investigator CN group | Administration->Session Management                   |
      | L3 TSS International Units Investigator CN group | Administration->Scheduler                            |
      | L3 TSS International Units Investigator CN group | Administration->Connectivity                         |
      | L3 TSS International Units Investigator CN group | Administration->Maintenance                          |
      | L3 TSS International Units Investigator CN group | Administration->System                               |
      | L3 TSS International Units Investigator CN group | Administration->Config Management                    |
      | L3 TSS International Units Investigator CN group | Administration->Batch Process Monitor                |

  @EBE000320-2287
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @WlmReportingGbGroup
    Examples:
      | User Role              | Menu Item                                  |
      | WLM Reporting GB group | My Work                                    |
      | WLM Reporting GB group | Group Work                                 |
      | WLM Reporting GB group | Back Office                                |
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
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @WlmReportingAdministrationNordeaGroup
    Examples:
      | User Role                                 | Menu Item                                  |
      | WLM Reporting Administration Nordea Group | My Work                                    |
      | WLM Reporting Administration Nordea Group | Group Work                                 |
      | WLM Reporting Administration Nordea Group | Back Office                                |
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
  @WLM
  @SEPA
  @BasePlat
  @Groups
  @WlmReportingAdministrationNordicGroup
    Examples:
      | User Role                                 | Menu Item                                  |
      | WLM Reporting Administration Nordic Group | My Work                                    |
      | WLM Reporting Administration Nordic Group | Group Work                                 |
      | WLM Reporting Administration Nordic Group | Back Office                                |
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
  @WLM
  @SEPA
  @BasePlat
  @Roles
  @CplAdministratorRole
    Examples:
      | User Role              | Menu Item                             |
      | CPL Administrator Role | Watchlist Manager->Add Payment to CPL |

  @EBE000320-2826
  @WLM
  @EIM
  @BasePlat
  @Roles
  @WlmUserAdministrationRole
    Examples:
      | User Role                    | Menu Item                                    |
      | WLM User Administration Role | Administration->Authentication->LDAP Servers |

  @EBE000320-3537
  @AML
  @BasePlat
  @Roles
  @AmlInvestigatorRole
    Examples:
      | User Role             | Menu Item                             |
      | AML Investigator Role | Back Office->Subjects->Counterparties |

  @EBE000320-3537
  @AML
  @BasePlat
  @Roles
  @AmlSupervisorRole
    Examples:
      | User Role           | Menu Item                             |
      | AML Supervisor Role | Back Office->Subjects->Counterparties |

  @EBE000320-3537
  @EBE000320-3737
  @AML
  @BasePlat
  @Roles
  @AmlReadOnlyRole
    Examples:
      | User Role          | Menu Item                             |
      | AML Read-Only Role | Back Office->Subjects->Counterparties |
      | AML Read-Only Role | My Work->My Alerts->Create Alert      |

  @EBE000320-3488
  @AML
  @BasePlat
  @Groups
  @AmlInvestigatorNordeaBankGroup
    Examples:
      | User Role                          | Menu Item                             |
      | AML Investigator Nordea Bank Group | Back Office->Subjects->Counterparties |

  @EBE000320-3411
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankGroup
    Examples:
      | User Role                        | Menu Item                             |
      | AML Supervisor Nordea Bank Group | Back Office->Subjects->Counterparties |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankCnGroup
    Examples:
      | User Role                           | Menu Item                  |
      | AML Supervisor Nordea Bank CN group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank CN group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankDeGroup
    Examples:
      | User Role                           | Menu Item                  |
      | AML Supervisor Nordea Bank DE group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank DE group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankDkGroup
    Examples:
      | User Role                           | Menu Item                  |
      | AML Supervisor Nordea Bank DK group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank DK group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankFciiaGroup
    Examples:
      | User Role                              | Menu Item                  |
      | AML Supervisor Nordea Bank FCIIA group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank FCIIA group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankFiGroup
    Examples:
      | User Role                           | Menu Item                  |
      | AML Supervisor Nordea Bank FI group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank FI group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankGbGroup
    Examples:
      | User Role                           | Menu Item                  |
      | AML Supervisor Nordea Bank GB group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank GB group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankLuGroup
    Examples:
      | User Role                           | Menu Item                  |
      | AML Supervisor Nordea Bank LU group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank LU group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankNoGroup
    Examples:
      | User Role                           | Menu Item                  |
      | AML Supervisor Nordea Bank NO group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank NO group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankPlGroup
    Examples:
      | User Role                           | Menu Item                  |
      | AML Supervisor Nordea Bank PL group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank PL group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankSeGroup
    Examples:
      | User Role                           | Menu Item                  |
      | AML Supervisor Nordea Bank SE group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank SE group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @AML
  @BasePlat
  @Groups
  @AmlSupervisorNordeaBankSgGroup
    Examples:
      | User Role                           | Menu Item                  |
      | AML Supervisor Nordea Bank SG group | My Work->Get Next Alert    |
      | AML Supervisor Nordea Bank SG group | My Work->Get Next TF Alert |

  @EBE000320-3404
  @EBE000320-3478
  @AML
  @BasePlat
  @Groups
  @MLROGroup
    Examples:
      | User Role  | Menu Item                             |
      | MLRO group | My Work->Get Next Alert               |
      | MLRO group | My Work->Get Next TF Alert            |
      | MLRO Group | Back Office->Subjects->Counterparties |

  @EBE000320-3430
  @EIM
  @BasePlat
  @Groups
  @FacpApplicationsSupportGroup
    Examples:
      | User Role                       | Menu Item  |
      | FACP Applications Support Group | Group Work |

    @EBE000320-3537
    @Sanity
    @Sanity15-16
    Examples:
      | User Role                    | Menu Item                                    |
      | wlm user administrator group | Administration->Authentication->LDAP Servers |

  @15-17
  @Permissions
  @MainMenu
  @AML
  @BasePlat
  @Negative
  @Visibility

  Scenario Outline: 15-17 Verify that the "<User>" user can see the "<Menu Item>" menu item, but does not have permission to open it
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "<Menu Item>"
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | CFG-10040 - Your privileges do not allow you to process information on this screen. |
    And I am on Main Menu
    And I log out

  @EBE000320-1036
  @EBE000320-1923
  @Groups
  @AmlSupervisorRole
    Examples:
      | User                | Menu Item                        |
      | AML Supervisor Role | My Work->My Alerts->Create Alert |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankCnGroup
    Examples:
      | User                                | Menu Item                        |
      | AML Supervisor Nordea Bank CN group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank CN group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankDeGroup
    Examples:
      | User                                | Menu Item                        |
      | AML Supervisor Nordea Bank DE group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank DE group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankDkGroup
    Examples:
      | User                                | Menu Item                        |
      | AML Supervisor Nordea Bank DK group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank DK group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankFciiaGroup
    Examples:
      | User                                   | Menu Item                        |
      | AML Supervisor Nordea Bank FCIIA group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank FCIIA group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankFiGroup
    Examples:
      | User                                | Menu Item                        |
      | AML Supervisor Nordea Bank FI group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank FI group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankGbGroup
    Examples:
      | User                                | Menu Item                        |
      | AML Supervisor Nordea Bank GB group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank GB group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankLuGroup
    Examples:
      | User                                | Menu Item                        |
      | AML Supervisor Nordea Bank LU group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank LU group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankNoGroup
    Examples:
      | User                                | Menu Item                        |
      | AML Supervisor Nordea Bank NO group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank NO group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankPlGroup
    Examples:
      | User                                | Menu Item                        |
      | AML Supervisor Nordea Bank PL group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank PL group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankSeGroup
    Examples:
      | User                                | Menu Item                        |
      | AML Supervisor Nordea Bank SE group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank SE group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @AmlSupervisorNordeaBankSgGroup
    Examples:
      | User                                | Menu Item                        |
      | AML Supervisor Nordea Bank SG group | My Work->My Alerts->Create Alert |
      | AML Supervisor Nordea Bank SG group | My Work->My Cases->Create Case   |

  @EBE000320-3409
  @Groups
  @MLROGroup
    Examples:
      | User       | Menu Item                        |
      | MLRO group | My Work->My Alerts->Create Alert |
      | MLRO group | My Work->My Cases->Create Case   |


  @15-18
  @Permissions
  @MainMenu
  @EIM
  @BasePlat
  @Negative
  @TabVisibility
  Scenario Outline: 15-18 Open <Page> item from menu and verify that <Tab> tab is not visible
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the page does not contain "<Tab>" tab
    And I am on Main Menu
    And I log out

    @EBE000320-3537
    @Roles
    @AmlInvestigatorRole
    Examples:
      | User Role             | Page                  | Tab                       |
      | AML Investigator Role | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3488
    @Groups
    @AmlInvestigatorNordeaBankGroup
    Examples:
      | User Role                          | Page                  | Tab                       |
      | AML Investigator Nordea Bank Group | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3537
    @Roles
    @AmlSupervisorRole
    Examples:
      | User Role             | Page                  | Tab                       |
      | AML Supervisor Role   | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3411
    @Groups
    @AmlSupervisorNordeaBankGroup
    Examples:
      | User Role                        | Page                  | Tab                       |
      | AML Supervisor Nordea Bank Group | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3537
    @Roles
    @AmlReadOnlyRole
    Examples:
      | User Role             | Page                  | Tab                       |
      | AML Read-Only Role    | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3478
    @Groups
    @MlroGroup
    Examples:
      | User Role  | Page                  | Tab                       |
      | MLRO Group | Back Office->Subjects | Search for Counterparties |