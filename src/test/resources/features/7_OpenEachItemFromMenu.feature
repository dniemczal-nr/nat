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
    @Sanity
    @Sanity7-1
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
      | My Work->My Disclosures->Pending                                          | EIM: My Disclosures                               |
      | My Work->My Disclosures->Previous                                         | EIM: My Disclosures                               |

      | Group Work->All Alerts                                                    | EIM: Search Alerts                                |
      | Group Work->Alerting Subjects                                             | EIM: Alerting Subjects                            |
      | Group Work->All Cases                                                     | EIM: Search All Cases                             |
      | Group Work->All Minor Groups                                              | EIM: Search Minor Groups                          |
      | Group Work->All Disclosures                                               | EIM: Search Disclosures                           |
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
      | Watchlist Manager->Single Lookup                                          | Single Lookup                                     |
      | Watchlist Manager->Processing->Batch Processing                           | Batch Processing                                  |
      | Watchlist Manager->Processing->Business Area processing                   | Business Area Processing                          |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                 | Match Exclusion Rules                             |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions             | Recorded Match Exclusions                         |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups                | Match Exclusion Groups                            |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration  | Export Match Exclusion Configuration              |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration  | Import Match Exclusion Configuration              |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker          | Match Exclusion Rule Checker                      |
      | Watchlist Manager->Email Admin Table                                      | Email Request Admin Table                         |

      | Scenario Manager->Scenario Manager                                        | Configurations                                    |
      | Scenario Manager->Scenario Manager Lists                                  | Top Level Configurations                          |
      | Scenario Manager->System Log                                              | System Log                                        |
      | Scenario Manager->Bulk Operations                                         | Scenario Manager - Bulk Operations                |

      | Scenario Manager - AML Suspicious Activity->Scenario Manager              | Configurations                                    |
      | Scenario Manager - AML Suspicious Activity->Shared List Management        | AML - Suspicious Activity Configurations          |
      | Scenario Manager - AML Suspicious Activity->Refresh                       | Refresh AML Configuration                         |

      | Scenario Manager - CDD->Risk Model Administration->Risk Models            | Risk Model Manager                                |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager                                |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model      | Import Risk Model                                 |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model      | Export Risk Model                                 |
      | Scenario Manager - CDD->Scenario Manager                                  | Configurations                                    |
      | Scenario Manager - CDD->Shared List Management                            | CDD - Customer Acceptance Configurations          |
      | Scenario Manager - CDD->Refresh                                           | Refresh CDD - Customer Acceptance Configuration   |
      | Scenario Manager - CDD->Rescore All                                       | CDD - Rescore All                                 |

      | Scenario Manager - Correspondent Banking->Scenario Manager                | Configurations                                    |
      | Scenario Manager - Correspondent Banking->Shared List Management          | AML - Correspondent Banking Configurations        |
      | Scenario Manager - Correspondent Banking->Refresh                         | Refresh AML - Correspondent Banking Configuration |

      | Services Manager->Services Configuration                                  | Services Manager                                  |
      | Services Manager->Import Configuration                                    | Import Configuration                              |
      | Services Manager->Export Configuration                                    | Services Manager                                  |
      | Services Manager->Send Test Message                                       | Send Real-Time Message                            |
      | Services Manager->Error Log                                               | Services Manager Error Log                        |
      | Services Manager->Operations->Monitoring Configuration                    | Operations Monitoring Details                     |
      | Services Manager->Operations->Monitoring                                  |                                                   |
      | Services Manager->Acquisition Progress                                    | Acquisition Progress                              |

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
    Examples:
      | User                                        | Page                                                             | Title                                    |
      | System Administration Role                  | Change Password                                                  | Change Password                          |
      | System Administration Role                  | Administration->Authentication->LDAP Servers                     | LDAP Servers                             |
      | System Administration Role                  | Administration->Config Management->Menu Editor                   | Menu Editor                              |
      | System Administration Role                  | Administration->Config Management->Import Configuration          | Configuration                            |
      | System Administration Role                  | Administration->Config Management->Export Configuration          | Base Platform Configuration Export       |
      | System Administration Role                  | Administration->System->Installed Modules                        | Installed Modules                        |
      | System Administration Role                  | Administration->System->System Parameters                        | System Parameters                        |
      | System Administration Role                  | Administration->System->Licencing                                | Licencing                                |
      | System Administration Role                  | Administration->Scheduler->Job Schedules                         | Job Schedules                            |

      | User Administration Role                    | Change Password                                                  | Change Password                          |
      | User Administration Role                    | Administration->Authentication->Users                            | Users                                    |
      | User Administration Role                    | Administration->Authentication->Create User                      | Create User                              |
      | User Administration Role                    | Administration->Authentication->Groups                           | Groups                                   |
      | User Administration Role                    | Administration->Authentication->Create Group                     | Create Group                             |
      | User Administration Role                    | Administration->Authentication->LDAP Servers                     | LDAP Servers                             |

      | User Administration Role                    | Administration->User Monitoring->User Trace Results              | User Trace Results                       |
      | User Administration Role                    | Administration->Authorisation->Roles                             | Roles                                    |
      | User Administration Role                    | Administration->Authorisation->Permission Editor                 | Permission Editor                        |
      | User Administration Role                    | Administration->Authorisation->Domains                           | Domains                                  |
      | User Administration Role                    | Administration->Authorisation->Organizational Units              | Organizational Units                     |
      | User Administration Role                    | Administration->Auditing->Audit Log Search                       | Audit Log Search                         |
      | User Administration Role                    | Administration->Auditing->Audit Configuration                    | Audit Configuration                      |
      | User Administration Role                    | Administration->Auditing->User Summary                           | User Summary                             |
      | User Administration Role                    | Administration->Auditing->Permission Analysis                    | Permission Analysis                      |
      | User Administration Role                    | Administration->Auditing->Role Analysis                          | Role Analysis                            |
      | User Administration Role                    | Administration->Security->Security Classifications               | Security Classification                  |
      | User Administration Role                    | Administration->Security->Authentication Control                 | Authentication Control                   |
      | User Administration Role                    | Administration->Session Management->Active Sessions              | Active Sessions                          |
      | User Administration Role                    | Administration->Session Management->Session Parameters           | Session Parameters                       |
      | User Administration Role                    | Administration->Operations->Lock Manager                         | Lock Manager                             |
      | User Administration Role                    | Administration->Operations->User Activity Traces                 | User Activity Traces                     |
      | User Administration Role                    | Administration->Operations->Tracing Parameters                   | Tracing Parameters                       |
      | User Administration Role                    | Administration->Operations->Login Notices                        | Login Notices                            |

      | Enterprise Investigation Administrator Role | Change Password                                                  | Change Password                          |
      | Enterprise Investigation Administrator Role | Administration->Session Management->Active Sessions              | Active Sessions                          |
      | Enterprise Investigation Administrator Role | Administration->Session Management->Session Parameters           | Session Parameters                       |
      | Enterprise Investigation Administrator Role | Administration->Operations->Lock Manager                         | Lock Manager                             |

      | Command and Control Report Builder Role     | Change Password                                                  | Change Password                          |
      | Command and Control Report Builder Role     | Command And Control->Report Builder                              | Report Builder                           |

      | Command and Control Administrator Role      | Change Password                                                  | Change Password                          |
      | Command and Control Administrator Role      | Command And Control->Configuration                               | Command And Control                      |
      | Command and Control Administrator Role      | Command And Control->Export Configuration                        | Command And Control                      |
      | Command and Control Administrator Role      | Command And Control->Import Configuration                        | Command And Control                      |
      | Command and Control Administrator Role      | Command And Control->MetricJobs                                  | Metric Populator Jobs                    |
      | Command and Control Administrator Role      | Command And Control->Reload Configuration                        |                                          |
      | Command and Control Administrator Role      | Command And Control->Report Builder                              | Report Builder                           |
      | Command and Control Administrator Role      | Watchlist Manager->Processing->Single Lookup                     | Single Lookup                            |

      | AML Scenario Manager Role                   | Change Password                                                  | Change Password                          |
      | AML Scenario Manager Role                   | My Work->Home                                                    |                                          |
      | AML Scenario Manager Role                   | Scenario Manager->Scenario Manager                               | Configurations                           |
      | AML Scenario Manager Role                   | Scenario Manager->Scenario Manager Lists                         | Top Level Configurations                 |
      | AML Scenario Manager Role                   | Scenario Manager->System Log                                     | System Log                               |
      | AML Scenario Manager Role                   | Scenario Manager - AML Suspicious Activity->Scenario Manager     | Configurations                           |
      | AML Scenario Manager Role                   | Scenario Manager - AML Suspicious Activity->SharedListManagement | AML - Suspicious Activity Configurations |
      | AML Scenario Manager Role                   | Scenario Manager - AML Suspicious Activity->Refresh              | Refresh AML Configuration                |

      | Scenario Manager Lists - Denmark Role       | Change Password                                                  | Change Password                          |
      | Scenario Manager Lists - Denmark Role       | Scenario Manager->Scenario Manager                               | Configurations                           |
      | Scenario Manager Lists - Denmark Role       | Scenario Manager->Scenario Manager Lists                         | Top Level Configurations                 |
      | Scenario Manager Lists - Denmark Role       | Scenario Manager->System Log                                     | System Log                               |

      | Nordea Local Administrator Role             | Change Password                                                  | Change Password                          |
      | Nordea Local Administrator Role             | Watchlist Manager->Lists->Standard Lists                         | Standard List Manager                    |
      | Nordea Local Administrator Role             | Watchlist Manager->Processing->Batch Processing                  | Batch Processing                         |
      | Nordea Local Administrator Role             | Watchlist Manager->Processing->Business Area processing          | Business Area Processing                 |
      | Nordea Local Administrator Role             | Watchlist Manager->Processing->Single Lookup                     | Single Lookup                            |

      | AML Investigator Role                       | Change Password                                                  | Change Password                          |
      | AML Investigator Role                       | My Work->My Alerts->My Active Alerts                             | EIM: My Alerts                           |
      | AML Investigator Role                       | My Work->My Alerts->Create Alert                                 | EIM: Create Alert                        |
      | AML Investigator Role                       | My Work->Get Next Alert                                          |                                          |
      | AML Investigator Role                       | My Work->My Cases->My Active Cases                               | EIM: My Cases                            |
      | AML Investigator Role                       | My Work->My Cases->Create Case                                   | EIM: Create Case                         |
      | AML Investigator Role                       | My Work->My Minor Groups->My Minor Groups                        | EIM: My Minor Groups                     |
      | AML Investigator Role                       | My Work->My Minor Groups->Create Minor Group                     | EIM: Create Minor Group                  |
      | AML Investigator Role                       | My Work->My Tasks->Daily View                                    | EIM: My Tasks                            |
      | AML Investigator Role                       | My Work->My Tasks->Weekly View                                   | EIM: My Tasks                            |
      | AML Investigator Role                       | My Work->My Tasks->Overdue                                       | EIM: My Tasks                            |
      | AML Investigator Role                       | Group Work->All Alerts                                           | EIM: Search Alerts                       |
      | AML Investigator Role                       | Group Work->All Cases                                            | EIM: Search All Cases                    |
      | AML Investigator Role                       | Group Work->All Minor Groups                                     | EIM: Search Minor Groups                 |
      | AML Investigator Role                       | Group Work->All Disclosures                                      | EIM: Search Disclosures                  |
      | AML Investigator Role                       | Group Work->All Historical AML Alerts                            | Search for Historical AML Alerts         |
      | AML Investigator Role                       | Back Office->Accounts                                            | EIM: Search Accounts                     |
      | AML Investigator Role                       | Back Office->Transactions                                        | EIM: Search Transactions                 |
      | AML Investigator Role                       | My Work->My Notifications->Inbox                                 | EIM: Notifications                       |
      | AML Investigator Role                       | My Work->My Notifications->Sent Items                            | EIM: Notifications                       |
      | AML Investigator Role                       | My Work->My Notifications->Deleted Items                         | EIM: Notifications                       |

      | AML Supervisor Role                         | Change Password                                                  | Change Password                          |
      | AML Supervisor Role                         | My Work->My Alerts->My Active Alerts                             | EIM: My Alerts                           |
      | AML Supervisor Role                         | My Work->My Cases->My Active Cases                               | EIM: My Cases                            |
      | AML Supervisor Role                         | My Work->My Minor Groups->My Minor Groups                        | EIM: My Minor Groups                     |
      | AML Supervisor Role                         | My Work->My Minor Groups->Create Minor Group                     | EIM: Create Minor Group                  |
      | AML Supervisor Role                         | My Work->My Tasks->Daily View                                    | EIM: My Tasks                            |
      | AML Supervisor Role                         | My Work->My Tasks->Weekly View                                   | EIM: My Tasks                            |
      | AML Supervisor Role                         | My Work->My Tasks->Overdue                                       | EIM: My Tasks                            |
      | AML Supervisor Role                         | Group Work->All Alerts                                           | EIM: Search Alerts                       |
      | AML Supervisor Role                         | Group Work->All Cases                                            | EIM: Search All Cases                    |
      | AML Supervisor Role                         | Group Work->All Minor Groups                                     | EIM: Search Minor Groups                 |
      | AML Supervisor Role                         | Group Work->All Disclosures                                      | EIM: Search Disclosures                  |
      | AML Supervisor Role                         | Group Work->All Historical AML Alerts                            | Search for Historical AML Alerts         |
      | AML Supervisor Role                         | Back Office->Accounts                                            | EIM: Search Accounts                     |
      | AML Supervisor Role                         | Back Office->Transactions                                        | EIM: Search Transactions                 |
      | AML Supervisor Role                         | My Work->My Delegated Tasks->Daily View                          | EIM: My Delegated Tasks                  |
      | AML Supervisor Role                         | My Work->My Delegated Tasks->Weekly View                         | EIM: My Delegated Tasks                  |
      | AML Supervisor Role                         | My Work->My Delegated Tasks->Overdue                             | EIM: My Delegated Tasks                  |
      | AML Supervisor Role                         | My Work->My Notifications->Inbox                                 | EIM: Notifications                       |
      | AML Supervisor Role                         | My Work->My Notifications->Sent Items                            | EIM: Notifications                       |
      | AML Supervisor Role                         | My Work->My Notifications->Deleted Items                         | EIM: Notifications                       |

      | AML Read-Only Role                          | Change Password                                                  | Change Password                          |
      | AML Read-Only Role                          | My Work->My Alerts->My Active Alerts                             | EIM: My Alerts                           |
      | AML Read-Only Role                          | My Work->My Cases->My Active Cases                               | EIM: My Cases                            |
      | AML Read-Only Role                          | My Work->My Minor Groups->My Minor Groups                        | EIM: My Minor Groups                     |
      | AML Read-Only Role                          | My Work->My Tasks->Daily View                                    | EIM: My Tasks                            |
      | AML Read-Only Role                          | My Work->My Tasks->Weekly View                                   | EIM: My Tasks                            |
      | AML Read-Only Role                          | My Work->My Tasks->Overdue                                       | EIM: My Tasks                            |
      | AML Read-Only Role                          | Group Work->All Alerts                                           | EIM: Search Alerts                       |
      | AML Read-Only Role                          | Group Work->All Cases                                            | EIM: Search All Cases                    |
      | AML Read-Only Role                          | Group Work->All Minor Groups                                     | EIM: Search Minor Groups                 |
      | AML Read-Only Role                          | Group Work->All Disclosures                                      | EIM: Search Disclosures                  |
      | AML Read-Only Role                          | Group Work->All Historical AML Alerts                            | Search for Historical AML Alerts         |
      | AML Read-Only Role                          | Back Office->Accounts                                            | EIM: Search Accounts                     |
      | AML Read-Only Role                          | Back Office->Transactions                                        | EIM: Search Transactions                 |
      | AML Read-Only Role                          | My Work->My Delegated Tasks->Daily View                          | EIM: My Delegated Tasks                  |
      | AML Read-Only Role                          | My Work->My Delegated Tasks->Weekly View                         | EIM: My Delegated Tasks                  |
      | AML Read-Only Role                          | My Work->My Delegated Tasks->Overdue                             | EIM: My Delegated Tasks                  |
      | AML Read-Only Role                          | My Work->My Notifications->Inbox                                 | EIM: Notifications                       |
      | AML Read-Only Role                          | My Work->My Notifications->Sent Items                            | EIM: Notifications                       |
      | AML Read-Only Role                          | My Work->My Notifications->Deleted Items                         | EIM: Notifications                       |

      | AML Scenario Manager Role                   | Change Password                                                  | Change Password                          |
      | AML Scenario Manager Role                   | Scenario Manager - AML Suspicious Activity->Scenario Manager     | Configurations                           |
      | AML Scenario Manager Role                   | Scenario Manager->System Log                                     | System Log                               |

    @EBE000320-1630
    @SEPAL1Investigator
    Examples:
      | User                 | Page                                 | Title                      |
      | L1 Investigator Role | Change Password                      | Change Password            |
      | L1 Investigator Role | My Work->Home                        | EIM                        |
      | L1 Investigator Role | My Work->My Alerts->My Active Alerts | EIM: My Alerts             |
      | L1 Investigator Role | My Work->Get Next TF Alert           |                            |
      | L1 Investigator Role | Group Work->All Alerts               | EIM: Search Alerts         |
      | L1 Investigator Role | Group Work->Transaction Worklist     | EIM: Transaction Worklist  |
      | L1 Investigator Role | Group Work->All Screening Batches    | EIM: All Screening Batches |

    @EBE000320-1652
    @SEPAL1Investigator
    Examples:
      | User                         | Page                                 | Title                      |
      | L1 TSS Investigator DK group | Change Password                      | Change Password            |
      | L1 TSS Investigator DK group | My Work->Home                        | EIM                        |
      | L1 TSS Investigator DK group | My Work->My Alerts->My Active Alerts | EIM: My Alerts             |
      | L1 TSS Investigator DK group | My Work->Get Next TF Alert           |                            |
      | L1 TSS Investigator DK group | Group Work->All Alerts               | EIM: Search Alerts         |
      | L1 TSS Investigator DK group | Group Work->Transaction Worklist     | EIM: Transaction Worklist  |
      | L1 TSS Investigator DK group | Group Work->All Screening Batches    | EIM: All Screening Batches |

    @EBE000320-1630
    @SEPAL1Trainee
    Examples:
      | User            | Page                                 | Title                      |
      | L1 Trainee Role | Change Password                      | Change Password            |
      | L1 Trainee Role | My Work->Home                        | EIM                        |
      | L1 Trainee Role | My Work->My Alerts->My Active Alerts | EIM: My Alerts             |
      | L1 Trainee Role | My Work->Get Next TF Alert           |                            |
      | L1 Trainee Role | Group Work->All Alerts               | EIM: Search Alerts         |
      | L1 Trainee Role | Group Work->Transaction Worklist     | EIM: Transaction Worklist  |
      | L1 Trainee Role | Group Work->All Screening Batches    | EIM: All Screening Batches |

    @EBE000320-1652
    @SEPAL1Trainee
    Examples:
      | User                    | Page                                 | Title                      |
      | L1 TSS Trainee DK group | Change Password                      | Change Password            |
      | L1 TSS Trainee DK group | My Work->Home                        | EIM                        |
      | L1 TSS Trainee DK group | My Work->My Alerts->My Active Alerts | EIM: My Alerts             |
      | L1 TSS Trainee DK group | My Work->Get Next TF Alert           |                            |
      | L1 TSS Trainee DK group | Group Work->All Alerts               | EIM: Search Alerts         |
      | L1 TSS Trainee DK group | Group Work->Transaction Worklist     | EIM: Transaction Worklist  |
      | L1 TSS Trainee DK group | Group Work->All Screening Batches    | EIM: All Screening Batches |

    @EBE000320-1630
    @SEPAL1Supervisor
    Examples:
      | User               | Page                                                       | Title                                         |
      | L1 Supervisor Role | Change Password                                            | Change Password                               |
      | L1 Supervisor Role | My Work->Home                                              | EIM                                           |
      | L1 Supervisor Role | Group Work->All Alerts                                     | EIM: Search Alerts                            |
      | L1 Supervisor Role | Group Work->Transaction Worklist                           | EIM: Transaction Worklist                     |
      | L1 Supervisor Role | Group Work->All Screening Batches                          | EIM: All Screening Batches                    |
      | L1 Supervisor Role | Dashboards->Transaction Filtering MIS                      | EIM: MIS Report: Transaction Filtering        |
      | L1 Supervisor Role | Dashboards->Transaction Filtering MIS Alerts               | EIM: MIS Alerts Report: Transaction Filtering |
      | L1 Supervisor Role | Command And Control->Configuration                         | Command And Control                           |
      | L1 Supervisor Role | Command And Control->Export Configuration                  | Command And Control                           |
      | L1 Supervisor Role | Command And Control->Import Configuration                  | Import Configuration                          |
      | L1 Supervisor Role | Command And Control->Report Builder                        | Report Builder                                |
      | L1 Supervisor Role | Command And Control->Metric Jobs                           | Metric Populator Jobs                         |
      | L1 Supervisor Role | Administration->Queuing and Routing->Manage Queues         | Manage Queues                                 |
      | L1 Supervisor Role | Administration->Queuing and Routing->Manage Subscribers    | Manage Subscribers                            |
      | L1 Supervisor Role | Administration->Queueing and Routing->Reload Configuration |                                               |
      | L1 Supervisor Role | Administration->Auditing->Audit Log Search                 | Audit Log Search                              |
      | L1 Supervisor Role | Administration->Operations->Lock Manager                   | Lock Manager                                  |

    @EBE000320-1652
    @SEPAL1Supervisor
    Examples:
      | User                       | Page                                                       | Title                                         |
      | L1 TSS Supervisor DK group | Change Password                                            | Change Password                               |
      | L1 TSS Supervisor DK group | My Work->Home                                              | EIM                                           |
      | L1 TSS Supervisor DK group | Group Work->All Alerts                                     | EIM: Search Alerts                            |
      | L1 TSS Supervisor DK group | Group Work->Transaction Worklist                           | EIM: Transaction Worklist                     |
      | L1 TSS Supervisor DK group | Group Work->All Screening Batches                          | EIM: All Screening Batches                    |
      | L1 TSS Supervisor DK group | Dashboards->Transaction Filtering MIS                      | EIM: MIS Report: Transaction Filtering        |
      | L1 TSS Supervisor DK group | Dashboards->Transaction Filtering MIS Alerts               | EIM: MIS Alerts Report: Transaction Filtering |
      | L1 TSS Supervisor DK group | Command And Control->Configuration                         | Command And Control                           |
      | L1 TSS Supervisor DK group | Command And Control->Export Configuration                  | Command And Control                           |
      | L1 TSS Supervisor DK group | Command And Control->Import Configuration                  | Import Configuration                          |
      | L1 TSS Supervisor DK group | Command And Control->Report Builder                        | Report Builder                                |
      | L1 TSS Supervisor DK group | Command And Control->Metric Jobs                           | Metric Populator Jobs                         |
      | L1 TSS Supervisor DK group | Administration->Queuing and Routing->Manage Queues         | Manage Queues                                 |
      | L1 TSS Supervisor DK group | Administration->Queuing and Routing->Manage Subscribers    | Manage Subscribers                            |
      | L1 TSS Supervisor DK group | Administration->Queueing and Routing->Reload Configuration |                                               |
      | L1 TSS Supervisor DK group | Administration->Auditing->Audit Log Search                 | Audit Log Search                              |
      | L1 TSS Supervisor DK group | Administration->Operations->Lock Manager                   | Lock Manager                                  |

    @EBE000320-1630
    @SEPAL2Investigator
    Examples:
      | User                 | Page                                      | Title                      |
      | L2 Investigator Role | Change Password                           | Change Password            |
      | L2 Investigator Role | My Work->Home                             | EIM                        |
      | L2 Investigator Role | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L2 Investigator Role | My Work->Get Next TF Alert                |                            |
      | L2 Investigator Role | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L2 Investigator Role | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L2 Investigator Role | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L2 Investigator Role | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L2 Investigator Role | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L2 Investigator Role | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L2 Investigator Role | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L2 Investigator Role | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L2 Investigator Role | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L2 Investigator Role | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L2 Investigator Role | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1652
    @SEPAL2Investigator
    Examples:
      | User                         | Page                                      | Title                      |
      | L2 TSS Investigator DK group | Change Password                           | Change Password            |
      | L2 TSS Investigator DK group | My Work->Home                             | EIM                        |
      | L2 TSS Investigator DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L2 TSS Investigator DK group | My Work->Get Next TF Alert                |                            |
      | L2 TSS Investigator DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L2 TSS Investigator DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L2 TSS Investigator DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L2 TSS Investigator DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L2 TSS Investigator DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L2 TSS Investigator DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L2 TSS Investigator DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L2 TSS Investigator DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L2 TSS Investigator DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L2 TSS Investigator DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L2 TSS Investigator DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL2Trainee
    Examples:
      | User            | Page                                      | Title                      |
      | L2 Trainee Role | Change Password                           | Change Password            |
      | L2 Trainee Role | My Work->Home                             |                            |
      | L2 Trainee Role | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L2 Trainee Role | My Work->Get Next TF Alert                |                            |
      | L2 Trainee Role | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L2 Trainee Role | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L2 Trainee Role | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L2 Trainee Role | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L2 Trainee Role | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L2 Trainee Role | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L2 Trainee Role | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L2 Trainee Role | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L2 Trainee Role | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L2 Trainee Role | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L2 Trainee Role | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1652
    @SEPAL2Trainee
    Examples:
      | User                    | Page                                      | Title                      |
      | L2 TSS Trainee DK group | Change Password                           | Change Password            |
      | L2 TSS Trainee DK group | My Work->Home                             | EIM                        |
      | L2 TSS Trainee DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L2 TSS Trainee DK group | My Work->Get Next TF Alert                |                            |
      | L2 TSS Trainee DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L2 TSS Trainee DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L2 TSS Trainee DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L2 TSS Trainee DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L2 TSS Trainee DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L2 TSS Trainee DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L2 TSS Trainee DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L2 TSS Trainee DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L2 TSS Trainee DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L2 TSS Trainee DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L2 TSS Trainee DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL2Supervisor
    Examples:
      | User               | Page                                                    | Title                                         |
      | L2 Supervisor Role | Change Password                                         | Change Password                               |
      | L2 Supervisor Role | My Work->Home                                           | EIM                                           |
      | L2 Supervisor Role | Group Work->All Alerts                                  | EIM: Search Alerts                            |
      | L2 Supervisor Role | Group Work->Transaction Worklist                        | EIM: Transaction Worklist                     |
      | L2 Supervisor Role | Group Work->All Screening Batches                       | EIM: All Screening Batches                    |
      | L2 Supervisor Role | Dashboards->Transaction Filtering MIS                   | EIM: MIS Report: Transaction Filtering        |
      | L2 Supervisor Role | Dashboards->Transaction Filtering MIS Alerts            | EIM: MIS Alerts Report: Transaction Filtering |
      | L2 Supervisor Role | Command And Control->Configuration                      | Command And Control                           |
      | L2 Supervisor Role | Command And Control->Export Configuration               | Command And Control                           |
      | L2 Supervisor Role | Command And Control->Import Configuration               | Import Configuration                          |
      | L2 Supervisor Role | Command And Control->Report Builder                     | Report Builder                                |
      | L2 Supervisor Role | Command And Control->Metric Jobs                        | Metric Populator Jobs                         |
      | L2 Supervisor Role | Administration->Queuing and Routing->Manage Queues      | Manage Queues                                 |
      | L2 Supervisor Role | Administration->Queuing and Routing->Manage Subscribers | Manage Subscribers                            |
      | L2 Supervisor Role | Administration->Auditing->Audit Log Search              | Audit Log Search                              |
      | L2 Supervisor Role | Administration->Operations->Lock Manager                | Lock Manager                                  |
      | L2 Supervisor Role | My Work->My Tasks->Daily View                           | EIM: My Tasks                                 |
      | L2 Supervisor Role | My Work->My Tasks->Weekly View                          | EIM: My Tasks                                 |
      | L2 Supervisor Role | My Work->My Tasks->Overdue                              | EIM: My Tasks                                 |
      | L2 Supervisor Role | My Work->My Notifications->Inbox                        | EIM: Notifications                            |
      | L2 Supervisor Role | My Work->My Notifications->Sent Items                   | EIM: Notifications                            |
      | L2 Supervisor Role | My Work->My Notifications->Deleted Items                | EIM: Notifications                            |
      | L2 Supervisor Role | My Work->My Delegated Tasks->Daily View                 | EIM: My Delegated Tasks                       |
      | L2 Supervisor Role | My Work->My Delegated Tasks->Weekly View                | EIM: My Delegated Tasks                       |
      | L2 Supervisor Role | My Work->My Delegated Tasks->Overdue                    | EIM: My Delegated Tasks                       |

    @EBE000320-1652
    @SEPAL2Supervisor
    Examples:
      | User                       | Page                                                       | Title                                         |
      | L2 TSS Supervisor DK group | Change Password                                            | Change Password                               |
      | L2 TSS Supervisor DK group | My Work->Home                                              | EIM                                           |
      | L2 TSS Supervisor DK group | Group Work->All Alerts                                     | EIM: Search Alerts                            |
      | L2 TSS Supervisor DK group | Group Work->Transaction Worklist                           | EIM: Transaction Worklist                     |
      | L2 TSS Supervisor DK group | Group Work->All Screening Batches                          | EIM: All Screening Batches                    |
      | L2 TSS Supervisor DK group | Dashboards->Transaction Filtering MIS                      | EIM: MIS Report: Transaction Filtering        |
      | L2 TSS Supervisor DK group | Dashboards->Transaction Filtering MIS Alerts               | EIM: MIS Alerts Report: Transaction Filtering |
      | L2 TSS Supervisor DK group | Command And Control->Configuration                         | Command And Control                           |
      | L2 TSS Supervisor DK group | Command And Control->Export Configuration                  | Command And Control                           |
      | L2 TSS Supervisor DK group | Command And Control->Import Configuration                  | Import Configuration                          |
      | L2 TSS Supervisor DK group | Command And Control->Report Builder                        | Report Builder                                |
      | L2 TSS Supervisor DK group | Command And Control->Metric Jobs                           | Metric Populator Jobs                         |
      | L2 TSS Supervisor DK group | Administration->Queuing and Routing->Manage Queues         | Manage Queues                                 |
      | L2 TSS Supervisor DK group | Administration->Queuing and Routing->Manage Subscribers    | Manage Subscribers                            |
      | L2 TSS Supervisor DK group | Administration->Queueing and Routing->Reload Configuration |                                               |
      | L2 TSS Supervisor DK group | Administration->Auditing->Audit Log Search                 | Audit Log Search                              |
      | L2 TSS Supervisor DK group | Administration->Operations->Lock Manager                   | Lock Manager                                  |
      | L2 TSS Supervisor DK group | My Work->My Tasks->Daily View                              | EIM: My Tasks                                 |
      | L2 TSS Supervisor DK group | My Work->My Tasks->Weekly View                             | EIM: My Tasks                                 |
      | L2 TSS Supervisor DK group | My Work->My Tasks->Overdue                                 | EIM: My Tasks                                 |
      | L2 TSS Supervisor DK group | My Work->My Notifications->Inbox                           | EIM: Notifications                            |
      | L2 TSS Supervisor DK group | My Work->My Notifications->Sent Items                      | EIM: Notifications                            |
      | L2 TSS Supervisor DK group | My Work->My Notifications->Deleted Items                   | EIM: Notifications                            |
      | L2 TSS Supervisor DK group | My Work->My Delegated Tasks->Daily View                    | EIM: My Delegated Tasks                       |
      | L2 TSS Supervisor DK group | My Work->My Delegated Tasks->Weekly View                   | EIM: My Delegated Tasks                       |
      | L2 TSS Supervisor DK group | My Work->My Delegated Tasks->Overdue                       | EIM: My Delegated Tasks                       |

    @EBE000320-1630
    @SEPAL3SanctionInvestigator
    Examples:
      | User                          | Page                                      | Title                      |
      | L3 Sanction Investigator Role | Change Password                           | Change Password            |
      | L3 Sanction Investigator Role | My Work->Home                             | EIM                        |
      | L3 Sanction Investigator Role | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L3 Sanction Investigator Role | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L3 Sanction Investigator Role | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L3 Sanction Investigator Role | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L3 Sanction Investigator Role | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L3 Sanction Investigator Role | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L3 Sanction Investigator Role | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L3 Sanction Investigator Role | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L3 Sanction Investigator Role | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L3 Sanction Investigator Role | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L3 Sanction Investigator Role | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L3 Sanction Investigator Role | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1652
    @SEPAL3SanctionInvestigator
    Examples:
      | User                                  | Page                                      | Title                      |
      | L3 TSS Sanction Investigator DK group | Change Password                           | Change Password            |
      | L3 TSS Sanction Investigator DK group | My Work->Home                             | EIM                        |
      | L3 TSS Sanction Investigator DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L3 TSS Sanction Investigator DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L3 TSS Sanction Investigator DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L3 TSS Sanction Investigator DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L3 TSS Sanction Investigator DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L3 TSS Sanction Investigator DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L3 TSS Sanction Investigator DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L3 TSS Sanction Investigator DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L3 TSS Sanction Investigator DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L3 TSS Sanction Investigator DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L3 TSS Sanction Investigator DK group | Watchlist Manager->Add Payment to CPL     | Request Adding to CPL      |
      | L3 TSS Sanction Investigator DK group | Watchlist Manager->CPL Requests           | CPL Requests               |
      | L3 TSS Sanction Investigator DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L3 TSS Sanction Investigator DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |


    @EBE000320-1652
    @SEPAL3FraudInvestigator
    Examples:
      | User                               | Page                                      | Title                      |
      | L3 TSS Fraud Investigator DK group | Change Password                           | Change Password            |
      | L3 TSS Fraud Investigator DK group | My Work->Home                             | EIM                        |
      | L3 TSS Fraud Investigator DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L3 TSS Fraud Investigator DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L3 TSS Fraud Investigator DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L3 TSS Fraud Investigator DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L3 TSS Fraud Investigator DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L3 TSS Fraud Investigator DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L3 TSS Fraud Investigator DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L3 TSS Fraud Investigator DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L3 TSS Fraud Investigator DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L3 TSS Fraud Investigator DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L3 TSS Fraud Investigator DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L3 TSS Fraud Investigator DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL3FraudInvestigator
    Examples:
      | User                       | Page                                      | Title                      |
      | L3 Fraud Investigator Role | Change Password                           | Change Password            |
      | L3 Fraud Investigator Role | My Work->Home                             | EIM                        |
      | L3 Fraud Investigator Role | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L3 Fraud Investigator Role | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L3 Fraud Investigator Role | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L3 Fraud Investigator Role | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L3 Fraud Investigator Role | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L3 Fraud Investigator Role | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L3 Fraud Investigator Role | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L3 Fraud Investigator Role | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L3 Fraud Investigator Role | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L3 Fraud Investigator Role | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L3 Fraud Investigator Role | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L3 Fraud Investigator Role | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL3SanctionTrainee
    Examples:
      | User                     | Page                                      | Title                      |
      | L3 Sanction Trainee Role | Change Password                           | Change Password            |
      | L3 Sanction Trainee Role | My Work->Home                             | EIM                        |
      | L3 Sanction Trainee Role | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L3 Sanction Trainee Role | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L3 Sanction Trainee Role | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L3 Sanction Trainee Role | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L3 Sanction Trainee Role | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L3 Sanction Trainee Role | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L3 Sanction Trainee Role | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L3 Sanction Trainee Role | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L3 Sanction Trainee Role | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L3 Sanction Trainee Role | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L3 Sanction Trainee Role | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L3 Sanction Trainee Role | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1652
    @SEPAL3SanctionTrainee
    Examples:
      | User                             | Page                                      | Title                      |
      | L3 TSS Sanction Trainee DK group | Change Password                           | Change Password            |
      | L3 TSS Sanction Trainee DK group | My Work->Home                             | EIM                        |
      | L3 TSS Sanction Trainee DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L3 TSS Sanction Trainee DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L3 TSS Sanction Trainee DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L3 TSS Sanction Trainee DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L3 TSS Sanction Trainee DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L3 TSS Sanction Trainee DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L3 TSS Sanction Trainee DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L3 TSS Sanction Trainee DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L3 TSS Sanction Trainee DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L3 TSS Sanction Trainee DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L3 TSS Sanction Trainee DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L3 TSS Sanction Trainee DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL3FraudTrainee
    Examples:
      | User                  | Page                                      | Title                      |
      | L3 Fraud Trainee Role | Change Password                           | Change Password            |
      | L3 Fraud Trainee Role | My Work->Home                             | EIM                        |
      | L3 Fraud Trainee Role | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L3 Fraud Trainee Role | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L3 Fraud Trainee Role | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L3 Fraud Trainee Role | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L3 Fraud Trainee Role | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L3 Fraud Trainee Role | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L3 Fraud Trainee Role | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L3 Fraud Trainee Role | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L3 Fraud Trainee Role | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L3 Fraud Trainee Role | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L3 Fraud Trainee Role | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L3 Fraud Trainee Role | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1652
    @SEPAL3FraudTrainee
    Examples:
      | User                          | Page                                      | Title                      |
      | L3 TSS Fraud Trainee DK group | Change Password                           | Change Password            |
      | L3 TSS Fraud Trainee DK group | My Work->Home                             | EIM                        |
      | L3 TSS Fraud Trainee DK group | My Work->My Alerts->My Active Alerts      | EIM: My Alerts             |
      | L3 TSS Fraud Trainee DK group | Group Work->All Alerts                    | EIM: Search Alerts         |
      | L3 TSS Fraud Trainee DK group | Group Work->Transaction Worklist          | EIM: Transaction Worklist  |
      | L3 TSS Fraud Trainee DK group | Group Work->All Screening Batches         | EIM: All Screening Batches |
      | L3 TSS Fraud Trainee DK group | My Work->My Tasks->Daily View             | EIM: My Tasks              |
      | L3 TSS Fraud Trainee DK group | My Work->My Tasks->Weekly View            | EIM: My Tasks              |
      | L3 TSS Fraud Trainee DK group | My Work->My Tasks->Overdue                | EIM: My Tasks              |
      | L3 TSS Fraud Trainee DK group | My Work->My Notifications->Inbox          | EIM: Notifications         |
      | L3 TSS Fraud Trainee DK group | My Work->My Notifications->Sent Items     | EIM: Notifications         |
      | L3 TSS Fraud Trainee DK group | My Work->My Notifications->Deleted Items  | EIM: Notifications         |
      | L3 TSS Fraud Trainee DK group | Back Office->Subjects->Customers          | EIM: Search Subjects       |
      | L3 TSS Fraud Trainee DK group | Back Office->Subjects->Associated Parties | EIM: Search Subjects       |

    @EBE000320-1630
    @SEPAL3Supervisor
    Examples:
      | User               | Page                                         | Title                                         |
      | L3 Supervisor Role | Change Password                              | Change Password                               |
      | L3 Supervisor Role | My Work->Home                                | EIM                                           |
      | L3 Supervisor Role | Group Work->All Alerts                       | EIM: Search Alerts                            |
      | L3 Supervisor Role | Group Work->Transaction Worklist             | EIM: Transaction Worklist                     |
      | L3 Supervisor Role | Group Work->All Screening Batches            | EIM: All Screening Batches                    |
      | L3 Supervisor Role | Dashboards->Transaction Filtering MIS        | EIM: MIS Report: Transaction Filtering        |
      | L3 Supervisor Role | Dashboards->Transaction Filtering MIS Alerts | EIM: MIS Alerts Report: Transaction Filtering |
      | L3 Supervisor Role | Command And Control->Configuration           | Command And Control                           |
      | L3 Supervisor Role | Command And Control->Export Configuration    | Command And Control                           |
      | L3 Supervisor Role | Command And Control->Import Configuration    | Import Configuration                          |
      | L3 Supervisor Role | Command And Control->Report Builder          | Report Builder                                |
      | L3 Supervisor Role | Command And Control->Metric Jobs             | Metric Populator Jobs                         |
      | L3 Supervisor Role | Administration->Auditing->Audit Log Search   | Audit Log Search                              |
      | L3 Supervisor Role | Administration->Operations->Lock Manager     | Lock Manager                                  |
      | L3 Supervisor Role | My Work->My Tasks->Daily View                | EIM: My Tasks                                 |
      | L3 Supervisor Role | My Work->My Tasks->Weekly View               | EIM: My Tasks                                 |
      | L3 Supervisor Role | My Work->My Tasks->Overdue                   | EIM: My Tasks                                 |
      | L3 Supervisor Role | My Work->My Notifications->Inbox             | EIM: Notifications                            |
      | L3 Supervisor Role | My Work->My Notifications->Sent Items        | EIM: Notifications                            |
      | L3 Supervisor Role | My Work->My Notifications->Deleted Items     | EIM: Notifications                            |
      | L3 Supervisor Role | My Work->My Delegated Tasks->Daily View      | EIM: My Delegated Tasks                       |
      | L3 Supervisor Role | My Work->My Delegated Tasks->Weekly View     | EIM: My Delegated Tasks                       |
      | L3 Supervisor Role | My Work->My Delegated Tasks->Overdue         | EIM: My Delegated Tasks                       |

    @EBE000320-1652
    @SEPAL3Supervisor
    Examples:
      | User                       | Page                                         | Title                                         |
      | L3 TSS Supervisor DK group | Change Password                              | Change Password                               |
      | L3 TSS Supervisor DK group | My Work->Home                                | EIM                                           |
      | L3 TSS Supervisor DK group | Group Work->All Alerts                       | EIM: Search Alerts                            |
      | L3 TSS Supervisor DK group | Group Work->Transaction Worklist             | EIM: Transaction Worklist                     |
      | L3 TSS Supervisor DK group | Group Work->All Screening Batches            | EIM: All Screening Batches                    |
      | L3 TSS Supervisor DK group | Dashboards->Transaction Filtering MIS        | EIM: MIS Report: Transaction Filtering        |
      | L3 TSS Supervisor DK group | Dashboards->Transaction Filtering MIS Alerts | EIM: MIS Alerts Report: Transaction Filtering |
      | L3 TSS Supervisor DK group | Command And Control->Configuration           | Command And Control                           |
      | L3 TSS Supervisor DK group | Command And Control->Export Configuration    | Command And Control                           |
      | L3 TSS Supervisor DK group | Command And Control->Import Configuration    | Import Configuration                          |
      | L3 TSS Supervisor DK group | Command & Control->Configuration Reload      |                                               |
      | L3 TSS Supervisor DK group | Command And Control->Report Builder          | Report Builder                                |
      | L3 TSS Supervisor DK group | Command And Control->Metric Jobs             | Metric Populator Jobs                         |
      | L3 TSS Supervisor DK group | Administration->Auditing->Audit Log Search   | Audit Log Search                              |
      | L3 TSS Supervisor DK group | Administration->Operations->Lock Manager     | Lock Manager                                  |
      | L3 TSS Supervisor DK group | My Work->My Tasks->Daily View                | EIM: My Tasks                                 |
      | L3 TSS Supervisor DK group | My Work->My Tasks->Weekly View               | EIM: My Tasks                                 |
      | L3 TSS Supervisor DK group | My Work->My Tasks->Overdue                   | EIM: My Tasks                                 |
      | L3 TSS Supervisor DK group | My Work->My Notifications->Inbox             | EIM: Notifications                            |
      | L3 TSS Supervisor DK group | My Work->My Notifications->Sent Items        | EIM: Notifications                            |
      | L3 TSS Supervisor DK group | My Work->My Notifications->Deleted Items     | EIM: Notifications                            |
      | L3 TSS Supervisor DK group | My Work->My Delegated Tasks->Daily View      | EIM: My Delegated Tasks                       |
      | L3 TSS Supervisor DK group | My Work->My Delegated Tasks->Weekly View     | EIM: My Delegated Tasks                       |
      | L3 TSS Supervisor DK group | My Work->My Delegated Tasks->Overdue         | EIM: My Delegated Tasks                       |

    @EBE000320-1630
    @WLMManualScreening
    Examples:
      | User                      | Page                             | Title           |
      | WLM Manual Screening Role | Change Password                  | Change Password |
      | WLM Manual Screening Role | Watchlist Manager->Single Lookup | Single Lookup   |

    @EBE000320-1630
    @WatchlistAdministrator
    Examples:
      | User                         | Page                                                    | Title                  |
      | Watchlist Administrator Role | Change Password                                         | Change Password        |
      | Watchlist Administrator Role | Watchlist Manager->Lists->Standard Lists                | Standard List Manager  |
      | Watchlist Administrator Role | Watchlist Manager->Lists->DowJones PFA                  | Dow Jones List Manager |
      | Watchlist Administrator Role | Watchlist Manager->Administration->View Coverage Report | WLM Coverage Report    |
      | Watchlist Administrator Role | Watchlist Manager->Single Lookup                        | Single Lookup          |

    @EBE000320-1630
    @MatchExclusionAdministrator
    Examples:
      | User                               | Page                                                                     | Title                                |
      | Match Exclusion Administrator Role | Change Password                                                          | Change Password                      |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets              |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules  |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test              |
      | Match Exclusion Administrator Role | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                  |
      | Match Exclusion Administrator Role | Watchlist Manager->Single Lookup                                         | Single Lookup                        |
      | Match Exclusion Administrator Role | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                |
      | Match Exclusion Administrator Role | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions            |
      | Match Exclusion Administrator Role | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups               |
      | Match Exclusion Administrator Role | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration |
      | Match Exclusion Administrator Role | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration |
      | Match Exclusion Administrator Role | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker         |

    @EBE000320-1630
    @WLMScreeningAdministrator
    Examples:
      | User                             | Page                                                     | Title                    |
      | WLM Screening Administrator Role | Change Password                                          | Change Password          |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->View Coverage Report  | WLM Coverage Report      |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->Data Source Manager   | DataSource Manager       |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->Data Source Checks    | Detection Check Manager  |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->Data Labels           | Detection Manager        |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->Export WLM config     | Export WLM Configuration |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->Import WLM config     | Import WLM Configuration |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->Check Reason Manager  | Check Reason Manager     |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->WLM Metrics           | WLM Metrics              |
      | WLM Screening Administrator Role | Watchlist Manager->Administration->WLM Indexes Metrics   | WLM Metrics              |
      | WLM Screening Administrator Role | Watchlist Manager->Business Areas->Business Area Listing | Business Area Listing    |
      | WLM Screening Administrator Role | Watchlist Manager->Business Areas->Create Business Area  | Create Business Area     |
      | WLM Screening Administrator Role | Watchlist Manager->Single Lookup                         | Single Lookup            |
      | WLM Screening Administrator Role | Watchlist Manager->Processing->Batch Processing          | Batch Processing         |
      | WLM Screening Administrator Role | Watchlist Manager->Processing->Business Area processing  | Business Area Processing |

    @EBE000320-1630
    @WLMAlertInvestigationAdministrator
    Examples:
      | User                                       | Page                                                       | Title                     |
      | WLM Alert Investigation Administrator Role | Change Password                                            | Change Password           |
      | WLM Alert Investigation Administrator Role | Watchlist Manager->Email Admin Table                       | Email Request Admin Table |
      | WLM Alert Investigation Administrator Role | Administration->Queuing and Routing->Manage Queues         | Manage Queues             |
      | WLM Alert Investigation Administrator Role | Administration->Queuing and Routing->Manage Subscribers    | Manage Subscribers        |
      | WLM Alert Investigation Administrator Role | Administration->Queueing and Routing->Reload Configuration |                           |
      | WLM Alert Investigation Administrator Role | Administration->Queuing and Routing->Manage Expressions    | Manage Expressions        |
      | WLM Alert Investigation Administrator Role | Application Builder->Application Parameters                | Application Parameters    |

    @EBE000320-1652
    @SEPAInternationalUnitsInvestigatorCN
    Examples:
      | User                                             | Page                                         | Title                                         |
      | L3 TSS International Units Investigator CN group | Change Password                              | Change Password                               |
      | L3 TSS International Units Investigator CN group | My Work->Home                                | EIM                                           |
      | L3 TSS International Units Investigator CN group | My Work->My Alerts->My Active Alerts         | EIM: My Alerts                                |
      | L3 TSS International Units Investigator CN group | Group Work->All Alerts                       | EIM: Search Alerts                            |
      | L3 TSS International Units Investigator CN group | Group Work->Transaction Worklist             | EIM: Transaction Worklist                     |
      | L3 TSS International Units Investigator CN group | Group Work->All Screening Batches            | EIM: All Screening Batches                    |
      | L3 TSS International Units Investigator CN group | My Work->My Tasks->Daily View                | EIM: My Tasks                                 |
      | L3 TSS International Units Investigator CN group | My Work->My Tasks->Weekly View               | EIM: My Tasks                                 |
      | L3 TSS International Units Investigator CN group | My Work->My Tasks->Overdue                   | EIM: My Tasks                                 |
      | L3 TSS International Units Investigator CN group | My Work->My Notifications->Inbox             | EIM: Notifications                            |
      | L3 TSS International Units Investigator CN group | My Work->My Notifications->Sent Items        | EIM: Notifications                            |
      | L3 TSS International Units Investigator CN group | My Work->My Notifications->Deleted Items     | EIM: Notifications                            |
      | L3 TSS International Units Investigator CN group | Watchlist Manager->Add Payment to CPL        | Request Adding to CPL                         |
      | L3 TSS International Units Investigator CN group | Watchlist Manager->CPL Requests              | CPL Requests                                  |
      | L3 TSS International Units Investigator CN group | Back Office->Subjects->Customers             | EIM: Search Subjects                          |
      | L3 TSS International Units Investigator CN group | Back Office->Subjects->Associated Parties    | EIM: Search Subjects                          |
      | L3 TSS International Units Investigator CN group | Dashboards->Transaction Filtering MIS        | EIM: MIS Report: Transaction Filtering        |
      | L3 TSS International Units Investigator CN group | Dashboards->Transaction Filtering MIS Alerts | EIM: MIS Alerts Report: Transaction Filtering |
      | L3 TSS International Units Investigator CN group | Command And Control->Configuration           | Command And Control                           |
      | L3 TSS International Units Investigator CN group | Command And Control->Export Configuration    | Command And Control                           |
      | L3 TSS International Units Investigator CN group | Command And Control->Import Configuration    | Import Configuration                          |
      | L3 TSS International Units Investigator CN group | Command & Control->Configuration Reload      |                                               |
      | L3 TSS International Units Investigator CN group | Command And Control->Report Builder          | Report Builder                                |
      | L3 TSS International Units Investigator CN group | Command And Control->Metric Jobs             | Metric Populator Jobs                         |
      | L3 TSS International Units Investigator CN group | Administration->Auditing->Audit Log Search   | Audit Log Search                              |
      | L3 TSS International Units Investigator CN group | Administration->Operations->Lock Manager     | Lock Manager                                  |
      | L3 TSS International Units Investigator CN group | My Work->My Delegated Tasks->Daily View      | EIM: My Delegated Tasks                       |
      | L3 TSS International Units Investigator CN group | My Work->My Delegated Tasks->Weekly View     | EIM: My Delegated Tasks                       |
      | L3 TSS International Units Investigator CN group | My Work->My Delegated Tasks->Overdue         | EIM: My Delegated Tasks                       |

    @EBE000320-2288
    @CplRequestor
    Examples:
      | User               | Page                                  | Title                 |
      | CPL Requestor Role | Watchlist Manager->CPL Requests       | CPL Requests          |
      | CPL Requestor Role | Watchlist Manager->Add Payment to CPL | Request Adding to CPL |
      | CPL Requestor Role | Group Work->All Alerts                | EIM: Search Alerts    |

    @EBE000320-2288
    @CplAdministrator
    Examples:
      | User                   | Page                            | Title        |
      | CPL Administrator Role | Watchlist Manager->CPL Requests | CPL Requests |

    @EBE000320-3537
    Examples:
      | User                  | Page                                                | Title                |
      | AML Investigator Role | Back Office->Subjects->Customers                    | EIM: Search Subjects |
      | AML Investigator Role | Back Office->Subjects->Associated Parties           | EIM: Search Subjects |
      | AML Supervisor Role   | Back Office->Subjects->Customers                    | EIM: Search Subjects |
      | AML Supervisor Role   | Back Office->Subjects->Associated Parties           | EIM: Search Subjects |
      | AML Supervisor Role   | Administration->Session Management->Active Sessions | Active Sessions      |
      | AML Supervisor Role   | Administration->Operations->Lock Manager            | Lock Manager         |
      | AML Read-Only Role    | Back Office->Subjects->Customers                    | EIM: Search Subjects |
      | AML Read-Only Role    | Back Office->Subjects->Associated Parties           | EIM: Search Subjects |

    @EBE000320-3488
    Examples:
      | User                               | Page                                      | Title                |
      | AML Investigator Nordea Bank Group | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | AML Investigator Nordea Bank Group | Back Office->Subjects->Associated Parties | EIM: Search Subjects |

    @EBE000320-3478
    Examples:
      | User       | Page                                      | Title                |
      | MLRO Group | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | MLRO Group | Back Office->Subjects->Associated Parties | EIM: Search Subjects |

    @EBE000320-3411
    Examples:
      | User                             | Page                                      | Title                |
      | AML Supervisor Nordea Bank Group | Back Office->Subjects->Customers          | EIM: Search Subjects |
      | AML Supervisor Nordea Bank Group | Back Office->Subjects->Associated Parties | EIM: Search Subjects |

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
      | AML Supervisor Role   | My Work->My Disclosures->Pending          | My Pending Disclosures        |
      | AML Supervisor Role   | My Work->My Disclosures->Previous         | My Previous Disclosures       |
      | AML Supervisor Role   | Back Office->Subjects->Customers          | Search for Customers          |
      | AML Supervisor Role   | Back Office->Subjects->Associated Parties | Search for Associated Parties |
      | AML Supervisor Role   | Back Office->Subjects->Counterparties     | Search for Counterparties     |

      | AML Read-Only Role    | My Work->My Disclosures->Previous         | My Pending Disclosures        |
      | AML Read-Only Role    | My Work->My Disclosures->Pending          | My Pending Disclosure         |
      | AML Read-Only Role    | Back Office->Subjects->Customers          | Search for Customers          |
      | AML Read-Only Role    | Back Office->Subjects->Associated Parties | Search for Associated Parties |
      | AML Read-Only Role    | Back Office->Subjects->Counterparties     | Search for Counterparties     |

      | AML Investigator Role | Back Office->Subjects->Customers          | Search for Customers          |
      | AML Investigator Role | Back Office->Subjects->Associated Parties | Search for Associated Parties |
      | AML Investigator Role | Back Office->Subjects->Counterparties     | Search for Counterparties     |

    @EBE000320-3537
    Examples:
      | User Role             | Page                  | Tab                           |
      | AML Investigator Role | Back Office->Subjects | Search for Customers          |
      | AML Investigator Role | Back Office->Subjects | Search for Associated Parties |
      | AML Supervisor Role   | Back Office->Subjects | Search for Customers          |
      | AML Supervisor Role   | Back Office->Subjects | Search for Associated Parties |
      | AML Read-Only Role    | Back Office->Subjects | Search for Customers          |
      | AML Read-Only Role    | Back Office->Subjects | Search for Associated Parties |

    @EBE000320-3488
    Examples:
      | User Role                          | Page                  | Tab                           |
      | AML Investigator Nordea Bank Group | Back Office->Subjects | Search for Customers          |
      | AML Investigator Nordea Bank Group | Back Office->Subjects | Search for Associated Parties |

    @EBE000320-3478
    Examples:
      | User Role  | Page                  | Tab                           |
      | MLRO Group | Back Office->Subjects | Search for Customers          |
      | MLRO Group | Back Office->Subjects | Search for Associated Parties |

    @EBE000320-3411
    Examples:
      | User Role                        | Page                  | Tab                           |
      | AML Supervisor Nordea Bank Group | Back Office->Subjects | Search for Customers          |
      | AML Supervisor Nordea Bank Group | Back Office->Subjects | Search for Associated Parties |