#mvn clean verify -Dtags="@MainMenu" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MainMenu
@NetReveal
@NetRevealSanity
@P1
Feature: NetReveal Menu Items test

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal application by login: "admin" and password: "password"

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I am on Main Menu
    Then I assert that the following the menu item: "<page>" is in the system
    And I assert that the title of the page contains: "<title>"
    Examples:
      | page                                                                          | title                                             |
      | My Work->My Alerts->My Active Alerts                                          | EIM: My Alerts                                    |
      | My Work->My Alerts->Create Alert                                              | EIM: Create Alert                                 |
      | My Work->Get Next Alert                                                       |                                                   |
      | My Work->Get Next TF Alert                                                    | EIM: Alert:                                       |
      | My Work->My Cases->My Active Cases                                            | EIM: My Cases                                     |
      | My Work->My Cases->Create Case                                                | EIM: Create Case                                  |
      | My Work->My Minor Groups->My Minor Groups                                     | EIM: My Minor Groups                              |
      | My Work->My Minor Groups->Create Minor Group                                  | EIM: Create Minor Group                           |
      | My Work->My Tasks->Daily View                                                 | EIM: My Tasks                                     |
      | My Work->My Tasks->Weekly View                                                | EIM: My Tasks                                     |
      | My Work->My Tasks->Overdue                                                    | EIM: My Tasks                                     |
      | My Work->My Delegated Tasks->Daily View                                       | EIM: My Delegated Tasks                           |
      | My Work->My Delegated Tasks->Weekly View                                      | EIM: My Delegated Tasks                           |
      | My Work->My Delegated Tasks->Overdue                                          | EIM: My Delegated Tasks                           |
      | My Work->My Notifications->Inbox                                              | EIM: Notifications                                |
      | My Work->My Notifications->Sent Items                                         | EIM: Notifications                                |
      | My Work->My Notifications->Deleted Items                                      | EIM: Notifications                                |
      | My Work->My Disclosures->Pending Review                                       | EIM: Disclosures Home                             |
      | My Work->My Disclosures->Pending Approval                                     | EIM: Disclosures Home                             |

      | Group Work->All Alerts                                                        | EIM: Search Alerts                                |
      | Group Work->Alerting Subjects                                                 | EIM: Alerting Subjects                            |
      | Group Work->All Cases                                                         | EIM: Search All Cases                             |
      | Group Work->All Minor Groups                                                  | EIM: Search Minor Groups                          |
      | Group Work->Disclosures: Home                                                 | EIM: Disclosures Home                             |
      | Group Work->All Disclosures                                                   | EIM: Search Disclosures                           |
      | Group Work->All E-Files->FinCEN                                               | EIM: Search E-Files                               |
      | Group Work->All E-Files->FinCEN SAR (2012)                                    | EIM: Search E-Files                               |
      | Group Work->Transaction Worklist                                              | EIM: Transaction Worklist                         |
      | Group Work->All Screening Batches                                             | EIM: All Screening Batches                        |

      | Back Office->Subjects->Customers                                              | EIM: Search Subjects                              |
      | Back Office->Subjects->Associated Parties                                     | EIM: Search Subjects                              |
      | Back Office->Subjects->Counterparties                                         | EIM: Search Subjects                              |
      | Back Office->Accounts                                                         | EIM: Search Accounts                              |
      | Back Office->Transactions                                                     | EIM: Search Transactions                          |
      | Back Office->Cards                                                            | EIM: Search Cards                                 |
      | Back Office->Events                                                           | EIM: Search Events                                |
      | Back Office->Web Events                                                       | EIM: Search Web Events                            |
      | Back Office->Applications                                                     | EIM: Search for Applications                      |

      | Dashboards->Customer Risk Dashboard                                           | EIM: Customer Risk Dashboard                      |
      | Dashboards->Alerts Dashboard                                                  | EIM: Alerts Dashboard                             |
      | Dashboards->Transaction Filtering MIS                                         | EIM: MIS Report: Transaction Filtering            |
      | Dashboards->Transaction Filtering MIS Alerts                                  | EIM: MIS Alerts Report: Transaction Filtering     |
      | Dashboards->Sanction & PEP MIS Alerts                                         | EIM: Sanction & PEP MIS                           |

      | Administration->Authentication->Users                                         | Users                                             |
      | Administration->Authentication->Create User                                   | Create User                                       |
      | Administration->Authentication->Groups                                        | Groups                                            |
      | Administration->Authentication->Create Group                                  | Create Group                                      |
      | Administration->Authentication->Home Page Editor                              | Home Page Editor                                  |
      | Administration->Authentication->LDAP Servers                                  | LDAP Server List                                  |
      | Administration->User Monitoring->User Trace Results                           | User Trace Results                                |
      | Administration->Authorisation->Roles                                          | Roles                                             |
      | Administration->Authorisation->Permission Editor                              | Permission Editor                                 |
      | Administration->Authorisation->Domains                                        | Domains                                           |
      | Administration->Authorisation->Organizational Units                           | Organizational Units                              |
      | Administration->Auditing->Audit Log Search                                    | Audit Log Search                                  |
      | Administration->Auditing->Audit Configuration                                 | Audit Configuration                               |
      | Administration->Auditing->User Summary                                        | User Summary                                      |
      | Administration->Auditing->Permission Analysis                                 | Permission Analysis                               |
      | Administration->Auditing->Role Analysis                                       | Role Analysis                                     |
      | Administration->Security->Security Classifications                            | Security Classifications                          |
      | Administration->Security->Authentication Control                              | Authentication Control                            |
      | Administration->Session Management->Active Sessions                           | Active Sessions                                   |
      | Administration->Session Management->Session Parameters                        | Session Parameters                                |
      | Administration->Scheduler->Job Schedules                                      | Job Schedules                                     |
      | Administration->Connectivity->Dynamic DataSources                             | Dynamic DataSources                               |
      | Administration->Connectivity->DataSource Parameters                           | DataSource Parameters                             |
      | Administration->Connectivity->External Connectors                             | External Connector List                           |
      | Administration->Maintenance->Account Statuses                                 | Account Statuses                                  |
      | Administration->Maintenance->Product Source Types                             | Product Source Types                              |
      | Administration->Maintenance->Branches                                         | Branches                                          |
      | Administration->Maintenance->Countries                                        | Countries                                         |
      | Administration->Maintenance->Currencies                                       | Currencies                                        |
      | Administration->Maintenance->Customer Statuses                                | Customer Statuses                                 |
      | Administration->Maintenance->Customer Types                                   | Customer Types                                    |
      | Administration->Maintenance->Lookup List                                      | Lookup Types                                      |
      | Administration->Maintenance->Lookup Range List                                | Lookup Range Types                                |
      | Administration->Maintenance->Transaction Types                                | Transaction Types                                 |
      | Administration->System->Installed Modules                                     | Installed Modules                                 |
      | Administration->System->System Parameters                                     | System Parameters                                 |
      | Administration->System->Licencing                                             | Licencing                                         |
      | Administration->Config Management->Menu Editor                                | Menu Editor                                       |
      | Administration->Config Management->Import Configuration                       | Configuration                                     |
      | Administration->Config Management->Export Configuration                       | Base Platform Configuration Export                |
      | Administration->Operations->Lock Manager                                      | Lock Manager                                      |
      | Administration->Operations->System Metrics                                    | System Metrics                                    |
      | Administration->Operations->Server States                                     | Server States                                     |
      | Administration->Operations->User Activity Traces                              | User Activity Traces                              |
      | Administration->Operations->Tracing Parameters                                | Tracing Parameters                                |
      | Administration->Operations->Database Release History                          | Database Release History                          |
      | Administration->Operations->Login Notices                                     | Login Notices                                     |
      | Administration->Batch Process Monitor                                         | Batch Process Monitor                             |
      | Administration->Queuing and Routing->Manage Queues                            | Manage Queues                                     |
      | Administration->Queuing and Routing->Manage Subscribers                       | Manage Subscribers                                |
      | Administration->Queuing and Routing->Manage Workflow Rules                    | Manage Rules                                      |
      | Administration->Queuing and Routing->Manage Expressions                       | Manage Expressions                                |
      | Administration->Queuing and Routing->Import Configuration                     | Import Workflow Rules Configuration               |
      | Administration->Queuing and Routing->Export Configuration                     | Export Configuration                              |
      | Administration->Queuing and Routing->Reload Configuration                     |                                                   |

      | Application Builder->View All Applications                                    | Application List                                  |
      | Application Builder->New Application                                          | Application : Create                              |
      | Application Builder->Wizards->Section Generator                               | Generate Section                                  |
      | Application Builder->Wizards->Field Generator                                 | Generate Fields                                   |
      | Application Builder->Import Application                                       | Upload                                            |
      | Application Builder->Application Parameters                                   | Application Parameters                            |
      | Application Builder->Reload Applications                                      | Application List                                  |
      | Application Builder->Search->Recently Changed                                 | Recently Changed                                  |
      | Application Builder->Search->General Search                                   | Screen Search                                     |
      | Application Builder->Set up->Config Objects                                   | Config Objects                                    |
      | Application Builder->Set up->Config Params                                    | Config Params                                     |
      | Application Builder->Set up->App Config                                       | App Config                                        |
      | Application Builder->Dashboard Manager                                        | Dashboard Manager                                 |
      | Application Builder->SQL Test Results                                         | SQL Test Results                                  |
      | Application Builder->FTS Entity Configuration                                 | FTS Entity Configuration                          |
      | Application Builder->Procedures                                               | Procedures List                                   |
      | Application Builder->Application Triggers                                     | Application Triggers                              |
      | Application Builder->Dependency Graph (for Oracle only)                       | Dependency Graph (for Oracle only)                |
      | Application Builder->DB Objects Search (for Oracle only)                      | Search for DB Objects Usage                       |

      | Workflow Configurator->Workflows                                              | Workflow Configurator                             |
      | Workflow Configurator->Import Workflows                                       | Workflow Import/Export                            |
      | Workflow Configurator->Export Workflows                                       | Workflow Configurator                             |
      | Workflow Configurator->Merge Workflows                                        | Workflow Configurator                             |
      | Workflow Configurator->Reload Workflows                                       | Workflow Configurator                             |
      | Workflow Configurator->Consistency Checking Tools                             | Consistency Checking Tools                        |

      | Watchlist Manager->Lists->Standard Lists                                      | Standard List Manager                             |
      | Watchlist Manager->Lists->Worldcheck                                          | Worldcheck List Manager                           |
      | Watchlist Manager->Lists->DowJones PFA                                        | Dow Jones List Manager                            |
      | Watchlist Manager->Lists->Accuity                                             | Accuity List Manager                              |
      | Watchlist Manager->Administration->Data Source Manager                        | DataSource Manager                                |
      | Watchlist Manager->Administration->Data Source Checks                         | Detection Check Manager                           |
      | Watchlist Manager->Administration->Data Labels                                | Detection Manager                                 |
      | Watchlist Manager->Administration->Export WLM config                          | Export WLM Configuration                          |
      | Watchlist Manager->Administration->Import WLM config                          | Import WLM Configuration                          |
      | Watchlist Manager->Administration->Check Reason Manager                       | Check Reason Manager                              |
      | Watchlist Manager->Administration->Text Normalization Rule Sets               | Normalization Rule Sets                           |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules       | Text Normalization Data Source Rules              |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules        | Text Normalization Watch List Rules               |
      | Watchlist Manager->Administration->Text Normalization Test                    | Text Normalization Test                           |
      | Watchlist Manager->Administration->WLM Metrics                                | WLM Metrics                                       |
      | Watchlist Manager->Administration->WLM Indexes Metrics                        | WLM Metrics                                       |
      | Watchlist Manager->Administration->View Coverage Report                       | WLM Coverage Report                               |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag              | Calculate WLM BO Screening Flag                   |
      | Watchlist Manager->Business Areas->Business Area Listing                      | Business Area Listing                             |
      | Watchlist Manager->Business Areas->Create Business Area                       | Create Business Area                              |
      | Watchlist Manager->Processing->Single Lookup                                  | Single Lookup                                     |
      | Watchlist Manager->Processing->Batch Processing                               | Batch Processing                                  |
      | Watchlist Manager->Processing->Business Area processing                       | Business Area Processing                          |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                     | Match Exclusion Rules                             |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions                 | Recorded Match Exclusions                         |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups                    | Match Exclusion Groups                            |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration      | Reload Match Exclusion Configuration              |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration      | Export Match Exclusion Configuration              |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration      | Import Match Exclusion Configuration              |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker              | Match Exclusion Rule Checker                      |
      | Watchlist Manager->Ad hoc Lookup                                              | Ad hoc Lookup                                     |
      | Watchlist Manager->Email Admin Table                                          | Email Request Admin Table                         |

      | Scenario Manager->Scenario Manager                                            | Configurations                                    |
      | Scenario Manager->Scenario Manager Java Application                           |                                                   |
      | Scenario Manager->Scenario Manager Lists                                      | Top Level Configurations                          |
      | Scenario Manager->System Log                                                  | System Log                                        |
      | Scenario Manager->Bulk Operations                                             | Scenario Manager - Bulk Operations                |

      | Scenario Manager - AML Suspicious Activity->Scenario Manager                  | Configurations                                    |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager Java Application |                                                   |
      | Scenario Manager - AML Suspicious Activity->Shared List Management            | AML - Suspicious Activity Configurations          |
      | Scenario Manager - AML Suspicious Activity->Refresh                           | Refresh AML Configuration                         |

      | Scenario Manager - CDD->Risk Model Administration->Risk Models                | Risk Model Manager                                |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD     | Risk Model Manager                                |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model          | Import Risk Model                                 |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model          | Export Risk Model                                 |
      | Scenario Manager - CDD->Scenario Manager                                      | Configurations                                    |
      | Scenario Manager - CDD->Scenario Manager Java Application                     |                                                   |
      | Scenario Manager - CDD->Shared List Management                                | CDD - Customer Acceptance Configurations          |
      | Scenario Manager - CDD->Refresh                                               | Refresh CDD - Customer Acceptance Configuration   |
      | Scenario Manager - CDD->Rescore All                                           | CDD - Rescore All                                 |

      | Scenario Manager - Correspondent Banking->Scenario Manager                    | Configurations                                    |
      | Scenario Manager - Correspondent Banking->Scenario Manager Java Application   |                                                   |
      | Scenario Manager - Correspondent Banking->Shared List Management              | CDD - Rescore All                                 |
      | Scenario Manager - Correspondent Banking->Refresh                             | Refresh AML - Correspondent Banking Configuration |

      | Services Manager->Services Configuration                                      | Services Manager                                  |
      | Services Manager->Import Configuration                                        | Import Configuration                              |
      | Services Manager->Export Configuration                                        | Services Manager                                  |
      | Services Manager->Reload Configuration                                        |                                                   |
      | Services Manager->Send Test Message                                           | Send Real-Time Message                            |
      | Services Manager->Error Log                                                   | Services Manager Error Log                        |
      | Services Manager->Operations->Monitoring Configuration                        | Operations Monitoring Details                     |
      | Services Manager->Operations->Monitoring                                      |                                                   |
      | Services Manager->Acquisition Progress                                        | Acquisition Progress                              |
      | Services Manager->Services Search (for Oracle only)                           | Search Services                                   |
      | Services Manager->Acquisition Results                                         | Check Alerts after acquisition                    |

      | Command And Control->Configuration                                            | Command And Control                               |
      | Command And Control->Export Configuration                                     | Command And Control                               |
      | Command And Control->Import Configuration                                     | Import Configuration                              |
      | Command And Control->Reload Configuration                                     |                                                   |
      | Command And Control->Report Builder                                           | Report Builder                                    |
      | Command And Control->Metric Jobs                                              | Metric Populator Jobs                             |

      | Optimization->AML Optimization->Detection Analysis                            | AML Optimization : Detection Analysis             |
      | Optimization->AML Optimization->Scenario Analysis                             | AML Optimization: Scenario Analysis               |
      | Optimization->AML Optimization->Parameter Optimization                        | Parameter Optimization                            |
      | Optimization->AML Optimization->Simulation                                    | AML Optimization: Simulation                      |
      | Optimization->AML Optimization->Profile Store Manager                         | Profile Store Manager                             |
      | Optimization->AML Optimization->Scenario Manager                              | Configurations                                    |
      | Optimization->AML Optimization->Scenario Manager Java Application             |                                                   |
















