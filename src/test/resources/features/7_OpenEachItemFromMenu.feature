#mvn clean verify -Dtags="@7" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@7
@BasePlat
@MainMenu

Feature: 7 Open each item from menu

  Background:
    Given I open NetReveal Environment

  @7-1
  @OpenJDK
  @NetReveal
  @P1
  Scenario Outline: 7-1 Open <Page> item from menu and verify that its title displayed correctly
    When I log into NetReveal as "admin"
    When I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the title of the page contains: "<Title>"
    And I am on Main Menu
    And I log out

    Examples:
      | Page                                                                      | Title                                             |
      | My Work->My Alerts->My Active Alerts                                      | EIM: My Alerts                                    |
      | My Work->My Alerts->Create Alert                                          | EIM: Create Alert                                 |
      | My Work->Get Next Alert                                                   |                                                   |
      | My Work->Get Next TF Alert                                                |                                                   |
      | My Work->My Cases->My Active Cases                                        | EIM: My Cases                                     |
      | My Work->My Cases->Create Case                                            | EIM: Create Case                                  |
      | My Work->My Minor Groups->My Minor Groups                                 | EIM: My Minor Groups                              |
      | My Work->My Minor Groups->Create Minor Group                              | EIM: Create Minor Group                           |
      | My Work->My Tasks->Daily View                                             | EIM: My Tasks                                     |
      | My Work->My Tasks->Weekly View                                            | EIM: My Tasks                                     |
      | My Work->My Tasks->Overdue                                                | EIM: My Tasks                                     |
      | My Work->My Delegated Tasks->Daily View                                   | EIM: My Delegated Tasks                           |
      | My Work->My Delegated Tasks->Weekly View                                  | EIM: My Delegated Tasks                           |
      | My Work->My Delegated Tasks->Overdue                                      | EIM: My Delegated Tasks                           |
      | My Work->My Notifications->Inbox                                          | EIM: Notifications                                |
      | My Work->My Notifications->Sent Items                                     | EIM: Notifications                                |
      | My Work->My Notifications->Deleted Items                                  | EIM: Notifications                                |
      | My Work->My Disclosures->Pending Review                                   | EIM: Disclosures Home                             |
      | My Work->My Disclosures->Pending Approval                                 | EIM: Disclosures Home                             |

      | Group Work->All Alerts                                                    | EIM: Search Alerts                                |
      | Group Work->Alerting Subjects                                             | EIM: Alerting Subjects                            |
      | Group Work->All Cases                                                     | EIM: Search All Cases                             |
      | Group Work->All Minor Groups                                              | EIM: Search Minor Groups                          |
      | Group Work->Disclosures: Home                                             | EIM: Disclosures Home                             |
      | Group Work->All Disclosures                                               | EIM: Search Disclosures                           |
      | Group Work->All E-Files->FinCEN                                           | EIM: Search E-Files                               |
      | Group Work->All E-Files->FinCEN SAR (2012)                                | EIM: Search E-Files                               |
      | Group Work->Transaction Worklist                                          | EIM: Transaction Worklist                         |
      | Group Work->All Screening Batches                                         | EIM: All Screening Batches                        |

      | Back Office->Subjects->Customers                                          | EIM: Search Subjects                              |
      | Back Office->Subjects->Associated Parties                                 | EIM: Search Subjects                              |
      | Back Office->Subjects->Counterparties                                     | EIM: Search Subjects                              |
      | Back Office->Accounts                                                     | EIM: Search Accounts                              |
      | Back Office->Transactions                                                 | EIM: Search Transactions                          |
      | Back Office->Cards                                                        | EIM: Search Cards                                 |
      | Back Office->Events                                                       | EIM: Search Events                                |
      | Back Office->Web Events                                                   | EIM: Search Web Events                            |
      | Back Office->Applications                                                 | EIM: Search for Applications                      |

      | Dashboards->Customer Risk Dashboard                                       | EIM: Customer Risk Dashboard                      |
      | Dashboards->Alerts Dashboard                                              | EIM: Alerts Dashboard                             |
      | Dashboards->Transaction Filtering MIS                                     | EIM: MIS Report: Transaction Filtering            |
      | Dashboards->Transaction Filtering MIS Alerts                              | EIM: MIS Alerts Report: Transaction Filtering     |
      | Dashboards->Sanction & PEP MIS Alerts                                     | EIM: Sanction & PEP MIS                           |

      | Administration->Authentication->Users                                     | Users                                             |
      | Administration->Authentication->Create User                               | Create User                                       |
      | Administration->Authentication->Groups                                    | Groups                                            |
      | Administration->Authentication->Create Group                              | Create Group                                      |
      | Administration->Authentication->Home Page Editor                          | Home Page Editor                                  |
      | Administration->Authentication->LDAP Servers                              | LDAP Server List                                  |
      | Administration->User Monitoring->User Trace Results                       | User Trace Results                                |
      | Administration->Authorisation->Roles                                      | Roles                                             |
      | Administration->Authorisation->Permission Editor                          | Permission Editor                                 |
      | Administration->Authorisation->Domains                                    | Domains                                           |
      | Administration->Authorisation->Organizational Units                       | Organizational Units                              |
      | Administration->Auditing->Audit Log Search                                | Audit Log Search                                  |
      | Administration->Auditing->Audit Configuration                             | Audit Configuration                               |
      | Administration->Auditing->User Summary                                    | User Summary                                      |
      | Administration->Auditing->Permission Analysis                             | Permission Analysis                               |
      | Administration->Auditing->Role Analysis                                   | Role Analysis                                     |
      | Administration->Security->Security Classifications                        | Security Classifications                          |
      | Administration->Security->Authentication Control                          | Authentication Control                            |
      | Administration->Session Management->Active Sessions                       | Active Sessions                                   |
      | Administration->Session Management->Session Parameters                    | Session Parameters                                |
      | Administration->Scheduler->Job Schedules                                  | Job Schedules                                     |
      | Administration->Connectivity->Dynamic DataSources                         | Dynamic DataSources                               |
      | Administration->Connectivity->DataSource Parameters                       | DataSource Parameters                             |
      | Administration->Connectivity->External Connectors                         | External Connector List                           |
      | Administration->Maintenance->Account Statuses                             | Account Statuses                                  |
      | Administration->Maintenance->Product Source Types                         | Product Source Types                              |
      | Administration->Maintenance->Branches                                     | Branches                                          |
      | Administration->Maintenance->Countries                                    | Countries                                         |
      | Administration->Maintenance->Currencies                                   | Currencies                                        |
      | Administration->Maintenance->Customer Statuses                            | Customer Statuses                                 |
      | Administration->Maintenance->Customer Types                               | Customer Types                                    |
      | Administration->Maintenance->Lookup List                                  | Lookup Types                                      |
      | Administration->Maintenance->Lookup Range List                            | Lookup Range Types                                |
      | Administration->Maintenance->Transaction Types                            | Transaction Types                                 |
      | Administration->System->Installed Modules                                 | Installed Modules                                 |
      | Administration->System->System Parameters                                 | System Parameters                                 |
      | Administration->System->Licencing                                         | Licencing                                         |
      | Administration->Config Management->Menu Editor                            | Menu Editor                                       |
      | Administration->Config Management->Import Configuration                   | Configuration                                     |
      | Administration->Config Management->Export Configuration                   | Base Platform Configuration Export                |
      | Administration->Operations->Lock Manager                                  | Lock Manager                                      |
      | Administration->Operations->System Metrics                                | System Metrics                                    |
      | Administration->Operations->Server States                                 | Server States                                     |
      | Administration->Operations->User Activity Traces                          | User Activity Traces                              |
      | Administration->Operations->Tracing Parameters                            | Tracing Parameters                                |
      | Administration->Operations->Database Release History                      | Database Release History                          |
      | Administration->Operations->Login Notices                                 | Login Notices                                     |
      | Administration->Batch Process Monitor                                     | Batch Process Monitor                             |
      | Administration->Queuing and Routing->Manage Queues                        | Manage Queues                                     |
      | Administration->Queuing and Routing->Manage Subscribers                   | Manage Subscribers                                |
      | Administration->Queuing and Routing->Manage Workflow Rules                | Manage Rules                                      |
      | Administration->Queuing and Routing->Manage Expressions                   | Manage Expressions                                |
      | Administration->Queuing and Routing->Import Configuration                 | Import Workflow Rules Configuration               |
      | Administration->Queuing and Routing->Export Configuration                 | Export Configuration                              |

      | Application Builder->View All Applications                                | Application List                                  |
      | Application Builder->New Application                                      | Application : Create                              |
      | Application Builder->Wizards->Section Generator                           | Generate Section                                  |
      | Application Builder->Wizards->Field Generator                             | Generate Fields                                   |
      | Application Builder->Import Application                                   | Upload                                            |
      | Application Builder->Application Parameters                               | Application Parameters                            |
      | Application Builder->Search->Recently Changed                             | Recently Changed                                  |
      | Application Builder->Search->General Search                               | Screen Search                                     |
      | Application Builder->Set up->Config Objects                               | Config Objects                                    |
      | Application Builder->Set up->Config Params                                | Config Params                                     |
      | Application Builder->Set up->App Config                                   | App Config                                        |
      | Application Builder->Dashboard Manager                                    | Dashboard Manager                                 |
      | Application Builder->SQL Test Results                                     | SQL Test Results                                  |
      | Application Builder->FTS Entity Configuration                             | FTS Entity Configuration                          |
      | Application Builder->Procedures                                           | Procedures List                                   |
      | Application Builder->Application Triggers                                 | Application Triggers                              |

      | Workflow Configurator->Workflows                                          | Workflow Configurator                             |
      | Workflow Configurator->Import Workflows                                   | Workflow Import/Export                            |
      | Workflow Configurator->Export Workflows                                   | Workflow Configurator                             |
      | Workflow Configurator->Merge Workflows                                    | Workflow Configurator                             |
      | Workflow Configurator->Consistency Checking Tools                         | Consistency Checking Tools                        |

      | Watchlist Manager->Lists->Standard Lists                                  | Standard List Manager                             |
      | Watchlist Manager->Lists->Worldcheck                                      | Worldcheck List Manager                           |
      | Watchlist Manager->Lists->DowJones PFA                                    | Dow Jones List Manager                            |
      | Watchlist Manager->Lists->Accuity                                         | Accuity List Manager                              |
      | Watchlist Manager->Administration->Data Source Manager                    | DataSource Manager                                |
      | Watchlist Manager->Administration->Data Source Checks                     | Detection Check Manager                           |
      | Watchlist Manager->Administration->Data Labels                            | Detection Manager                                 |
      | Watchlist Manager->Administration->Export WLM config                      | Export WLM Configuration                          |
      | Watchlist Manager->Administration->Import WLM config                      | Import WLM Configuration                          |
      | Watchlist Manager->Administration->Check Reason Manager                   | Check Reason Manager                              |
      | Watchlist Manager->Administration->Text Normalization Rule Sets           | Normalization Rule Sets                           |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules   | Text Normalization Data Source Rules              |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules    | Text Normalization Watch List Rules               |
      | Watchlist Manager->Administration->Text Normalization Test                | Text Normalization Test                           |
      | Watchlist Manager->Administration->WLM Metrics                            | WLM Metrics                                       |
      | Watchlist Manager->Administration->WLM Indexes Metrics                    | WLM Metrics                                       |
      | Watchlist Manager->Administration->View Coverage Report                   | WLM Coverage Report                               |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag          | Calculate WLM BO Screening Flag                   |
      | Watchlist Manager->Business Areas->Business Area Listing                  | Business Area Listing                             |
      | Watchlist Manager->Business Areas->Create Business Area                   | Create Business Area                              |
      | Watchlist Manager->Processing->Single Lookup                              | Single Lookup                                     |
      | Watchlist Manager->Processing->Batch Processing                           | Batch Processing                                  |
      | Watchlist Manager->Processing->Business Area processing                   | Business Area Processing                          |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                 | Match Exclusion Rules                             |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions             | Recorded Match Exclusions                         |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups                | Match Exclusion Groups                            |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration  | Export Match Exclusion Configuration              |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration  | Import Match Exclusion Configuration              |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker          | Match Exclusion Rule Checker                      |
      | Watchlist Manager->Ad hoc Lookup                                          | Ad hoc Lookup                                     |
      | Watchlist Manager->Email Admin Table                                      | Email Request Admin Table                         |

      | Scenario Manager->Scenario Manager                                        | Configurations                                    |
