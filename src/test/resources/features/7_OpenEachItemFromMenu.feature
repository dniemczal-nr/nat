#mvn clean verify -Dtags="@7" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@7
@BasePlat
@MainMenu
@Permissions
@NetReveal

Feature: 7 Open each item from menu

  Background:
    Given I open NetReveal Environment

  @7-1
    @OpenJDK
    @Positive
    @Functional
    @P1
  Scenario Outline: 7-1 Open <Page> item from menu and verify that its title is displayed correctly
    When I log into NetReveal as "admin"
    And I am on Main Menu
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

  @ignore
    @7-2
    @OpenJDK
    @Positive
    @Functional
    @P1
  Scenario Outline: 7-2 Verify that user with <User> can open <Page> item from menu and verify that it is displayed correctly
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the title of the page contains: "<Title>"
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    @EBE000320-1913
    Examples:
      | User                  | Page                                           | Title       |
      | System Administration | Administration->Config Management->Menu Editor | Menu Editor |
    @EBE000320-1036
    @EBE000320-1910
    Examples:
      | User                | Page                                  | Title |
      | User Administration | Administration->Authentication->Users | Users |
    @EBE000320-1036
    @EBE000320-1911
    Examples:
      | User                | Page                                        | Title       |
      | User Administration | Administration->Authentication->Create User | Create User |
    @EBE000320-1036
    @EBE000320-1912
    Examples:
      | User                | Page                                   | Title  |
      | User Administration | Administration->Authentication->Groups | Groups |
    @EBE000320-1036
    @EBE000320-1907
    Examples:
      | User          | Page                      | Title                    |
      | AML Read-Only | Back Office->Transactions | EIM: Search Transactions |
    @EBE000320-1036
    @EBE000320-1909
    Examples:
      | User                  | Page                      | Title                    |
      | AML Quality Assurance | Back Office->Transactions | EIM: Search Transactions |

    @EBE000320-1036
    Examples:
      | User                                   | Page                                                         | Title                              |
      | System Administration                  | Change Password                                              | Change Password                    |
      | System Administration                  | Change Password                                              | Change Password                    |
      | System Administration                  | Administration->Config Management->Import Configuration      | Configuration                      |
      | System Administration                  | Administration->Config Management->Export Configuration      | Base Platform Configuration Export |
      | System Administration                  | Administration->System->Installed Modules                    | Installed Modules                  |
      | System Administration                  | Administration->System->System Parameters                    | System Parameters                  |
      | System Administration                  | Administration->System->Licencing                            | Licencing                          |
      | System Administration                  | Administration->Scheduler->Job Schedules                     | Job Schedules                      |

      | User Administration                    | Change Password                                              | Change Password                    |
      | User Administration                    | Administration->Authentication->Users                        | Users                              |
      | User Administration                    | Administration->Authentication->Create User                  | Create User                        |
      | User Administration                    | Administration->Authentication->Groups                       | Groups                             |
      | User Administration                    | Administration->User Monitoring->User Trace Results          | User Trace Results                 |
      | User Administration                    | Administration->Authorisation->Roles                         | Roles                              |
      | User Administration                    | Administration->Authorisation->Permission Editor             | Permission Editor                  |
      | User Administration                    | Administration->Authorisation->Domains                       | Domains                            |
      | User Administration                    | Administration->Authorisation->Organizational Units          | Organizational Units               |
      | User Administration                    | Administration->Auditing->Audit Log Search                   | Audit Log Search                   |
      | User Administration                    | Administration->Auditing->Audit Configuration                | Audit Configuration                |
      | User Administration                    | Administration->Auditing->User Summary                       | User Summary                       |
      | User Administration                    | Administration->Auditing->Permission Analysis                | Permission Analysis                |
      | User Administration                    | Administration->Auditing->Role Analysis                      | Role Analysis                      |
      | User Administration                    | Administration->Security->Security Classifications           | Security Classification            |
      | User Administration                    | Administration->Security->Authentication Control             | Authentication Control             |
      | User Administration                    | Administration->Session Management->Active Sessions          | Active Sessions                    |
      | User Administration                    | Administration->Session Management->Session Parameters       | Session Parameters                 |
      | User Administration                    | Administration->Operations->Lock Manager                     | Lock Manager                       |
      | User Administration                    | Administration->Operations->User Activity Traces             | User Activity Traces               |
      | User Administration                    | Administration->Operations->Tracing Parameters               | Tracing Parameters                 |
      | User Administration                    | Administration->Operations->Login Notices                    | Login Notices                      |

      | Enterprise Investigation Administrator | Change Password                                              | Change Password                    |
      | Enterprise Investigation Administrator | Administration->Session Management->Active Sessions          | Active Sessions                    |
      | Enterprise Investigation Administrator | Administration->Session Management->Session Parameters       | Session Parameters                 |
      | Enterprise Investigation Administrator | Administration->Operations->Lock Manager                     | Lock Manager                       |

      | Command and Control Report Builder     | Change Password                                              | Change Password                    |
      | Command and Control Report Builder     | Command And Control->Report Builder                          | Report Builder                     |

      | Command and Control Administrator      | Change Password                                              | Change Password                    |

      | AML Scenario Manager                   | Change Password                                              | Change Password                    |
      | AML Scenario Manager                   | Scenario Manager - AML Suspicious Activity->Scenario Manager | Configurations                     |
      | AML Scenario Manager                   | Scenario Manager->System Log                                 | System Log                         |

      | Scenario Manager Lists - Denmark       | Change Password                                              | Change Password                    |
      | Scenario Manager Lists - Denmark       | Scenario Manager->System Log                                 | System Log                         |

      | Nordea Local Administrator             | Change Password                                              | Change Password                    |
      | Nordea Local Administrator             | Watchlist Manager->Lists->Standard Lists                     | Standard List Manager              |
      | Nordea Local Administrator             | Watchlist Manager->Processing->Batch Processing              | Batch Processing                   |
      | Nordea Local Administrator             | Watchlist Manager->Processing->Business Area processing      | Business Area Processing           |

      | Group CRO                              | Change Password                                              | Change Password                    |
      | Group CRO                              | My Work->My Alerts->My Active Alerts                         | EIM: My Alerts                     |
      | Group CRO                              | My Work->My Alerts->Create Alert                             | EIM: Create Alert                  |
      | Group CRO                              | My Work->My Minor Groups->My Minor Groups                    | EIM: My Minor Groups               |
      | Group CRO                              | My Work->My Minor Groups->Create Minor Group                 | EIM: Create Minor Group            |
      | Group CRO                              | My Work->My Tasks->Daily View                                | EIM: My Tasks                      |
      | Group CRO                              | My Work->My Tasks->Weekly View                               | EIM: My Tasks                      |
      | Group CRO                              | My Work->My Tasks->Overdue                                   | EIM: My Tasks                      |
      | Group CRO                              | Group Work->All Alerts                                       | EIM: Search Alerts                 |
      | Group CRO                              | Group Work->All Minor Groups                                 | EIM: Search Minor Groups           |
      | Group CRO                              | Group Work->All Disclosures                                  | EIM: Search Disclosures            |
      | Group CRO                              | Back Office->Accounts                                        | EIM: Search Accounts               |
      | Group CRO                              | Back Office->Transactions                                    | EIM: Search Transactions           |

      | AML Investigator                       | Change Password                                              | Change Password                    |
      | AML Investigator                       | My Work->My Alerts->My Active Alerts                         | EIM: My Alerts                     |
      | AML Investigator                       | My Work->My Alerts->Create Alert                             | EIM: Create Alert                  |
      | AML Investigator                       | My Work->My Minor Groups->My Minor Groups                    | EIM: My Minor Groups               |
      | AML Investigator                       | My Work->My Minor Groups->Create Minor Group                 | EIM: Create Minor Group            |
      | AML Investigator                       | My Work->My Tasks->Daily View                                | EIM: My Tasks                      |
      | AML Investigator                       | My Work->My Tasks->Weekly View                               | EIM: My Tasks                      |
      | AML Investigator                       | My Work->My Tasks->Overdue                                   | EIM: My Tasks                      |
      | AML Investigator                       | Group Work->All Alerts                                       | EIM: Search Alerts                 |
      | AML Investigator                       | Group Work->All Minor Groups                                 | EIM: Search Minor Groups           |
      | AML Investigator                       | Group Work->All Disclosures                                  | EIM: Search Disclosures            |
      | AML Investigator                       | Back Office->Accounts                                        | EIM: Search Accounts               |
      | AML Investigator                       | Back Office->Transactions                                    | EIM: Search Transactions           |

      | AML Supervisor                         | Change Password                                              | Change Password                    |
      | AML Supervisor                         | My Work->My Alerts->My Active Alerts                         | EIM: My Alerts                     |
      | AML Supervisor                         | My Work->My Alerts->Create Alert                             | EIM: Create Alert                  |
      | AML Supervisor                         | My Work->My Minor Groups->My Minor Groups                    | EIM: My Minor Groups               |
      | AML Supervisor                         | My Work->My Minor Groups->Create Minor Group                 | EIM: Create Minor Group            |
      | AML Supervisor                         | My Work->My Tasks->Daily View                                | EIM: My Tasks                      |
      | AML Supervisor                         | My Work->My Tasks->Weekly View                               | EIM: My Tasks                      |
      | AML Supervisor                         | My Work->My Tasks->Overdue                                   | EIM: My Tasks                      |
      | AML Supervisor                         | Group Work->All Alerts                                       | EIM: Search Alerts                 |
      | AML Supervisor                         | Group Work->All Minor Groups                                 | EIM: Search Minor Groups           |
      | AML Supervisor                         | Group Work->All Disclosures                                  | EIM: Search Disclosures            |
      | AML Supervisor                         | Back Office->Accounts                                        | EIM: Search Accounts               |
      | AML Supervisor                         | Back Office->Transactions                                    | EIM: Search Transactions           |

      | AML Read-Only                          | Change Password                                              | Change Password                    |
      | AML Read-Only                          | My Work->My Alerts->My Active Alerts                         | EIM: My Alerts                     |
      | AML Read-Only                          | My Work->My Alerts->Create Alert                             | EIM: Create Alert                  |
      | AML Read-Only                          | My Work->My Minor Groups->My Minor Groups                    | EIM: My Minor Groups               |
      | AML Read-Only                          | My Work->My Minor Groups->Create Minor Group                 | EIM: Create Minor Group            |
      | AML Read-Only                          | My Work->My Tasks->Daily View                                | EIM: My Tasks                      |
      | AML Read-Only                          | My Work->My Tasks->Weekly View                               | EIM: My Tasks                      |
      | AML Read-Only                          | My Work->My Tasks->Overdue                                   | EIM: My Tasks                      |
      | AML Read-Only                          | Group Work->All Alerts                                       | EIM: Search Alerts                 |
      | AML Read-Only                          | Group Work->All Minor Groups                                 | EIM: Search Minor Groups           |
      | AML Read-Only                          | Group Work->All Disclosures                                  | EIM: Search Disclosures            |
      | AML Read-Only                          | Back Office->Accounts                                        | EIM: Search Accounts               |
      | AML Read-Only                          | Back Office->Transactions                                    | EIM: Search Transactions           |
      | User Role                              | Page                                                         | Title                              |
      | System Administration                  | Administration->Config Management->Menu Editor               | Menu Editor                        |
      | System Administration                  | Administration->Config Management->Import Configuration      | Configuration                      |
      | System Administration                  | Administration->Config Management->Export Configuration      | Base Platform Configuration Export |
      | System Administration                  | Administration->System->Installed Modules                    | Installed Modules                  |
      | System Administration                  | Administration->System->System Parameters                    | System Parameters                  |
      | System Administration                  | Administration->System->Licencing                            | Licencing                          |
      | System Administration                  | Administration->Scheduler->Job Schedules                     | Job Schedules                      |

      | User Administration                    | Change Password                                              | Change Password                    |
      | User Administration                    | Administration->User Monitoring->User Trace Results          | User Trace Results                 |
      | User Administration                    | Administration->Authorisation->Roles                         | Roles                              |
      | User Administration                    | Administration->Authorisation->Permission Editor             | Permission Editor                  |
      | User Administration                    | Administration->Authorisation->Domains                       | Domains                            |
      | User Administration                    | Administration->Authorisation->Organizational Units          | Organizational Units               |
      | User Administration                    | Administration->Auditing->Audit Log Search                   | Audit Log Search                   |
      | User Administration                    | Administration->Auditing->Audit Configuration                | Audit Configuration                |
      | User Administration                    | Administration->Auditing->User Summary                       | User Summary                       |
      | User Administration                    | Administration->Auditing->Permission Analysis                | Permission Analysis                |
      | User Administration                    | Administration->Auditing->Role Analysis                      | Role Analysis                      |
      | User Administration                    | Administration->Security->Security Classifications           | Security Classification            |
      | User Administration                    | Administration->Security->Authentication Control             | Authentication Control             |
      | User Administration                    | Administration->Session Management->Active Sessions          | Active Sessions                    |
      | User Administration                    | Administration->Session Management->Session Parameters       | Session Parameters                 |
      | User Administration                    | Administration->Operations->Lock Manager                     | Lock Manager                       |
      | User Administration                    | Administration->Operations->User Activity Traces             | User Activity Traces               |
      | User Administration                    | Administration->Operations->Tracing Parameters               | Tracing Parameters                 |
      | User Administration                    | Administration->Operations->Login Notices                    | Login Notices                      |

      | Enterprise Investigation Administrator | Change Password                                              | Change Password                    |
      | Enterprise Investigation Administrator | Administration->Session Management->Active Sessions          | Active Sessions                    |
      | Enterprise Investigation Administrator | Administration->Session Management->Session Parameters       | Session Parameters                 |
      | Enterprise Investigation Administrator | Administration->Operations->Lock Manager                     | Lock Manager                       |

      | Command and Control Report Builder     | Change Password                                              | Change Password                    |
      | Command and Control Report Builder     | Command And Control->Report Builder                          | Report Builder                     |

      | Command and Control Administrator      | Change Password                                              | Change Password                    |

      | AML Scenario Manager                   | Change Password                                              | Change Password                    |
      | AML Scenario Manager                   | Scenario Manager - AML Suspicious Activity->Scenario Manager | Configurations                     |
      | AML Scenario Manager                   | Scenario Manager->System Log                                 | System Log                         |

      | Scenario Manager Lists - Denmark       | Change Password                                              | Change Password                    |
      | Scenario Manager Lists - Denmark       | Scenario Manager->System Log                                 | System Log                         |

      | Nordea Local Administrator             | Change Password                                              | Change Password                    |
      | Nordea Local Administrator             | Watchlist Manager->Lists->Standard Lists                     | Standard List Manager              |
      | Nordea Local Administrator             | Watchlist Manager->Processing->Batch Processing              | Batch Processing                   |
      | Nordea Local Administrator             | Watchlist Manager->Processing->Business Area processing      | Business Area Processing           |

      | Group CRO                              | Change Password                                              | Change Password                    |
      | Group CRO                              | My Work->My Alerts->My Active Alerts                         | EIM: My Alerts                     |
      | Group CRO                              | My Work->My Alerts->Create Alert                             | EIM: Create Alert                  |
      | Group CRO                              | My Work->My Minor Groups->My Minor Groups                    | EIM: My Minor Groups               |
      | Group CRO                              | My Work->My Minor Groups->Create Minor Group                 | EIM: Create Minor Group            |
      | Group CRO                              | My Work->My Tasks->Daily View                                | EIM: My Tasks                      |
      | Group CRO                              | My Work->My Tasks->Weekly View                               | EIM: My Tasks                      |
      | Group CRO                              | My Work->My Tasks->Overdue                                   | EIM: My Tasks                      |
      | Group CRO                              | Group Work->All Alerts                                       | EIM: Search Alerts                 |
      | Group CRO                              | Group Work->All Minor Groups                                 | EIM: Search Minor Groups           |
      | Group CRO                              | Group Work->All Disclosures                                  | EIM: Search Disclosures            |
      | Group CRO                              | Back Office->Accounts                                        | EIM: Search Accounts               |
      | Group CRO                              | Back Office->Transactions                                    | EIM: Search Transactions           |

      | AML Investigator                       | Change Password                                              | Change Password                    |
      | AML Investigator                       | My Work->My Alerts->My Active Alerts                         | EIM: My Alerts                     |
      | AML Investigator                       | My Work->My Alerts->Create Alert                             | EIM: Create Alert                  |
      | AML Investigator                       | My Work->My Minor Groups->My Minor Groups                    | EIM: My Minor Groups               |
      | AML Investigator                       | My Work->My Minor Groups->Create Minor Group                 | EIM: Create Minor Group            |
      | AML Investigator                       | My Work->My Tasks->Daily View                                | EIM: My Tasks                      |
      | AML Investigator                       | My Work->My Tasks->Weekly View                               | EIM: My Tasks                      |
      | AML Investigator                       | My Work->My Tasks->Overdue                                   | EIM: My Tasks                      |
      | AML Investigator                       | Group Work->All Alerts                                       | EIM: Search Alerts                 |
      | AML Investigator                       | Group Work->All Minor Groups                                 | EIM: Search Minor Groups           |
      | AML Investigator                       | Group Work->All Disclosures                                  | EIM: Search Disclosures            |
      | AML Investigator                       | Back Office->Accounts                                        | EIM: Search Accounts               |
      | AML Investigator                       | Back Office->Transactions                                    | EIM: Search Transactions           |

      | AML Supervisor                         | Change Password                                              | Change Password                    |
      | AML Supervisor                         | My Work->My Alerts->My Active Alerts                         | EIM: My Alerts                     |
      | AML Supervisor                         | My Work->My Alerts->Create Alert                             | EIM: Create Alert                  |
      | AML Supervisor                         | My Work->My Minor Groups->My Minor Groups                    | EIM: My Minor Groups               |
      | AML Supervisor                         | My Work->My Minor Groups->Create Minor Group                 | EIM: Create Minor Group            |
      | AML Supervisor                         | My Work->My Tasks->Daily View                                | EIM: My Tasks                      |
      | AML Supervisor                         | My Work->My Tasks->Weekly View                               | EIM: My Tasks                      |
      | AML Supervisor                         | My Work->My Tasks->Overdue                                   | EIM: My Tasks                      |
      | AML Supervisor                         | Group Work->All Alerts                                       | EIM: Search Alerts                 |
      | AML Supervisor                         | Group Work->All Minor Groups                                 | EIM: Search Minor Groups           |
      | AML Supervisor                         | Group Work->All Disclosures                                  | EIM: Search Disclosures            |
      | AML Supervisor                         | Back Office->Accounts                                        | EIM: Search Accounts               |
      | AML Supervisor                         | Back Office->Transactions                                    | EIM: Search Transactions           |

      | AML Read-Only                          | Change Password                                              | Change Password                    |
      | AML Read-Only                          | My Work->My Alerts->My Active Alerts                         | EIM: My Alerts                     |

      | AML Read-Only                          | My Work->My Minor Groups->My Minor Groups                    | EIM: My Minor Groups               |
      | AML Read-Only                          | My Work->My Minor Groups->Create Minor Group                 | EIM: Create Minor Group            |
      | AML Read-Only                          | My Work->My Tasks->Daily View                                | EIM: My Tasks                      |
      | AML Read-Only                          | My Work->My Tasks->Weekly View                               | EIM: My Tasks                      |
      | AML Read-Only                          | My Work->My Tasks->Overdue                                   | EIM: My Tasks                      |
      | AML Read-Only                          | Group Work->All Alerts                                       | EIM: Search Alerts                 |
      | AML Read-Only                          | Group Work->All Minor Groups                                 | EIM: Search Minor Groups           |
      | AML Read-Only                          | Group Work->All Disclosures                                  | EIM: Search Disclosures            |
      | AML Read-Only                          | Back Office->Accounts                                        | EIM: Search Accounts               |

      | AML Quality Assurance                  | Change Password                                              | Change Password                    |
      | AML Quality Assurance                  | My Work->My Alerts->My Active Alerts                         | EIM: My Alerts                     |

      | AML Quality Assurance                  | My Work->My Minor Groups->My Minor Groups                    | EIM: My Minor Groups               |
      | AML Quality Assurance                  | My Work->My Minor Groups->Create Minor Group                 | EIM: Create Minor Group            |
      | AML Quality Assurance                  | My Work->My Tasks->Daily View                                | EIM: My Tasks                      |
      | AML Quality Assurance                  | My Work->My Tasks->Weekly View                               | EIM: My Tasks                      |
      | AML Quality Assurance                  | My Work->My Tasks->Overdue                                   | EIM: My Tasks                      |
      | AML Quality Assurance                  | Group Work->All Alerts                                       | EIM: Search Alerts                 |
      | AML Quality Assurance                  | Group Work->All Minor Groups                                 | EIM: Search Minor Groups           |
      | AML Quality Assurance                  | Group Work->All Disclosures                                  | EIM: Search Disclosures            |
      | AML Quality Assurance                  | Back Office->Accounts                                        | EIM: Search Accounts               |

    @EBE000320-1630
    @SEPAL1Investigator
    Examples:
      | User                | Page                                 | Title                      |
      | TSS L1 Investigator | Change Password                      | Change Password            |
      | TSS L1 Investigator | My Work->Home                        | EIM                        |
      | TSS L1 Investigator | My Work->My Alerts->My Active Alerts | EIM: My Alerts             |
      | TSS L1 Investigator | My Work->Get Next TF Alert           |                            |
      | TSS L1 Investigator | My Work->My Cases->My Active Cases   | EIM: My Cases              |
      | TSS L1 Investigator | My Work->My Cases->Create Case       | EIM: Create Case           |
      | TSS L1 Investigator | Group Work->All Alerts               | EIM: Search Alerts         |
      | TSS L1 Investigator | Group Work->All Cases                | EIM: Search All Cases      |
      | TSS L1 Investigator | Group Work->Transaction Worklist     | EIM: Transaction Worklist  |
      | TSS L1 Investigator | Group Work->All Screening Batches    | EIM: All Screening Batches |
      | TSS L1 Investigator | Group Work->All Cases                | EIM: Search All Cases      |

    @EBE000320-1652
    @SEPAL1Investigator
    Examples:
      | User                         | Page                                 | Title                      |
      | TSS L1 Investigator DK group | Change Password                      | Change Password            |
      | TSS L1 Investigator DK group | My Work->Home                        | EIM                        |
      | TSS L1 Investigator DK group | My Work->My Alerts->My Active Alerts | EIM: My Alerts             |
      | TSS L1 Investigator DK group | My Work->Get Next TF Alert           |                            |
      | TSS L1 Investigator DK group | My Work->My Cases->My Active Cases   | EIM: My Cases              |
      | TSS L1 Investigator DK group | My Work->My Cases->Create Case       | EIM: Create Case           |
      | TSS L1 Investigator DK group | Group Work->All Alerts               | EIM: Search Alerts         |
      | TSS L1 Investigator DK group | Group Work->All Cases                | EIM: Search All Cases      |
      | TSS L1 Investigator DK group | Group Work->Transaction Worklist     | EIM: Transaction Worklist  |
      | TSS L1 Investigator DK group | Group Work->All Screening Batches    | EIM: All Screening Batches |
      | TSS L1 Investigator DK group | Group Work->All Cases                | EIM: Search All Cases      |

    @EBE000320-1630
    @SEPAL1Trainee
    Examples:
      | User           | Page                                 | Title                      |
      | TSS L1 Trainee | Change Password                      | Change Password            |
      | TSS L1 Trainee | My Work->Home                        | EIM                        |
      | TSS L1 Trainee | My Work->My Alerts->My Active Alerts | EIM: My Alerts             |
      | TSS L1 Trainee | My Work->Get Next TF Alert           |                            |
      | TSS L1 Trainee | My Work->My Cases->My Active Cases   | EIM: My Cases              |
      | TSS L1 Trainee | My Work->My Cases->Create Case       | EIM: Create Case           |
      | TSS L1 Trainee | Group Work->All Alerts               | EIM: Search Alerts         |
      | TSS L1 Trainee | Group Work->All Cases                | EIM: Search All Cases      |
      | TSS L1 Trainee | Group Work->Transaction Worklist     | EIM: Transaction Worklist  |
      | TSS L1 Trainee | Group Work->All Screening Batches    | EIM: All Screening Batches |
      | TSS L1 Trainee | Group Work->All Cases                | EIM: Search All Cases      |

    @EBE000320-1652
    @SEPAL1Trainee
    Examples:
      | User                    | Page                                 | Title                      |
      | TSS L1 Trainee DK group | Change Password                      | Change Password            |
      | TSS L1 Trainee DK group | My Work->Home                        | EIM                        |
      | TSS L1 Trainee DK group | My Work->My Alerts->My Active Alerts | EIM: My Alerts             |
      | TSS L1 Trainee DK group | My Work->Get Next TF Alert           |                            |
      | TSS L1 Trainee DK group | My Work->My Cases->My Active Cases   | EIM: My Cases              |
      | TSS L1 Trainee DK group | My Work->My Cases->Create Case       | EIM: Create Case           |
      | TSS L1 Trainee DK group | Group Work->All Alerts               | EIM: Search Alerts         |
      | TSS L1 Trainee DK group | Group Work->All Cases                | EIM: Search All Cases      |
      | TSS L1 Trainee DK group | Group Work->Transaction Worklist     | EIM: Transaction Worklist  |
      | TSS L1 Trainee DK group | Group Work->All Screening Batches    | EIM: All Screening Batches |
      | TSS L1 Trainee DK group | Group Work->All Cases                | EIM: Search All Cases      |

    @EBE000320-1630
    @SEPAL1Supervisor
    Examples:
      | User              | Page                                                    | Title                                         |
      | TSS L1 Supervisor | Change Password                                         | Change Password                               |
      | TSS L1 Supervisor | My Work->Home                                           | EIM                                           |
      | TSS L1 Supervisor | Group Work->All Alerts                                  | EIM: Search Alerts                            |
      | TSS L1 Supervisor | Group Work->Transaction Worklist                        | EIM: Transaction Worklist                     |
      | TSS L1 Supervisor | Group Work->All Screening Batches                       | EIM: All Screening Batches                    |
      | TSS L1 Supervisor | Dashboards->Transaction Filtering MIS                   | EIM: MIS Report: Transaction Filtering        |
      | TSS L1 Supervisor | Dashboards->Transaction Filtering MIS Alerts            | EIM: MIS Alerts Report: Transaction Filtering |
      | TSS L1 Supervisor | Command And Control->Configuration                      | Command And Control                           |
      | TSS L1 Supervisor | Command And Control->Export Configuration               | Command And Control                           |
      | TSS L1 Supervisor | Command And Control->Import Configuration               | Import Configuration                          |
      | TSS L1 Supervisor | Command And Control->Report Builder                     | Report Builder                                |
      | TSS L1 Supervisor | Command And Control->Metric Jobs                        | Metric Populator Jobs                         |
      | TSS L1 Supervisor | Administration->Queuing and Routing->Manage Queues      | Manage Queues                                 |
      | TSS L1 Supervisor | Administration->Queuing and Routing->Manage Subscribers | Manage Subscribers                            |
      | TSS L1 Supervisor | Administration->Auditing->Audit Log Search              | Audit Log Search                              |
      | TSS L1 Supervisor | Administration->Operations->Lock Manager                | Lock Manager                                  |

    @EBE000320-1652
    @SEPAL1Supervisor
    Examples:
      | User                       | Page                                                    | Title                                         |
      | TSS L1 Supervisor DK group | Change Password                                         | Change Password                               |
      | TSS L1 Supervisor DK group | My Work->Home                                           | EIM                                           |
      | TSS L1 Supervisor DK group | Group Work->All Alerts                                  | EIM: Search Alerts                            |
      | TSS L1 Supervisor DK group | Group Work->Transaction Worklist                        | EIM: Transaction Worklist                     |
      | TSS L1 Supervisor DK group | Group Work->All Screening Batches                       | EIM: All Screening Batches                    |
      | TSS L1 Supervisor DK group | Dashboards->Transaction Filtering MIS                   | EIM: MIS Report: Transaction Filtering        |
      | TSS L1 Supervisor DK group | Dashboards->Transaction Filtering MIS Alerts            | EIM: MIS Alerts Report: Transaction Filtering |
      | TSS L1 Supervisor DK group | Command And Control->Configuration                      | Command And Control                           |
      | TSS L1 Supervisor DK group | Command And Control->Export Configuration               | Command And Control                           |
      | TSS L1 Supervisor DK group | Command And Control->Import Configuration               | Import Configuration                          |
      | TSS L1 Supervisor DK group | Command And Control->Report Builder                     | Report Builder                                |
      | TSS L1 Supervisor DK group | Command And Control->Metric Jobs                        | Metric Populator Jobs                         |
      | TSS L1 Supervisor DK group | Administration->Queuing and Routing->Manage Queues      | Manage Queues                                 |
      | TSS L1 Supervisor DK group | Administration->Queuing and Routing->Manage Subscribers | Manage Subscribers                            |
      | TSS L1 Supervisor DK group | Administration->Auditing->Audit Log Search              | Audit Log Search                              |
      | TSS L1 Supervisor DK group | Administration->Operations->Lock Manager                | Lock Manager                                  |

    @EBE000320-1630
    @SEPAL2Investigator
    Examples:
      | User                | Page                                     | Title                      |
      | TSS L2 Investigator | Change Password                          | Change Password            |
      | TSS L2 Investigator | My Work->Home                            | EIM                        |
      | TSS L2 Investigator | My Work->My Alerts->My Active Alerts     | EIM: My Alerts             |
      | TSS L2 Investigator | My Work->Get Next TF Alert               |                            |
      | TSS L2 Investigator | My Work->My Cases->My Active Cases       | EIM: My Cases              |
      | TSS L2 Investigator | My Work->My Cases->Create Case           | EIM: Create Case           |
      | TSS L2 Investigator | Group Work->All Alerts                   | EIM: Search Alerts         |
      | TSS L2 Investigator | Group Work->All Cases                    | EIM: Search All Cases      |
      | TSS L2 Investigator | Group Work->Transaction Worklist         | EIM: Transaction Worklist  |
      | TSS L2 Investigator | Group Work->All Screening Batches        | EIM: All Screening Batches |
      | TSS L2 Investigator | Group Work->All Cases                    | EIM: Search All Cases      |
      | TSS L2 Investigator | My Work->My Tasks->Daily View            | EIM: My Tasks              |
      | TSS L2 Investigator | My Work->My Tasks->Weekly View           | EIM: My Tasks              |
      | TSS L2 Investigator | My Work->My Tasks->Overdue               | EIM: My Tasks              |
      | TSS L2 Investigator | My Work->My Notifications->Inbox         | EIM: Notifications         |
      | TSS L2 Investigator | My Work->My Notifications->Sent Items    | EIM: Notifications         |
      | TSS L2 Investigator | My Work->My Notifications->Deleted Items | EIM: Notifications         |

    @EBE000320-1652
    @SEPAL2Investigator
    Examples:
      | User                         | Page                                      | Title                      |
      | TSS L2 Investigator DK group | Change Password                           | Change Password            |
      | TSS L2 Investigator DK group | My Work->Home                             | EIM                        |
      | TSS L2 Investigator DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | TSS L2 Investigator DK group | My Work->Get Next TF Alert                |                            |
      | TSS L2 Investigator DK group | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | TSS L2 Investigator DK group | My Work->My Cases->Create Case            | EIM: Create Case           |
      | TSS L2 Investigator DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | TSS L2 Investigator DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L2 Investigator DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | TSS L2 Investigator DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | TSS L2 Investigator DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L2 Investigator DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | TSS L2 Investigator DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | TSS L2 Investigator DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | TSS L2 Investigator DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | TSS L2 Investigator DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | TSS L2 Investigator DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | TSS L2 Investigator DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | TSS L2 Investigator DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL2Trainee
    Examples:
      | User           | Page                                      | Title                      |
      | TSS L2 Trainee | Change Password                           | Change Password            |
      | TSS L2 Trainee | My Work->Home                             |                            |
      | TSS L2 Trainee | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | TSS L2 Trainee | My Work->Get Next TF Alert                |                            |
      | TSS L2 Trainee | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | TSS L2 Trainee | My Work->My Cases->Create Case            | EIM: Create Case           |
      | TSS L2 Trainee | Group Work->All Alerts                    | EIM: Search Alerts         |
      | TSS L2 Trainee | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L2 Trainee | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | TSS L2 Trainee | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | TSS L2 Trainee | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L2 Trainee | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | TSS L2 Trainee | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | TSS L2 Trainee | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | TSS L2 Trainee | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | TSS L2 Trainee | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | TSS L2 Trainee | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | TSS L2 Trainee | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | TSS L2 Trainee | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1652
    @SEPAL2Trainee
    Examples:
      | User                    | Page                                      | Title                      |
      | TSS L2 Trainee DK group | Change Password                           | Change Password            |
      | TSS L2 Trainee DK group | My Work->Home                             | EIM                        |
      | TSS L2 Trainee DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | TSS L2 Trainee DK group | My Work->Get Next TF Alert                |                            |
      | TSS L2 Trainee DK group | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | TSS L2 Trainee DK group | My Work->My Cases->Create Case            | EIM: Create Case           |
      | TSS L2 Trainee DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | TSS L2 Trainee DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L2 Trainee DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | TSS L2 Trainee DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | TSS L2 Trainee DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L2 Trainee DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | TSS L2 Trainee DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | TSS L2 Trainee DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | TSS L2 Trainee DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | TSS L2 Trainee DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | TSS L2 Trainee DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | TSS L2 Trainee DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | TSS L2 Trainee DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL2Supervisor
    Examples:
      | User              | Page                                                    | Title                                         |
      | TSS L2 Supervisor | Change Password                                         | Change Password                               |
      | TSS L2 Supervisor | My Work->Home                                           | EIM                                           |
      | TSS L2 Supervisor | Group Work->All Alerts                                  | EIM: Search Alerts                            |
      | TSS L2 Supervisor | Group Work->Transaction Worklist                        | EIM: Transaction Worklist                     |
      | TSS L2 Supervisor | Group Work->All Screening Batches                       | EIM: All Screening Batches                    |
      | TSS L2 Supervisor | Dashboards->Transaction Filtering MIS                   | EIM: MIS Report: Transaction Filtering        |
      | TSS L2 Supervisor | Dashboards->Transaction Filtering MIS Alerts            | EIM: MIS Alerts Report: Transaction Filtering |
      | TSS L2 Supervisor | Command And Control->Configuration                      | Command And Control                           |
      | TSS L2 Supervisor | Command And Control->Export Configuration               | Command And Control                           |
      | TSS L2 Supervisor | Command And Control->Import Configuration               | Import Configuration                          |
      | TSS L2 Supervisor | Command And Control->Report Builder                     | Report Builder                                |
      | TSS L2 Supervisor | Command And Control->Metric Jobs                        | Metric Populator Jobs                         |
      | TSS L2 Supervisor | Administration->Queuing and Routing->Manage Queues      | Manage Queues                                 |
      | TSS L2 Supervisor | Administration->Queuing and Routing->Manage Subscribers | Manage Subscribers                            |
      | TSS L2 Supervisor | Administration->Auditing->Audit Log Search              | Audit Log Search                              |
      | TSS L2 Supervisor | Administration->Operations->Lock Manager                | Lock Manager                                  |
      | TSS L2 Supervisor | My Work->My Tasks->Daily View                           | EIM: My Tasks                                 |
      | TSS L2 Supervisor | My Work->My Tasks->Weekly View                          | EIM: My Tasks                                 |
      | TSS L2 Supervisor | My Work->My Tasks->Overdue                              | EIM: My Tasks                                 |
      | TSS L2 Supervisor | My Work->My Notifications->Inbox                        | EIM: Notifications                            |
      | TSS L2 Supervisor | My Work->My Notifications->Sent Items                   | EIM: Notifications                            |
      | TSS L2 Supervisor | My Work->My Notifications->Deleted Items                | EIM: Notifications                            |
      | TSS L2 Supervisor | My Work->My Delegated Tasks->Daily View                 | EIM: My Delegated Tasks                       |
      | TSS L2 Supervisor | My Work->My Delegated Tasks->Weekly View                | EIM: My Delegated Tasks                       |
      | TSS L2 Supervisor | My Work->My Delegated Tasks->Overdue                    | EIM: My Delegated Tasks                       |

    @EBE000320-1652
    @SEPAL2Supervisor
    Examples:
      | User                       | Page                                                    | Title                                         |
      | TSS L2 Supervisor DK group | Change Password                                         | Change Password                               |
      | TSS L2 Supervisor DK group | My Work->Home                                           | EIM                                           |
      | TSS L2 Supervisor DK group | Group Work->All Alerts                                  | EIM: Search Alerts                            |
      | TSS L2 Supervisor DK group | Group Work->Transaction Worklist                        | EIM: Transaction Worklist                     |
      | TSS L2 Supervisor DK group | Group Work->All Screening Batches                       | EIM: All Screening Batches                    |
      | TSS L2 Supervisor DK group | Dashboards->Transaction Filtering MIS                   | EIM: MIS Report: Transaction Filtering        |
      | TSS L2 Supervisor DK group | Dashboards->Transaction Filtering MIS Alerts            | EIM: MIS Alerts Report: Transaction Filtering |
      | TSS L2 Supervisor DK group | Command And Control->Configuration                      | Command And Control                           |
      | TSS L2 Supervisor DK group | Command And Control->Export Configuration               | Command And Control                           |
      | TSS L2 Supervisor DK group | Command And Control->Import Configuration               | Import Configuration                          |
      | TSS L2 Supervisor DK group | Command And Control->Report Builder                     | Report Builder                                |
      | TSS L2 Supervisor DK group | Command And Control->Metric Jobs                        | Metric Populator Jobs                         |
      | TSS L2 Supervisor DK group | Administration->Queuing and Routing->Manage Queues      | Manage Queues                                 |
      | TSS L2 Supervisor DK group | Administration->Queuing and Routing->Manage Subscribers | Manage Subscribers                            |
      | TSS L2 Supervisor DK group | Administration->Auditing->Audit Log Search              | Audit Log Search                              |
      | TSS L2 Supervisor DK group | Administration->Operations->Lock Manager                | Lock Manager                                  |
      | TSS L2 Supervisor DK group | My Work->My Tasks->Daily View                           | EIM: My Tasks                                 |
      | TSS L2 Supervisor DK group | My Work->My Tasks->Weekly View                          | EIM: My Tasks                                 |
      | TSS L2 Supervisor DK group | My Work->My Tasks->Overdue                              | EIM: My Tasks                                 |
      | TSS L2 Supervisor DK group | My Work->My Notifications->Inbox                        | EIM: Notifications                            |
      | TSS L2 Supervisor DK group | My Work->My Notifications->Sent Items                   | EIM: Notifications                            |
      | TSS L2 Supervisor DK group | My Work->My Notifications->Deleted Items                | EIM: Notifications                            |
      | TSS L2 Supervisor DK group | My Work->My Delegated Tasks->Daily View                 | EIM: My Delegated Tasks                       |
      | TSS L2 Supervisor DK group | My Work->My Delegated Tasks->Weekly View                | EIM: My Delegated Tasks                       |
      | TSS L2 Supervisor DK group | My Work->My Delegated Tasks->Overdue                    | EIM: My Delegated Tasks                       |

    @EBE000320-1630
    @SEPAL3SanctionInvestigator
    Examples:
      | User                         | Page                                      | Title                      |
      | TSS L3 Sanction Investigator | Change Password                           | Change Password            |
      | TSS L3 Sanction Investigator | My Work->Home                             | EIM                        |
      | TSS L3 Sanction Investigator | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | TSS L3 Sanction Investigator | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | TSS L3 Sanction Investigator | My Work->My Cases->Create Case            | EIM: Create Case           |
      | TSS L3 Sanction Investigator | Group Work->All Alerts                    | EIM: Search Alerts         |
      | TSS L3 Sanction Investigator | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Sanction Investigator | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | TSS L3 Sanction Investigator | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | TSS L3 Sanction Investigator | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Sanction Investigator | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | TSS L3 Sanction Investigator | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | TSS L3 Sanction Investigator | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | TSS L3 Sanction Investigator | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | TSS L3 Sanction Investigator | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | TSS L3 Sanction Investigator | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | TSS L3 Sanction Investigator | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | TSS L3 Sanction Investigator | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1652
    @SEPAL3SanctionInvestigator
    Examples:
      | User                                          | Page                                      | Title                      |
      | Sanctions Response Unit Investigator DK group | Change Password                           | Change Password            |
      | Sanctions Response Unit Investigator DK group | My Work->Home                             | EIM                        |
      | Sanctions Response Unit Investigator DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | Sanctions Response Unit Investigator DK group | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | Sanctions Response Unit Investigator DK group | My Work->My Cases->Create Case            | EIM: Create Case           |
      | Sanctions Response Unit Investigator DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | Sanctions Response Unit Investigator DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | Sanctions Response Unit Investigator DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | Sanctions Response Unit Investigator DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | Sanctions Response Unit Investigator DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | Sanctions Response Unit Investigator DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | Sanctions Response Unit Investigator DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | Sanctions Response Unit Investigator DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | Sanctions Response Unit Investigator DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | Sanctions Response Unit Investigator DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | Sanctions Response Unit Investigator DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | Sanctions Response Unit Investigator DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | Sanctions Response Unit Investigator DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |


    @EBE000320-1652
    @SEPAL3FraudInvestigator
    Examples:
      | User                                      | Page                                      | Title                      |
      | Fraud Response Unit Investigator DK group | Change Password                           | Change Password            |
      | Fraud Response Unit Investigator DK group | My Work->Home                             | EIM                        |
      | Fraud Response Unit Investigator DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | Fraud Response Unit Investigator DK group | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | Fraud Response Unit Investigator DK group | My Work->My Cases->Create Case            | EIM: Create Case           |
      | Fraud Response Unit Investigator DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | Fraud Response Unit Investigator DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | Fraud Response Unit Investigator DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | Fraud Response Unit Investigator DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | Fraud Response Unit Investigator DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | Fraud Response Unit Investigator DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | Fraud Response Unit Investigator DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | Fraud Response Unit Investigator DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | Fraud Response Unit Investigator DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | Fraud Response Unit Investigator DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | Fraud Response Unit Investigator DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | Fraud Response Unit Investigator DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | Fraud Response Unit Investigator DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL3FraudInvestigator
    Examples:
      | User                      | Page                                      | Title                      |
      | TSS L3 Fraud Investigator | Change Password                           | Change Password            |
      | TSS L3 Fraud Investigator | My Work->Home                             | EIM                        |
      | TSS L3 Fraud Investigator | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | TSS L3 Fraud Investigator | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | TSS L3 Fraud Investigator | My Work->My Cases->Create Case            | EIM: Create Case           |
      | TSS L3 Fraud Investigator | Group Work->All Alerts                    | EIM: Search Alerts         |
      | TSS L3 Fraud Investigator | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Fraud Investigator | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | TSS L3 Fraud Investigator | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | TSS L3 Fraud Investigator | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Fraud Investigator | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | TSS L3 Fraud Investigator | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | TSS L3 Fraud Investigator | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | TSS L3 Fraud Investigator | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | TSS L3 Fraud Investigator | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | TSS L3 Fraud Investigator | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | TSS L3 Fraud Investigator | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | TSS L3 Fraud Investigator | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1652
    @SEPAL3FraudInvestigator
    Examples:
      | User                                      | Page                                      | Title                      |
      | Fraud Response Unit Investigator DK group | Change Password                           | Change Password            |
      | Fraud Response Unit Investigator DK group | My Work->Home                             | EIM                        |
      | Fraud Response Unit Investigator DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | Fraud Response Unit Investigator DK group | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | Fraud Response Unit Investigator DK group | My Work->My Cases->Create Case            | EIM: Create Case           |
      | Fraud Response Unit Investigator DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | Fraud Response Unit Investigator DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | Fraud Response Unit Investigator DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | Fraud Response Unit Investigator DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | Fraud Response Unit Investigator DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | Fraud Response Unit Investigator DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | Fraud Response Unit Investigator DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | Fraud Response Unit Investigator DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | Fraud Response Unit Investigator DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | Fraud Response Unit Investigator DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | Fraud Response Unit Investigator DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | Fraud Response Unit Investigator DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | Fraud Response Unit Investigator DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL3SanctionTrainee
    Examples:
      | User                    | Page                                      | Title                      |
      | TSS L3 Sanction Trainee | Change Password                           | Change Password            |
      | TSS L3 Sanction Trainee | My Work->Home                             | EIM                        |
      | TSS L3 Sanction Trainee | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | TSS L3 Sanction Trainee | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | TSS L3 Sanction Trainee | My Work->My Cases->Create Case            | EIM: Create Case           |
      | TSS L3 Sanction Trainee | Group Work->All Alerts                    | EIM: Search Alerts         |
      | TSS L3 Sanction Trainee | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Sanction Trainee | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | TSS L3 Sanction Trainee | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | TSS L3 Sanction Trainee | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Sanction Trainee | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | TSS L3 Sanction Trainee | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | TSS L3 Sanction Trainee | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | TSS L3 Sanction Trainee | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | TSS L3 Sanction Trainee | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | TSS L3 Sanction Trainee | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | TSS L3 Sanction Trainee | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | TSS L3 Sanction Trainee | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1652
    @SEPAL3SanctionTrainee
    Examples:
      | User                             | Page                                      | Title                      |
      | TSS L3 Sanction Trainee DK group | Change Password                           | Change Password            |
      | TSS L3 Sanction Trainee DK group | My Work->Home                             | EIM                        |
      | TSS L3 Sanction Trainee DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | TSS L3 Sanction Trainee DK group | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | TSS L3 Sanction Trainee DK group | My Work->My Cases->Create Case            | EIM: Create Case           |
      | TSS L3 Sanction Trainee DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | TSS L3 Sanction Trainee DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Sanction Trainee DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | TSS L3 Sanction Trainee DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | TSS L3 Sanction Trainee DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Sanction Trainee DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | TSS L3 Sanction Trainee DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | TSS L3 Sanction Trainee DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | TSS L3 Sanction Trainee DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | TSS L3 Sanction Trainee DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | TSS L3 Sanction Trainee DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | TSS L3 Sanction Trainee DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | TSS L3 Sanction Trainee DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL3FraudTrainee
    Examples:
      | User                 | Page                                      | Title                      |
      | TSS L3 Fraud Trainee | Change Password                           | Change Password            |
      | TSS L3 Fraud Trainee | My Work->Home                             | EIM                        |
      | TSS L3 Fraud Trainee | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | TSS L3 Fraud Trainee | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | TSS L3 Fraud Trainee | My Work->My Cases->Create Case            | EIM: Create Case           |
      | TSS L3 Fraud Trainee | Group Work->All Alerts                    | EIM: Search Alerts         |
      | TSS L3 Fraud Trainee | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Fraud Trainee | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | TSS L3 Fraud Trainee | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | TSS L3 Fraud Trainee | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Fraud Trainee | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | TSS L3 Fraud Trainee | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | TSS L3 Fraud Trainee | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | TSS L3 Fraud Trainee | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | TSS L3 Fraud Trainee | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | TSS L3 Fraud Trainee | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | TSS L3 Fraud Trainee | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | TSS L3 Fraud Trainee | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1652
    @SEPAL3FraudTrainee
    Examples:
      | User                          | Page                                      | Title                      |
      | TSS L3 Fraud Trainee DK group | Change Password                           | Change Password            |
      | TSS L3 Fraud Trainee DK group | My Work->Home                             | EIM                        |
      | TSS L3 Fraud Trainee DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | TSS L3 Fraud Trainee DK group | My Work->My Cases->My Active Cases        | EIM: My Cases              |
      | TSS L3 Fraud Trainee DK group | My Work->My Cases->Create Case            | EIM: Create Case           |
      | TSS L3 Fraud Trainee DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | TSS L3 Fraud Trainee DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Fraud Trainee DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | TSS L3 Fraud Trainee DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | TSS L3 Fraud Trainee DK group | Group Work->All Cases                     | EIM: Search All Cases      |
      | TSS L3 Fraud Trainee DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | TSS L3 Fraud Trainee DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | TSS L3 Fraud Trainee DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | TSS L3 Fraud Trainee DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | TSS L3 Fraud Trainee DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | TSS L3 Fraud Trainee DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | TSS L3 Fraud Trainee DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | TSS L3 Fraud Trainee DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL3Supervisor
    Examples:
      | User              | Page                                         | Title                                         |
      | TSS L3 Supervisor | Change Password                              | Change Password                               |
      | TSS L3 Supervisor | My Work->Home                                | EIM                                           |
      | TSS L3 Supervisor | Group Work->All Alerts                       | EIM: Search Alerts                            |
      | TSS L3 Supervisor | Group Work->Transaction Worklist             | EIM: Transaction Worklist                     |
      | TSS L3 Supervisor | Group Work->All Screening Batches            | EIM: All Screening Batches                    |
      | TSS L3 Supervisor | Dashboards->Transaction Filtering MIS        | EIM: MIS Report: Transaction Filtering        |
      | TSS L3 Supervisor | Dashboards->Transaction Filtering MIS Alerts | EIM: MIS Alerts Report: Transaction Filtering |
      | TSS L3 Supervisor | Command And Control->Configuration           | Command And Control                           |
      | TSS L3 Supervisor | Command And Control->Export Configuration    | Command And Control                           |
      | TSS L3 Supervisor | Command And Control->Import Configuration    | Import Configuration                          |
      | TSS L3 Supervisor | Command And Control->Report Builder          | Report Builder                                |
      | TSS L3 Supervisor | Command And Control->Metric Jobs             | Metric Populator Jobs                         |
      | TSS L3 Supervisor | Administration->Auditing->Audit Log Search   | Audit Log Search                              |
      | TSS L3 Supervisor | Administration->Operations->Lock Manager     | Lock Manager                                  |
      | TSS L3 Supervisor | My Work->My Tasks->Daily View                | EIM: My Tasks                                 |
      | TSS L3 Supervisor | My Work->My Tasks->Weekly View               | EIM: My Tasks                                 |
      | TSS L3 Supervisor | My Work->My Tasks->Overdue                   | EIM: My Tasks                                 |
      | TSS L3 Supervisor | My Work->My Notifications->Inbox             | EIM: Notifications                            |
      | TSS L3 Supervisor | My Work->My Notifications->Sent Items        | EIM: Notifications                            |
      | TSS L3 Supervisor | My Work->My Notifications->Deleted Items     | EIM: Notifications                            |
      | TSS L3 Supervisor | My Work->My Delegated Tasks->Daily View      | EIM: My Delegated Tasks                       |
      | TSS L3 Supervisor | My Work->My Delegated Tasks->Weekly View     | EIM: My Delegated Tasks                       |
      | TSS L3 Supervisor | My Work->My Delegated Tasks->Overdue         | EIM: My Delegated Tasks                       |

    @EBE000320-1652
    @SEPAL3Supervisor
    Examples:
      | User                       | Page                                         | Title                                         |
      | TSS L3 Supervisor DK group | Change Password                              | Change Password                               |
      | TSS L3 Supervisor DK group | My Work->Home                                | EIM                                           |
      | TSS L3 Supervisor DK group | Group Work->All Alerts                       | EIM: Search Alerts                            |
      | TSS L3 Supervisor DK group | Group Work->Transaction Worklist             | EIM: Transaction Worklist                     |
      | TSS L3 Supervisor DK group | Group Work->All Screening Batches            | EIM: All Screening Batches                    |
      | TSS L3 Supervisor DK group | Dashboards->Transaction Filtering MIS        | EIM: MIS Report: Transaction Filtering        |
      | TSS L3 Supervisor DK group | Dashboards->Transaction Filtering MIS Alerts | EIM: MIS Alerts Report: Transaction Filtering |
      | TSS L3 Supervisor DK group | Command And Control->Configuration           | Command And Control                           |
      | TSS L3 Supervisor DK group | Command And Control->Export Configuration    | Command And Control                           |
      | TSS L3 Supervisor DK group | Command And Control->Import Configuration    | Import Configuration                          |
      | TSS L3 Supervisor DK group | Command And Control->Report Builder          | Report Builder                                |
      | TSS L3 Supervisor DK group | Command And Control->Metric Jobs             | Metric Populator Jobs                         |
      | TSS L3 Supervisor DK group | Administration->Auditing->Audit Log Search   | Audit Log Search                              |
      | TSS L3 Supervisor DK group | Administration->Operations->Lock Manager     | Lock Manager                                  |
      | TSS L3 Supervisor DK group | My Work->My Tasks->Daily View                | EIM: My Tasks                                 |
      | TSS L3 Supervisor DK group | My Work->My Tasks->Weekly View               | EIM: My Tasks                                 |
      | TSS L3 Supervisor DK group | My Work->My Tasks->Overdue                   | EIM: My Tasks                                 |
      | TSS L3 Supervisor DK group | My Work->My Notifications->Inbox             | EIM: Notifications                            |
      | TSS L3 Supervisor DK group | My Work->My Notifications->Sent Items        | EIM: Notifications                            |
      | TSS L3 Supervisor DK group | My Work->My Notifications->Deleted Items     | EIM: Notifications                            |
      | TSS L3 Supervisor DK group | My Work->My Delegated Tasks->Daily View      | EIM: My Delegated Tasks                       |
      | TSS L3 Supervisor DK group | My Work->My Delegated Tasks->Weekly View     | EIM: My Delegated Tasks                       |
      | TSS L3 Supervisor DK group | My Work->My Delegated Tasks->Overdue         | EIM: My Delegated Tasks                       |

    @EBE000320-1630
    @EBE000320-2389Regression
    @WLMManualScreening
    Examples:
      | User                 | Page                             | Title           |
      | WLM Manual Screening | Change Password                  | Change Password |
      | WLM Manual Screening | Watchlist Manager->Ad hoc Lookup | Ad hoc Lookup   |

    @EBE000320-1630
    @EBE000320-2389Regression
    @WatchlistAdministrator
    Examples:
      | User                    | Page                                                    | Title                  |
      | Watchlist Administrator | Change Password                                         | Change Password        |
      | Watchlist Administrator | Watchlist Manager->Lists->Standard Lists                | Standard List Manager  |
      | Watchlist Administrator | Watchlist Manager->Lists->DowJones PFA                  | Dow Jones List Manager |
      | Watchlist Administrator | Watchlist Manager->Administration->View Coverage Report | WLM Coverage Report    |
      | Watchlist Administrator | Watchlist Manager->Processing->Single Lookup            | Single Lookup          |

    @EBE000320-1630
    @EBE000320-2389Regression
    @MatchExclusionAdministrator
    Examples:
      | User                          | Page                                                                     | Title                                |
      | Match Exclusion Administrator | Change Password                                                          | Change Password                      |
      | Match Exclusion Administrator | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets              |
      | Match Exclusion Administrator | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules |
      | Match Exclusion Administrator | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules  |
      | Match Exclusion Administrator | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test              |
      | Match Exclusion Administrator | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                  |
      | Match Exclusion Administrator | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                        |
      | Match Exclusion Administrator | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                |
      | Match Exclusion Administrator | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions            |
      | Match Exclusion Administrator | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups               |
      | Match Exclusion Administrator | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration |
      | Match Exclusion Administrator | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration |
      | Match Exclusion Administrator | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker         |

    @EBE000320-1630
    @EBE000320-2389Regression
    @WLMScreeningAdministrator
    Examples:
      | User                        | Page                                                     | Title                    |
      | WLM Screening Administrator | Change Password                                          | Change Password          |
      | WLM Screening Administrator | Watchlist Manager->Administration->View Coverage Report  | WLM Coverage Report      |
      | WLM Screening Administrator | Watchlist Manager->Administration->Data Source Manager   | DataSource Manager       |
      | WLM Screening Administrator | Watchlist Manager->Administration->Data Source Checks    | Detection Check Manager  |
      | WLM Screening Administrator | Watchlist Manager->Administration->Data Labels           | Detection Manager        |
      | WLM Screening Administrator | Watchlist Manager->Administration->Export WLM config     | Export WLM Configuration |
      | WLM Screening Administrator | Watchlist Manager->Administration->Import WLM config     | Import WLM Configuration |
      | WLM Screening Administrator | Watchlist Manager->Administration->Check Reason Manager  | Check Reason Manager     |
      | WLM Screening Administrator | Watchlist Manager->Administration->WLM Metrics           | WLM Metrics              |
      | WLM Screening Administrator | Watchlist Manager->Administration->WLM Indexes Metrics   | WLM Metrics              |
      | WLM Screening Administrator | Watchlist Manager->Business Areas->Business Area Listing | Business Area Listing    |
      | WLM Screening Administrator | Watchlist Manager->Business Areas->Create Business Area  | Create Business Area     |
      | WLM Screening Administrator | Watchlist Manager->Processing->Single Lookup             | Single Lookup            |
      | WLM Screening Administrator | Watchlist Manager->Processing->Batch Processing          | Batch Processing         |
      | WLM Screening Administrator | Watchlist Manager->Processing->Business Area processing  | Business Area Processing |

    @EBE000320-1630
    @EBE000320-2389Regression
    @WLMAlertInvestigationAdministrator
    Examples:
      | User                                  | Page                                                    | Title                     |
      | WLM Alert Investigation Administrator | Change Password                                         | Change Password           |
      | WLM Alert Investigation Administrator | Watchlist Manager->Email Admin Table                    | Email Request Admin Table |
      | WLM Alert Investigation Administrator | Administration->Queuing and Routing->Manage Queues      | Manage Queues             |
      | WLM Alert Investigation Administrator | Administration->Queuing and Routing->Manage Subscribers | Manage Subscribers        |
      | WLM Alert Investigation Administrator | Administration->Queuing and Routing->Manage Expressions | Manage Expressions        |
      | WLM Alert Investigation Administrator | Application Builder->Application Parameters             | Application Parameters    |

    @EBE000320-1652
    @SEPAInternationalUnitsInvestigatorCN
    Examples:
      | User                                      | Page                                         | Title                                         |
      | International Units Investigator CN group | Change Password                              | Change Password                               |
      | International Units Investigator CN group | My Work->Home                                | EIM                                           |
      | International Units Investigator CN group | My Work->My Alerts->My Active Alerts         | EIM: My Alerts                                |
      | International Units Investigator CN group | My Work->My Cases->My Active Cases           | EIM: My Cases                                 |
      | International Units Investigator CN group | My Work->My Cases->Create Case               | EIM: Create Case                              |
      | International Units Investigator CN group | Group Work->All Alerts                       | EIM: Search Alerts                            |
      | International Units Investigator CN group | Group Work->All Cases                        | EIM: Search All Cases                         |
      | International Units Investigator CN group | Group Work->Transaction Worklist             | EIM: Transaction Worklist                     |
      | International Units Investigator CN group | Group Work->All Screening Batches            | EIM: All Screening Batches                    |
      | International Units Investigator CN group | My Work->My Tasks->Daily View                | EIM: My Tasks                                 |
      | International Units Investigator CN group | My Work->My Tasks->Weekly View               | EIM: My Tasks                                 |
      | International Units Investigator CN group | My Work->My Tasks->Overdue                   | EIM: My Tasks                                 |
      | International Units Investigator CN group | My Work->My Notifications->Inbox             | EIM: Notifications                            |
      | International Units Investigator CN group | My Work->My Notifications->Sent Items        | EIM: Notifications                            |
      | International Units Investigator CN group | My Work->My Notifications->Deleted Items     | EIM: Notifications                            |
      | International Units Investigator CN group | Back Office->Subjects->Customers             | EIM: Search Subjects                          |
      | International Units Investigator CN group | Back Office->Subjects->Associated Parties    | EIM: Search Subjects                          |
      | International Units Investigator CN group | Dashboards->Transaction Filtering MIS        | EIM: MIS Report: Transaction Filtering        |
      | International Units Investigator CN group | Dashboards->Transaction Filtering MIS Alerts | EIM: MIS Alerts Report: Transaction Filtering |
      | International Units Investigator CN group | Command And Control->Configuration           | Command And Control                           |
      | International Units Investigator CN group | Command And Control->Export Configuration    | Command And Control                           |
      | International Units Investigator CN group | Command And Control->Import Configuration    | Import Configuration                          |
      | International Units Investigator CN group | Command And Control->Report Builder          | Report Builder                                |
      | International Units Investigator CN group | Command And Control->Metric Jobs             | Metric Populator Jobs                         |
      | International Units Investigator CN group | Administration->Auditing->Audit Log Search   | Audit Log Search                              |
      | International Units Investigator CN group | Administration->Operations->Lock Manager     | Lock Manager                                  |
      | International Units Investigator CN group | My Work->My Delegated Tasks->Daily View      | EIM: My Delegated Tasks                       |
      | International Units Investigator CN group | My Work->My Delegated Tasks->Weekly View     | EIM: My Delegated Tasks                       |
      | International Units Investigator CN group | My Work->My Delegated Tasks->Overdue         | EIM: My Delegated Tasks                       |

    @EBE000320-1652
    @SEPAInternationalUnitsInvestigatorGB
    Examples:
      | User                                      | Page                                         | Title                                         |
      | International Units Investigator GB group | Change Password                              | Change Password                               |
      | International Units Investigator GB group | My Work->Home                                | EIM                                           |
      | International Units Investigator GB group | My Work->My Alerts->My Active Alerts         | EIM: My Alerts                                |
      | International Units Investigator GB group | My Work->My Cases->My Active Cases           | EIM: My Cases                                 |
      | International Units Investigator GB group | My Work->My Cases->Create Case               | EIM: Create Case                              |
      | International Units Investigator GB group | Group Work->All Alerts                       | EIM: Search Alerts                            |
      | International Units Investigator GB group | Group Work->All Cases                        | EIM: Search All Cases                         |
      | International Units Investigator GB group | Group Work->Transaction Worklist             | EIM: Transaction Worklist                     |
      | International Units Investigator GB group | Group Work->All Screening Batches            | EIM: All Screening Batches                    |
      | International Units Investigator GB group | My Work->My Tasks->Daily View                | EIM: My Tasks                                 |
      | International Units Investigator GB group | My Work->My Tasks->Weekly View               | EIM: My Tasks                                 |
      | International Units Investigator GB group | My Work->My Tasks->Overdue                   | EIM: My Tasks                                 |
      | International Units Investigator GB group | My Work->My Notifications->Inbox             | EIM: Notifications                            |
      | International Units Investigator GB group | My Work->My Notifications->Sent Items        | EIM: Notifications                            |
      | International Units Investigator GB group | My Work->My Notifications->Deleted Items     | EIM: Notifications                            |
      | International Units Investigator GB group | Back Office->Subjects->Customers             | EIM: Search Subjects                          |
      | International Units Investigator GB group | Back Office->Subjects->Associated Parties    | EIM: Search Subjects                          |
      | International Units Investigator GB group | Dashboards->Transaction Filtering MIS        | EIM: MIS Report: Transaction Filtering        |
      | International Units Investigator GB group | Dashboards->Transaction Filtering MIS Alerts | EIM: MIS Alerts Report: Transaction Filtering |
      | International Units Investigator GB group | Command And Control->Configuration           | Command And Control                           |
      | International Units Investigator GB group | Command And Control->Export Configuration    | Command And Control                           |
      | International Units Investigator GB group | Command And Control->Import Configuration    | Import Configuration                          |
      | International Units Investigator GB group | Command And Control->Report Builder          | Report Builder                                |
      | International Units Investigator GB group | Command And Control->Metric Jobs             | Metric Populator Jobs                         |
      | International Units Investigator GB group | Administration->Auditing->Audit Log Search   | Audit Log Search                              |
      | International Units Investigator GB group | Administration->Operations->Lock Manager     | Lock Manager                                  |
      | International Units Investigator GB group | My Work->My Delegated Tasks->Daily View      | EIM: My Delegated Tasks                       |
      | International Units Investigator GB group | My Work->My Delegated Tasks->Weekly View     | EIM: My Delegated Tasks                       |
      | International Units Investigator GB group | My Work->My Delegated Tasks->Overdue         | EIM: My Delegated Tasks                       |

    @EBE000320-2288
    @CplRequestor
    Examples:
      | User          | Page                                  | Title                 |
      | CPL Requestor | Watchlist Manager->CPL Requests       | CPL Requests          |
      | CPL Requestor | Watchlist Manager->Add Payment to CPL | Request Adding to CPL |
      | CPL Requestor | Group Work->All Alerts                | EIM: Search Alerts    |
    @EBE000320-2288
    @CplAdministrator
    Examples:
      | User              | Page                                  | Title                 |
      | CPL Administrator | Watchlist Manager->CPL Requests       | CPL Requests          |
      | CPL Administrator | Watchlist Manager->Add Payment to CPL | Request Adding to CPL |

    @EBE000320-3537
    Examples:
      | User                       | Page                                      | Title                |
      | AML Investigator Role      | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | AML Investigator Role      | Back Office->Subjects->Associated Parties | EIM: Search Subjects |
      | AML Supervisor Role        | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | AML Supervisor Role        | Back Office->Subjects->Associated Parties | EIM: Search Subjects |
      | AML Quality Assurance Role | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | AML Quality Assurance Role | Back Office->Subjects->Associated Parties | EIM: Search Subjects |
      | AML Read-Only Role         | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | AML Read-Only Role         | Back Office->Subjects->Associated Parties | EIM: Search Subjects |
      | Group CRO Role             | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | Group CRO Role             | Back Office->Subjects->Associated Parties | EIM: Search Subjects |

    @EBE000320-3488
    Examples:
      | User                               | Page                                      | Title                |
      | AML Investigator Nordea Bank Group | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | AML Investigator Nordea Bank Group | Back Office->Subjects->Associated Parties | EIM: Search Subjects |

    @EBE000320-3478
    Examples:
      | User                  | Page                                      | Title                |
      | AML Supervisors Group | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | AML Supervisors Group | Back Office->Subjects->Associated Parties | EIM: Search Subjects |

    @EBE000320-3411
    Examples:
      | User                   | Page                                      | Title                |
      | MLRO Nordea Bank Group | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | MLRO Nordea Bank Group | Back Office->Subjects->Associated Parties | EIM: Search Subjects |

  @ignore
    @7-3
    @OpenJDK
    @Positive
    @Functional
    @P2
  Scenario Outline: 7-3 Open <Page> item from menu and verify that its footer is displayed correctly
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the footer of the page contains: "<Footer>"
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User Role                         | Page                                         | Footer                                    |
      | AML Quality Assurance             | Home Page                                    | NRK-HOM                                   |
      | AML Quality Assurance             | My Work->Home                                | NRK-HOM                                   |
      | AML Quality Assurance             | My Work->My Notifications->Inbox             | EIM_Notification_MyNotifications          |
      | AML Quality Assurance             | My Work->My Notifications->Sent Items        | EIM_Notification_SentNotifications        |
      | AML Quality Assurance             | My Work->My Notifications->Deleted Items     | EIM_Notification_Deleted                  |

      | AML Read-Only                     | Home Page                                    | NRK-HOM                                   |
      | AML Read-Only                     | My Work->Home                                | NRK-HOM                                   |
      | AML Read-Only                     | My Work->My Delegated Tasks->Daily View      | EIM_Task_DelegatedDailyView               |
      | AML Read-Only                     | My Work->My Delegated Tasks->Weekly View     | EIM_Task_WeeklyDelegatedTasksShowSelected |
      | AML Read-Only                     | My Work->My Delegated Tasks->Overdue         | EIM_Task_Delegated_OverdueMain            |
      | AML Read-Only                     | My Work->My Notifications->Inbox             | EIM_Notification_MyNotifications          |
      | AML Read-Only                     | My Work->My Notifications->Sent Items        | EIM_Notification_SentNotifications        |
      | AML Read-Only                     | My Work->My Notifications->Deleted Items     | EIM_Notification_Deleted                  |

      | AML Supervisor                    | Home Page                                    | NRK-HOM                                   |
      | AML Supervisor                    | My Work->Home                                | NRK-HOM                                   |
      | AML Supervisor                    | My Work->My Delegated Tasks->Daily View      | EIM_Task_DelegatedDailyView               |
      | AML Supervisor                    | My Work->My Delegated Tasks->Weekly View     | EIM_Task_WeeklyDelegatedTasksShowSelected |
      | AML Supervisor                    | My Work->My Delegated Tasks->Overdue         | EIM_Task_Delegated_OverdueMain            |
      | AML Supervisor                    | My Work->My Notifications->Inbox             | EIM_Notification_MyNotifications          |
      | AML Supervisor                    | My Work->My Notifications->Sent Items        | EIM_Notification_SentNotifications        |
      | AML Supervisor                    | My Work->My Notifications->Deleted Items     | EIM_Notification_Deleted                  |

      | AML Investigator                  | Home Page                                    | NRK-HOM                                   |
      | AML Investigator                  | My Work->Home                                | NRK-HOM                                   |
      | AML Investigator                  | My Work->My Notifications->Inbox             | EIM_Notification_MyNotifications          |
      | AML Investigator                  | My Work->My Notifications->Sent Items        | EIM_Notification_SentNotifications        |
      | AML Investigator                  | My Work->My Notifications->Deleted Items     | EIM_Notification_Deleted                  |

      | Group CRO                         | Home Page                                    | NRK-HOM                                   |
      | Group CRO                         | My Work->Home                                | NRK-HOM                                   |
      | Group CRO                         | My Work->My Delegated Tasks->Daily View      | EIM_Task_DelegatedDailyView               |
      | Group CRO                         | My Work->My Delegated Tasks->Weekly View     | EIM_Task_WeeklyDelegatedTasksShowSelected |
      | Group CRO                         | My Work->My Delegated Tasks->Overdue         | EIM_Task_Delegated_OverdueMain            |
      | Group CRO                         | My Work->My Notifications->Inbox             | EIM_Notification_MyNotifications          |
      | Group CRO                         | My Work->My Notifications->Sent Items        | EIM_Notification_SentNotifications        |
      | Group CRO                         | My Work->My Notifications->Deleted Items     | EIM_Notification_Deleted                  |

      | Command and Control Administrator | Command And Control->Configuration           | sys_cc_channel_list_screen                |
      | Command and Control Administrator | Command And Control->Export Configuration    | sys_cc_export_screen                      |
      | Command and Control Administrator | Command And Control->Import Configuration    | CNC-CFG-IMP                               |
      | Command and Control Administrator | Command And Control->Reload Configuration    |                                           |
      | Command and Control Administrator | Command And Control->Report Builder          | sys_cc_report_builder_screen              |

      | Scenario Manager Lists - Denmark  | Scenario Manager->Scenario Manager Lists     | sys_sm_screen_shared_list_management      |

      | Nordea Local Administrator        | Watchlist Manager->Processing->Single Lookup | sys_wlm_screen_SingleLookup               |

  @ignore
    @7-4
    @OpenJDK
    @Positive
    @Functional
    @P2
  Scenario Outline: 7-4 Open <Page> item from menu and verify that <Tab> tab is visible
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the page contains "<Tab>" tab
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User Role             | Page                                      | Tab                           |
      | Group CRO             | My Work->My Disclosures->Pending          | My Pending Disclosures        |
      | Group CRO             | My Work->My Disclosures->Previous         | My Previous Disclosures       |
      | Group CRO             | Back Office->Subjects->Counterparties     | Search for Counterparties     |

      | AML Supervisor        | My Work->My Disclosures->Pending          | My Pending Disclosure         |
      | AML Supervisor        | My Work->My Disclosures->Previous         | My Previous Disclosures       |
      | AML Supervisor        | Back Office->Subjects->Customers          | Search for Customers          |
      | AML Supervisor        | Back Office->Subjects->Associated Parties | Search for Associated Parties |
      | AML Supervisor        | Back Office->Subjects->Counterparties     | Search for Counterparties     |

      | AML Read-Only         | My Work->My Disclosures->Previous         | My Previous Disclosures       |
      | AML Read-Only         | My Work->My Disclosures->Pending          | My Pending Disclosure         |
      | AML Read-Only         | Back Office->Subjects->Customers          | Search for Customers          |
      | AML Read-Only         | Back Office->Subjects->Associated Parties | Search for Associated Parties |
      | AML Read-Only         | Back Office->Subjects->Counterparties     | Search for Counterparties     |

      | AML Quality Assurance | Back Office->Subjects->Customers          | Search for Customers          |
      | AML Quality Assurance | Back Office->Subjects->Associated Parties | Search for Associated Parties |
      | AML Quality Assurance | Back Office->Subjects->Counterparties     | Search for Counterparties     |

      | AML Investigator      | Back Office->Subjects->Customers          | Search for Customers          |
      | AML Investigator      | Back Office->Subjects->Associated Parties | Search for Associated Parties |
      | AML Investigator      | Back Office->Subjects->Counterparties     | Search for Counterparties     |

    @EBE000320-3537
    Examples:
      | User Role                  | Page                  | Tab                           |
      | AML Investigator Role      | Back Office->Subjects | Search for Customers          |
      | AML Investigator Role      | Back Office->Subjects | Search for Associated Parties |
      | AML Supervisor Role        | Back Office->Subjects | Search for Customers          |
      | AML Supervisor Role        | Back Office->Subjects | Search for Associated Parties |
      | AML Quality Assurance Role | Back Office->Subjects | Search for Customers          |
      | AML Quality Assurance Role | Back Office->Subjects | Search for Associated Parties |
      | AML Read-Only Role         | Back Office->Subjects | Search for Customers          |
      | AML Read-Only Role         | Back Office->Subjects | Search for Associated Parties |
      | Group CRO Role             | Back Office->Subjects | Search for Customers          |
      | Group CRO Role             | Back Office->Subjects | Search for Associated Parties |

    @EBE000320-3488
    Examples:
      | User Role                          | Page                  | Tab                           |
      | AML Investigator Nordea Bank Group | Back Office->Subjects | Search for Customers          |
      | AML Investigator Nordea Bank Group | Back Office->Subjects | Search for Associated Parties |

    @EBE000320-3478
    Examples:
      | User Role             | Page                  | Tab                           |
      | AML Supervisors Group | Back Office->Subjects | Search for Customers          |
      | AML Supervisors Group | Back Office->Subjects | Search for Associated Parties |

    @EBE000320-3411
    Examples:
      | User Role              | Page                  | Tab                           |
      | MLRO Nordea Bank Group | Back Office->Subjects | Search for Customers          |
      | MLRO Nordea Bank Group | Back Office->Subjects | Search for Associated Parties |

  @ignore
    @7-5
    @P3
    @Negative
    @Functional
  Scenario Outline: 7-5 Open <Page> item from menu and verify that <Tab> tab is not visible
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the page does not contain "<Tab>" tab
    And I am on Main Menu
    And I log out

    @EBE000320-3537
    Examples:
      | User Role                  | Page                  | Tab                       |
      | AML Investigator Role      | Back Office->Subjects | Search for Counterparties |
      | AML Supervisor Role        | Back Office->Subjects | Search for Counterparties |
      | AML Quality Assurance Role | Back Office->Subjects | Search for Counterparties |
      | AML Read-Only Role         | Back Office->Subjects | Search for Counterparties |
      | Group CRO Role             | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3488
    Examples:
      | User Role                          | Page                  | Tab                       |
      | AML Investigator Nordea Bank Group | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3478
    Examples:
      | User Role             | Page                  | Tab                       |
      | AML Supervisors Group | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3411
    Examples:
      | User Role              | Page                  | Tab                       |
      | MLRO Nordea Bank Group | Back Office->Subjects | Search for Counterparties |