#      | Scenario Manager->Scenario Manager Java Application                           |                                                   |
      | Scenario Manager->Scenario Manager Lists                                  | Top Level Configurations                          |
      | Scenario Manager->System Log                                              | System Log                                        |
      | Scenario Manager->Bulk Operations                                         | Scenario Manager - Bulk Operations                |

      | Scenario Manager - AML Suspicious Activity->Scenario Manager              | Configurations                                    |
#      | Scenario Manager - AML Suspicious Activity->Scenario Manager Java Application |                                                   |
      | Scenario Manager - AML Suspicious Activity->Shared List Management        | AML - Suspicious Activity Configurations          |
      | Scenario Manager - AML Suspicious Activity->Refresh                       | Refresh AML Configuration                         |

      | Scenario Manager - CDD->Risk Model Administration->Risk Models            | Risk Model Manager                                |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager                                |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model      | Import Risk Model                                 |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model      | Export Risk Model                                 |
      | Scenario Manager - CDD->Scenario Manager                                  | Configurations                                    |
#      | Scenario Manager - CDD->Scenario Manager Java Application                     |                                                   |
      | Scenario Manager - CDD->Shared List Management                            | CDD - Customer Acceptance Configurations          |
      | Scenario Manager - CDD->Refresh                                           | Refresh CDD - Customer Acceptance Configuration   |
      | Scenario Manager - CDD->Rescore All                                       | CDD - Rescore All                                 |

      | Scenario Manager - Correspondent Banking->Scenario Manager                | Configurations                                    |
#      | Scenario Manager - Correspondent Banking->Scenario Manager Java Application   |                                                   |
      | Scenario Manager - Correspondent Banking->Shared List Management          | AML - Correspondent Banking Configurations        |
      | Scenario Manager - Correspondent Banking->Refresh                         | Refresh AML - Correspondent Banking Configuration |

      | Services Manager->Services Configuration                                  | Services Manager                                  |
      | Services Manager->Import Configuration                                    | Import Configuration                              |
      | Services Manager->Export Configuration                                    | Services Manager                                  |
      | Services Manager->Send Test Message                                       | Send Real-Time Message                            |
      | Services Manager->Error Log                                               | Services Manager Error Log                        |
      | Services Manager->Operations->Monitoring Configuration                    | Operations Monitoring Details                     |
#      | Services Manager->Operations->Monitoring                                      |                                                   |
      | Services Manager->Acquisition Progress                                    | Acquisition Progress                              |
      | Services Manager->Acquisition Results                                     | Check Alerts after acquisition                    |

      | Command And Control->Configuration                                        | Command And Control                               |
      | Command And Control->Export Configuration                                 | Command And Control                               |
      | Command And Control->Import Configuration                                 | Import Configuration                              |
      | Command And Control->Report Builder                                       | Report Builder                                    |
      | Command And Control->Metric Jobs                                          | Metric Populator Jobs                             |

      | Optimization->AML Optimization->Detection Analysis                        | AML Optimization : Detection Analysis             |
      | Optimization->AML Optimization->Scenario Analysis                         | AML Optimization: Scenario Analysis               |
      | Optimization->AML Optimization->Parameter Optimization                    | Parameter Optimization                            |
      | Optimization->AML Optimization->Simulation                                | AML Optimization: Simulation                      |
      | Optimization->AML Optimization->Profile Store Manager                     | Profile Store Manager                             |
      | Optimization->AML Optimization->Scenario Manager                          | Configurations                                    |
#      | Optimization->AML Optimization->Scenario Manager Java Application             |                                                   |

  @7-2
  @OpenJDK
  @NetReveal
  @P1
  @EBE000320-1549
  Scenario Outline: 7-2 Verify that user with <User Role> can open <Page> item from menu and verify that it is displayed correctly
    When I log into NetReveal as "<User Role>"
    When I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the title of the page contains: "<Title>"
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                              | Page                                                                              | Title                          |
      | System Administration                  | Change Password                                                                   | Change Password                |
      | System Administration                  | Logout                                                                            |                                |
      | System Administration                  | Administration->Config Management->Menu Editor                                    | Menu Editor                    |
      | System Administration                  | Administration->Config Management->Import Configuration                           | Import Configuration           |
      | System Administration                  | Administration->Config Management->Export Configuration                           | Export Configuration           |
      | System Administration                  | Administration->System->Installed Modules                                         | Installed Modules              |
      | System Administration                  | Administration->System->System Parameters                                         | System Parameters              |
      | System Administration                  | Administration->System->Licencing                                                 | Licencing                      |
      | System Administration                  | Administration->Scheduler->Job Schedules                                          | Job Schedules                  |

      | User Administration                    | Change Password                                                                   | Change Password                |
      | User Administration                    | Logout                                                                            |                                |
      | User Administration                    | Administration->Authentication->Users                                             | Users                          |
      | User Administration                    | Administration->Authentication->Create User                                       | Create User                    |
      | User Administration                    | Administration->Authentication->Groups                                            | Groups                         |
#      | User Administration                    | Administration->User                                                              |                      |

      | User Administration                    | Administration->Monitoring->User Trace Result                                     | User Trace Result              |
      | User Administration                    | Administration->Authorisation->Roles                                              | Roles                          |
      | User Administration                    | Administration->Authorisation->Permission Editor                                  | Permission Editor              |
      | User Administration                    | Administration->Authorisation->Domains                                            | Domains                        |
      | User Administration                    | Administration->Authorisation->Organizational Units                               | Organizational Units           |
      | User Administration                    | Administration->Auditing->Audit Log search                                        | Audit Log search               |
      | User Administration                    | Administration->Auditing->Audit Configuration                                     | Audit Configuration            |
      | User Administration                    | Administration->Auditing->User Summary                                            | User Summary                   |
      | User Administration                    | Administration->Auditing->Permission Analysis                                     | Permission Analysis            |
      | User Administration                    | Administration->Auditing->Role Analysis                                           | Role Analysis                  |
      | User Administration                    | Administration->Security->Security Classification                                 | Security Classification        |
      | User Administration                    | Administration->Security->Authentication Control                                  | Authentication Control         |
      | User Administration                    | Administration->Session Management->Active Sessions                               | Active Sessions                |
      | User Administration                    | Administration->Session Management->Session Parameters                            | Session Parameters             |
      | User Administration                    | Administration->Operations->Lock Manager                                          | Lock Manager                   |
      | User Administration                    | Administration->Operations->User Activity Traces                                  | User Activity Traces           |
      | User Administration                    | Administration->Operations->Tracing Parameters                                    | Tracing Parameters             |
      | User Administration                    | Administration->Operations->Login Notices                                         | Login Notices                  |

      | Enterprise Investigation Administrator | Change Password                                                                   | Change Password                |
      | Enterprise Investigation Administrator | Logout                                                                            |                                |
      | Enterprise Investigation Administrator | Administration->Session Management->Active Sessions                               | Active Sessions                |
      | Enterprise Investigation Administrator | Administration->Session Management->Session Parameters                            | Session Parameters             |
      | Enterprise Investigation Administrator | Administration->Operations->Lock Manager                                          | Lock Manager                   |

      | Command and Control Report Builder     | Change Password                                                                   | Change Password                |
      | Command and Control Report Builder     | Logout                                                                            |                                |
      | Command and Control Report Builder     | Command and Control->Report Builder                                               | Report Builder                 |

      | Command and Control Administrator      | Change Password                                                                   | Change Password                |
      | Command and Control Administrator      | Logout                                                                            |                                |
#      | Command and Control Administrator      | Help->Command and Control Report Builder User Guide                               |                         |

      | AML Scenario Manager                   | Change Password                                                                   | Change Password                |
      | AML Scenario Manager                   | Logout                                                                            |                                |
      | AML Scenario Manager                   | Scenario Manager->Scenario Manager-AML Suspicious Activity                        |                                |
      | AML Scenario Manager                   | Scenario Manager->System Log                                                      |                                |
      | AML Scenario Manager                   | Help->Scenario Manager User Guide                                                 |                                |
#      | AML Scenario Manager                   | Permission to edit Scenario's in Scenario Manager                  |                 |
#      | AML Scenario Manager                   | Permission to promote Scenario Manager configuration to production |                 |

      | Scenario Manager Lists - Denmark       | Change Password                                                                   | Change Password                |
      | Scenario Manager Lists - Denmark       | Logout                                                                            |                                |
      | Scenario Manager Lists - Denmark       | Scenario Manager->Denmark AML Lists                                               |                                |
      | Scenario Manager Lists - Denmark       | Scenario Manager->System Log                                                      |                                |
      | Scenario Manager Lists - Denmark       | Help->Scenario Manager User Guide                                                 |                                |
      | Scenario Manager Lists - Denmark       | Scenario Manager - AML Suspicious Activity->Shared Lists Management->Shared Lists |                                |
#      | Scenario Manager Lists - Denmark       | Access to Scenario Manager - AML Suspicious Activity->Shared Lists Management>Shared Lists->Info Lists in AML - Suspicious Activity
#      | Scenario Manager Lists - Denmark       | Access to Scenario Manager - AML Suspicious Activity->Shared Lists Management>Shared Lists->Monitoring Lists in AML - Suspicious Activity
#      | Scenario Manager Lists - Denmark       | Access to Scenario Manager - AML Suspicious Activity->Shared Lists Management>Shared Lists-> Customer Exempt Lists

      | Nordea Local Administrator             | Change Password                                                                   | Change Password                |
      | Nordea Local Administrator             | Logout                                                                            |                                |
      | Nordea Local Administrator             | Administration->User                                                              |                                |
      | Nordea Local Administrator             | Administration->User->Active Users                                                |                                |
      | Nordea Local Administrator             | Administration->User->Disabled Users                                              |                                |
      | Nordea Local Administrator             | Administration->User->Deleted Users                                               |                                |
      | Nordea Local Administrator             | Watchlist Manager->Lists->Standard Lists                                          |                                |
      | Nordea Local Administrator             | Watchlist Manager->Processing->Single Lookup                                      |                                |
      | Nordea Local Administrator             | Watchlist Manager->Processing->Batch Processing                                   |                                |
      | Nordea Local Administrator             | Watchlist Manager->Processing->Business Area Processing                           |                                |

      | Group CRO Role                         | Home Page                                                                         |                                |
      | Group CRO Role                         | Change Password                                                                   | Change Password                |
      | Group CRO Role                         | Logout                                                                            |                                |
      | Group CRO Role                         | My Work->Home                                                                     | Release Management Application |
      | Group CRO Role                         | My Work->My Alerts->My Active Alerts                                              | EIM: My Alerts                 |
      | Group CRO Role                         | My Work->My Alerts->Create Alert                                                  | EIM: Create Alert              |
      | Group CRO Role                         | My Work->My Cases->My Active Cases                                                | EIM: My Cases                  |
      | Group CRO Role                         | My Work->My Cases->Create Case                                                    | EIM: Create Case               |
      | Group CRO Role                         | My Work->My Minor Groups->My Minor Groups                                         | EIM: My Minor Groups           |
      | Group CRO Role                         | My Work->My Minor Groups->Create Minor Group                                      | EIM: Create Minor Group        |
      | Group CRO Role                         | My Work->My Tasks->Daily View                                                     | Tasks - Daily View             |
      | Group CRO Role                         | My Work->My Tasks->Weekly View                                                    | Tasks - Weekly View            |
      | Group CRO Role                         | My Work->My Tasks->Overdue                                                        | EIM: My Tasks                  |
      | Group CRO Role                         | Group Work->All Alerts                                                            | EIM: Search Alerts             |
      | Group CRO Role                         | Group Work->All Cases                                                             | EIM: Search All Cases          |
      | Group CRO Role                         | Group Work->All Minor Groups                                                      | EIM: Search Minor Groups       |
      | Group CRO Role                         | Group Work->All Disclosures                                                       | EIM: Search Disclosures        |
#      | Group CRO Role                         | Group Work->All Tasks                                                             |                       |
      | Group CRO Role                         | Back Office->Accounts                                                             | EIM: Search Accounts           |
      | Group CRO Role                         | Back Office->Transactions                                                         | Search Transactions            |

      | AML Investigator                       | Home Page                                                                         |                                |
      | AML Investigator                       | Change Password                                                                   | Change Password                |
      | AML Investigator                       | Logout                                                                            |                                |
      | AML Investigator                       | My Work->Home                                                                     | Release Management Application |
      | AML Investigator                       | My Work->My Alerts->My Active Alerts                                              | EIM: My Alerts                 |
      | AML Investigator                       | My Work->My Alerts->Create Alert                                                  | EIM: Create Alert              |
      | AML Investigator                       | My Work->My Cases->My Active Cases                                                | EIM: My Cases                  |
      | AML Investigator                       | My Work->My Cases->Create Case                                                    | EIM: Create Case               |
      | AML Investigator                       | My Work->My Minor Groups->My Minor Groups                                         | EIM: My Minor Groups           |
      | AML Investigator                       | My Work->My Minor Groups->Create Minor Group                                      | EIM: Create Minor Group        |
      | AML Investigator                       | My Work->My Tasks->Daily View                                                     | Tasks - Daily View             |
      | AML Investigator                       | My Work->My Tasks->Weekly View                                                    | Tasks - Weekly View            |
      | AML Investigator                       | My Work->My Tasks->Overdue                                                        | EIM: My Tasks                  |
      | AML Investigator                       | Group Work->All Alerts                                                            | EIM: Search Alerts             |
      | AML Investigator                       | Group Work->All Cases                                                             | EIM: Search All Cases          |
      | AML Investigator                       | Group Work->All Minor Groups                                                      | EIM: Search Minor Groups       |
      | AML Investigator                       | Group Work->All Disclosures                                                       | EIM: Search Disclosures        |
#      | AML Investigator                       | Group Work->All Tasks                                                             |                          |
      | AML Investigator                       | Back Office->Accounts                                                             | EIM: Search Accounts           |
      | AML Investigator                       | Back Office->Transactions                                                         | Search Transactions            |



      | AML Supervisor                         | Home Page                                                                         |                                |
      | AML Supervisor                         | Change Password                                                                   | Change Password                |
      | AML Supervisor                         | Logout                                                                            |                                |
      | AML Supervisor                         | My Work->Home                                                                     | Release Management Application |
      | AML Supervisor                         | My Work->My Alerts->My Active Alerts                                              | EIM: My Alerts                 |
      | AML Supervisor                         | My Work->My Alerts->Create Alert                                                  | EIM: Create Alert              |
      | AML Supervisor                         | My Work->My Cases->My Active Cases                                                | EIM: My Cases                  |
      | AML Supervisor                         | My Work->My Cases->Create Case                                                    | EIM: Create Case               |
      | AML Supervisor                         | My Work->My Minor Groups->My Minor Groups                                         | EIM: My Minor Groups           |
      | AML Supervisor                         | My Work->My Minor Groups->Create Minor Group                                      | EIM: Create Minor Group        |
      | AML Supervisor                         | My Work->My Tasks->Daily View                                                     | Tasks - Daily View             |
      | AML Supervisor                         | My Work->My Tasks->Weekly View                                                    | Tasks - Weekly View            |
      | AML Supervisor                         | My Work->My Tasks->Overdue                                                        | EIM: My Tasks                  |
      | AML Supervisor                         | Group Work->All Alerts                                                            | EIM: Search Alerts             |
      | AML Supervisor                         | Group Work->All Cases                                                             | EIM: Search All Cases          |
      | AML Supervisor                         | Group Work->All Minor Groups                                                      | EIM: Search Minor Groups       |
      | AML Supervisor                         | Group Work->All Disclosures                                                       | EIM: Search Disclosures        |
#      | AML Supervisor                         | Group Work->All Tasks                                                             |                          |
      | AML Supervisor                         | Back Office->Accounts                                                             | EIM: Search Accounts           |
      | AML Supervisor                         | Back Office->Transactions                                                         | Search Transactions            |

      | AML Read-Only                          | Home Page                                                                         |                                |
      | AML Read-Only                          | Change Password                                                                   | Change Password                |
      | AML Read-Only                          | Logout                                                                            |                                |
      | AML Read-Only                          | My Work->Home                                                                     | Release Management Application |
      | AML Read-Only                          | My Work->My Alerts->My Active Alerts                                              | EIM: My Alerts                 |
      | AML Read-Only                          | My Work->My Alerts->Create Alert                                                  | EIM: Create Alert              |
      | AML Read-Only                          | My Work->My Cases->My Active Cases                                                | EIM: My Cases                  |
      | AML Read-Only                          | My Work->My Cases->Create Case                                                    | EIM: Create Case               |
      | AML Read-Only                          | My Work->My Minor Groups->My Minor Groups                                         | EIM: My Minor Groups           |
      | AML Read-Only                          | My Work->My Minor Groups->Create Minor Group                                      | EIM: Create Minor Group        |
      | AML Read-Only                          | My Work->My Tasks->Daily View                                                     | Tasks - Daily View             |
      | AML Read-Only                          | My Work->My Tasks->Weekly View                                                    | Tasks - Weekly View            |
      | AML Read-Only                          | My Work->My Tasks->Overdue                                                        | EIM: My Tasks                  |
      | AML Read-Only                          | Group Work->All Alerts                                                            | EIM: Search Alerts             |
      | AML Read-Only                          | Group Work->All Cases                                                             | EIM: Search All Cases          |
      | AML Read-Only                          | Group Work->All Minor Groups                                                      | EIM: Search Minor Groups       |
      | AML Read-Only                          | Group Work->All Disclosures                                                       | EIM: Search Disclosures        |
#      | AML Read-Only                          | Group Work->All Tasks                                                             |                          |
      | AML Read-Only                          | Back Office->Accounts                                                             | EIM: Search Accounts           |
      | AML Read-Only                          | Back Office->Transactions                                                         | Search Transactions            |

      | AML Quality Assurance                  | Home Page                                                                         |                                |
      | AML Quality Assurance                  | Change Password                                                                   | Change Password                |
      | AML Quality Assurance                  | Logout                                                                            |                                |
      | AML Quality Assurance                  | My Work->Home                                                                     | Release Management Application |
      | AML Quality Assurance                  | My Work->My Alerts->My Active Alerts                                              | EIM: My Alerts                 |
      | AML Quality Assurance                  | My Work->My Alerts->Create Alert                                                  | EIM: Create Alert              |
      | AML Quality Assurance                  | My Work->My Cases->My Active Cases                                                | EIM: My Cases                  |
      | AML Quality Assurance                  | My Work->My Cases->Create Case                                                    | EIM: Create Case               |
      | AML Quality Assurance                  | My Work->My Minor Groups->My Minor Groups                                         | EIM: My Minor Groups           |
      | AML Quality Assurance                  | My Work->My Minor Groups->Create Minor Group                                      | EIM: Create Minor Group        |
      | AML Quality Assurance                  | My Work->My Tasks->Daily View                                                     | Tasks - Daily View             |
      | AML Quality Assurance                  | My Work->My Tasks->Weekly View                                                    | Tasks - Weekly View            |
      | AML Quality Assurance                  | My Work->My Tasks->Overdue                                                        | EIM: My Tasks                  |
      | AML Quality Assurance                  | Group Work->All Alerts                                                            | EIM: Search Alerts             |
      | AML Quality Assurance                  | Group Work->All Cases                                                             | EIM: Search All Cases          |
      | AML Quality Assurance                  | Group Work->All Minor Groups                                                      | EIM: Search Minor Groups       |
      | AML Quality Assurance                  | Group Work->All Disclosures                                                       | EIM: Search Disclosures        |
#      | AML Quality Assurance                  | Group Work->All Tasks                                                             |                          |
      | AML Quality Assurance                  | Back Office->Accounts                                                             | EIM: Search Accounts           |
      | AML Quality Assurance                  | Back Office->Transactions                                                         | Search Transactions            |


  @7-3
  @OpenJDK
  @NetReveal
  @P1
  Scenario Outline: 7-3 Open <Page> item from menu and verify that its footer is displayed correctly
    When I log into NetReveal as "<User Role>"
    When I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the footer of the page contains: "<Footer>"
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                         | Page                                      | Footer                                    |
#      | AML Quality Assurance             | Back Office->Subjects->Customers          | EIM_Customer_Search                       |
#      | AML Quality Assurance             | Back Office->Subjects->Associated Parties | EIM_AccociatedParty_Search                |
#      | AML Quality Assurance             | Back Office->Subjects->Counterparties     | EIM_Counterparty_Search                   |
#      | AML Quality Assurance             | My Work->My Delegated Tasks->Daily View   | EIM_Task_DelegatedDailyView               |
#      | AML Quality Assurance             | My Work->My Delegated Tasks->Weekly View  | EIM_Task_WeeklyDelegatedTasksShowSelected |
#      | AML Quality Assurance             | My Work->My Delegated Tasks->Overdue      | EIM_Task_Delegated_OverdueMain            |
#      | AML Quality Assurance             | My Work->My Notifications->Inbox          | EIM_Notification_MyNotifications          |
#      | AML Quality Assurance             | My Work->My Notifications->Sent Items     | EIM_Notification_SentNotifications        |
#      | AML Quality Assurance             | My Work->My Notifications->Deleted Items  | EIM_Notification_Deleted                  |
#
#      | AML Read-Only                     | Back Office->Subjects->Customers          | EIM_Customer_Search                       |
#      | AML Read-Only                     | Back Office->Subjects->Associated Parties | EIM_AccociatedParty_Search                |
#      | AML Read-Only                     | Back Office->Subjects->Counterparties     | EIM_Counterparty_Search                   |
#      | AML Read-Only                     | My Work->My Delegated Tasks->Daily View   | EIM_Task_DelegatedDailyView               |
#      | AML Read-Only                     | My Work->My Delegated Tasks->Weekly View  | EIM_Task_WeeklyDelegatedTasksShowSelected |
#      | AML Read-Only                     | My Work->My Delegated Tasks->Overdue      | EIM_Task_Delegated_OverdueMain            |
#      | AML Read-Only                     | My Work->My Notifications->Inbox          | EIM_Notification_MyNotifications          |
#      | AML Read-Only                     | My Work->My Notifications->Sent Items     | EIM_Notification_SentNotifications        |
#      | AML Read-Only                     | My Work->My Notifications->Deleted Items  | EIM_Notification_Deleted                  |
#
#      | AML Supervisor                    | Back Office->Subjects->Customers          | EIM_Customer_Search                       |
#      | AML Supervisor                    | Back Office->Subjects->Associated Parties | EIM_AccociatedParty_Search                |
#      | AML Supervisor                    | Back Office->Subjects->Counterparties     | EIM_Counterparty_Search                   |
#      | AML Supervisor                    | My Work->My Delegated Tasks->Daily View   | EIM_Task_DelegatedDailyView               |
#      | AML Supervisor                    | My Work->My Delegated Tasks->Weekly View  | EIM_Task_WeeklyDelegatedTasksShowSelected |
#      | AML Supervisor                    | My Work->My Delegated Tasks->Overdue      | EIM_Task_Delegated_OverdueMain            |
#      | AML Supervisor                    | My Work->My Notifications->Inbox          | EIM_Notification_MyNotifications          |
#      | AML Supervisor                    | My Work->My Notifications->Sent Items     | EIM_Notification_SentNotifications        |
#      | AML Supervisor                    | My Work->My Notifications->Deleted Items  | EIM_Notification_Deleted                  |
#
#      | AML Investigator                  | Back Office->Subjects->Customers          | EIM_Customer_Search                       |
#      | AML Investigator                  | Back Office->Subjects->Associated Parties | EIM_AccociatedParty_Search                |
#      | AML Investigator                  | Back Office->Subjects->Counterparties     | EIM_Counterparty_Search                   |
#      | AML Investigator                  | My Work->My Delegated Tasks->Daily View   | EIM_Task_DelegatedDailyView               |
#      | AML Investigator                  | My Work->My Delegated Tasks->Weekly View  | EIM_Task_WeeklyDelegatedTasksShowSelected |
#      | AML Investigator                  | My Work->My Delegated Tasks->Overdue      | EIM_Task_Delegated_OverdueMain            |
#      | AML Investigator                  | My Work->My Notifications->Inbox          | EIM_Notification_MyNotifications          |
#      | AML Investigator                  | My Work->My Notifications->Sent Items     | EIM_Notification_SentNotifications        |
#      | AML Investigator                  | My Work->My Notifications->Deleted Items  | EIM_Notification_Deleted                  |
#
#      | Group CRO Role                    | Back Office->Subjects->Counterparties     | EIM_Counterparty_Search                   |
#      | Group CRO Role                    | My Work->My Delegated Tasks->Daily View   | EIM_Task_DelegatedDailyView               |
#      | Group CRO Role                    | My Work->My Delegated Tasks->Weekly View  | EIM_Task_WeeklyDelegatedTasksShowSelected |
#      | Group CRO Role                    | My Work->My Delegated Tasks->Overdue      | EIM_Task_Delegated_OverdueMain            |
#      | Group CRO Role                    | My Work->My Notifications->Inbox          | EIM_Notification_MyNotifications          |
#      | Group CRO Role                    | My Work->My Notifications->Sent Items     | EIM_Notification_SentNotifications        |
#      | Group CRO Role                    | My Work->My Notifications->Deleted Items  | EIM_Notification_Deleted                  |
#
#      | Command and Control Administrator | Command and Control->Configuration        | sys_cc_channel_list_screen                |
#      | Command and Control Administrator | Command and Control->Export Configuration | sys_cc_export_screen                      |
#      | Command and Control Administrator | Command and Control->Import Configuration | CNC-CFG-IMP                               |
##      | Command and Control Administrator | Command and Control->Reload Configuration |                                           |
#      | Command and Control Administrator | Command and Control->Report Builder       | sys_cc_report_builder_screen              |

  @7-4
  @OpenJDK
  @NetReveal
  @P1
  Scenario Outline: 7-4 Open <Page> item from menu and verify that <Tab> tab is visible
    When I log into NetReveal as "<User Role>"
    When I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the page contains "<Tab>" tab
    And I am on Main Menu
    And I log out

    Examples:
      | User Role      | Page                              | Tab                     |
      | Group CRO Role | My Work->My Disclosures->Pending  | My Pending Disclosures  |
      | Group CRO Role | My Work->My Disclosures->Previous | My Previous Disclosures |

      | AML Supervisor | My Work->My Disclosures->Pending  | My Pending Disclosure   |
      | AML Supervisor | My Work->My Disclosures->Previous | My Previous Disclosures |

      | AML Read-Only  | My Work->My Disclosures->Pending  | My Pending Disclosure   |
      | AML Read-Only  | My Work->My Disclosures->Previous | My Previous Disclosures |

  @7-5
  @OpenJDK
  @NetReveal
  @P1
  Scenario Outline: 7-5 Open <Page> item from menu and verify that its title displayed correctly TEST
    When I log into NetReveal as "pioz"
    When I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the title of the page contains: "<Title>"
    And I am on Main Menu
    And I log out

    Examples:
      | Page                                      | Title                          |
      | Home Page                                 | Release Management Application |
#      | Change Password                           | Change Password                |
#      | Logout                                    | Login to NetReveal             |
#      | My Work->Home                             | Release Management Application |
#      | My Work->My Alerts->My Active Alerts         | EIM: My Alerts                 |
#      | My Work->My Alerts->Create Alert             | EIM: Create Alert              |
#      | My Work->My Cases->My Active Cases           | EIM: My Cases                  |
#      | My Work->My Cases->Create Case               | EIM: Create Case               |
      | My Work->My Minor Groups->My Minor Groups | EIM: My Minor Groups           |
#      | My Work->My Minor Groups->Create Minor Group | EIM: Create Minor Group        |
#      | My Work->My Tasks->Daily View                | Tasks - Daily View             |
#      | My Work->My Tasks->Weekly View               | Tasks - Weekly View            |
#      | My Work->My Tasks->Overdue                   | EIM: My Tasks                  |
#      | Group Work->All Alerts                       | EIM: Search Alerts             |
#      | Group Work->All Cases                        | EIM: Search All Cases          |
#      | Group Work->All Minor Groups                 | EIM: Search Minor Groups       |
#      | Group Work->All Disclosures                  | EIM: Search Disclosures        |
#
#      | Back Office->Accounts                        | EIM: Search Accounts           |
#      | Back Office->Transactions                    | Search Transactions            |