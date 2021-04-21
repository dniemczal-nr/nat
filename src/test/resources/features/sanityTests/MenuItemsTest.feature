@NetReveal
@NetRevealMenuItems
@NetRevealSanity
@MenuItemsAccess

Feature: NetReveal Menu Items test for Admin

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"

    Examples:
      | page                                                                      | title                                           |
      | My Work->Home                                                             | Home Page                                       |
      | My Work->My Alerts->My Active Alerts                                      | My Alerts                                       |
      | My Work->My Alerts->Create Alert                                          | Create Alert                                    |
      | My Work->Get Next Alert                                                   |                                                 |
      | My Work->Get Next Ext TF Alert                                            |                                                 |
      | My Work->Get Next TF Alert                                                |                                                 |
      | My Work->My Cases->My Active Cases                                        | My Cases                                        |
      | My Work->My Cases->Create Case                                            | Create Case                                     |
      | My Work->My Minor Groups->My Minor Groups                                 | My Minor Groups                                 |
      | My Work->My Minor Groups->Create Minor Group                              | Create Minor Group                              |
      | My Work->My Tasks->Daily View                                             | My Tasks                                        |
      | My Work->My Tasks->Weekly View                                            | My Tasks                                        |
      | My Work->My Tasks->Overdue                                                | My Tasks                                        |
      | My Work->My Delegated Tasks->Daily View                                   | My Delegated Tasks                              |
      | My Work->My Delegated Tasks->Weekly View                                  | My Delegated Tasks                              |
      | My Work->My Delegated Tasks->Overdue                                      | My Delegated Tasks                              |
      | My Work->My Notifications->Inbox                                          | Notifications                                   |
      | My Work->My Notifications->Sent Items                                     | Notifications                                   |
      | My Work->My Notifications->Deleted Items                                  | Notifications                                   |
      | My Work->Subject Screening->Text Block Screening                          | Text Block Screening                            |
      | My Work->Subject Screening->Name Screening                                |                                                 |
#      | My Work->My Disclosures->Pending Review                                   | Disclosures Home                           |
#      | My Work->My Disclosures->Pending Approval                                 | Disclosures Home                           |

      | Group Work->All Alerts                                                    | Search Alerts                                   |
      | Group Work->Alerting Subjects                                             | Alerting Subjects                               |
      | Group Work->All Cases                                                     | Search All Cases                                |
      | Group Work->All Minor Groups                                              | Search Minor Groups                             |
#      | Group Work->Disclosures: Home                                             | Disclosures Home                           |
#      | Group Work->All Disclosures                                               | Search Disclosures                         |
#      | Group Work->All E-Files                                                   | Search E-Files                             |
#      | Group Work->All E-Files->FinCEN                                           | Search E-Files                             |
#      | Group Work->All E-Files->FinCEN SAR (2012)                                | Search E-Files                             |
      | Group Work->Transaction Worklist                                          | Transaction Worklist                            |
      | Group Work->All Screening Batches                                         | All Screening Batches                           |

      | Back Office->Subjects->Customers                                          | Search Subjects                                 |
      | Back Office->Subjects->Associated Parties                                 | Search Subjects                                 |
      | Back Office->Subjects->Counterparties                                     | Search Subjects                                 |
      | Back Office->Accounts                                                     | Search Accounts                                 |
      | Back Office->Transactions                                                 | Search Transactions                             |
      | Back Office->Cards                                                        | Search Cards                                    |
      | Back Office->Events                                                       | Search Events                                   |
      | Back Office->Web Events                                                   | Search Web Events                               |
      | Back Office->Applications                                                 | Search for Applications                         |
#      | Back Office->Policies                                                     | Insurance Investigator: Policy Search |

      | Dashboards->Customer Risk Dashboard                                       | Customer Risk Dashboard                         |
      | Dashboards->Alerts Dashboard                                              | Alerts Dashboard                                |
      | Dashboards->Cases Dashboard                                               | Cases Dashboard                                 |
      | Dashboards->Transaction Filtering MIS                                     | MIS Report: Transaction Filtering               |
      | Dashboards->Transaction Filtering MIS Alerts                              | MIS Alerts Report: Transaction Filtering        |
      | Dashboards->Sanction & PEP MIS Alerts                                     | Sanction & PEP MIS                              |

      | Administration->Authentication->Users                                     | Users                                           |
      | Administration->Authentication->Create User                               | Create User                                     |
      | Administration->Authentication->Groups                                    | Groups                                          |
      | Administration->Authentication->Create Group                              | Create Group                                    |
      | Administration->Authentication->Home Page Editor                          | Home Page Editor                                |
      | Administration->Authentication->LDAP Servers                              | LDAP Server List                                |
      | Administration->User Monitoring->User Trace Results                       | User Trace Results                              |
      | Administration->Authorisation->Roles                                      | Roles                                           |
      | Administration->Authorisation->Permission Editor                          | Permission Editor                               |
      | Administration->Authorisation->Domains                                    | Domains                                         |
      | Administration->Authorisation->Organizational Units                       | Organizational Units                            |
      | Administration->Auditing->Audit Log Search                                | Audit Log Search                                |
      | Administration->Auditing->Audit Configuration                             | Audit Configuration                             |
      | Administration->Auditing->User Summary                                    | User Summary                                    |
      | Administration->Auditing->Permission Analysis                             | Permission Analysis                             |
      | Administration->Auditing->Role Analysis                                   | Role Analysis                                   |
      | Administration->Security->Security Classifications                        | Security Classifications                        |
      | Administration->Security->Authentication Control                          | Authentication Control                          |
      | Administration->Session Management->Active Sessions                       | Active Sessions                                 |
      | Administration->Session Management->Session Parameters                    | Session Parameters                              |
      | Administration->Scheduler->Job Schedules                                  | Job Schedules                                   |
      | Administration->Connectivity->Dynamic DataSources                         | Dynamic DataSources                             |
      | Administration->Connectivity->DataSource Parameters                       | DataSource Parameters                           |
      | Administration->Connectivity->External Connectors                         | External Connector List                         |
      | Administration->Maintenance->Account Statuses                             | Account Statuses                                |
      | Administration->Maintenance->Product Source Types                         | Product Source Types                            |
      | Administration->Maintenance->Branches                                     | Branches                                        |
      | Administration->Maintenance->Countries                                    | Countries                                       |
      | Administration->Maintenance->Currencies                                   | Currencies                                      |
      | Administration->Maintenance->Customer Statuses                            | Customer Statuses                               |
      | Administration->Maintenance->Customer Types                               | Customer Types                                  |
      | Administration->Maintenance->Lookup List                                  | Lookup Types                                    |
      | Administration->Maintenance->Lookup Range List                            | Lookup Range Types                              |
      | Administration->Maintenance->Transaction Types                            | Transaction Types                               |
      | Administration->System->Installed Modules                                 | Installed Modules                               |
      | Administration->System->System Parameters                                 | System Parameters                               |
      | Administration->System->Licencing                                         | Licencing                                       |
      | Administration->Config Management->Menu Editor                            | Menu Editor                                     |
      | Administration->Config Management->Import Configuration                   | Configuration                                   |
      | Administration->Config Management->Export Configuration                   | Base Platform Configuration Export              |
      | Administration->Operations->Lock Manager                                  | Lock Manager                                    |
      | Administration->Operations->System Metrics                                | System Metrics                                  |
      | Administration->Operations->Server States                                 | Server States                                   |
      | Administration->Operations->User Activity Traces                          | User Activity Traces                            |
      | Administration->Operations->Tracing Parameters                            | Tracing Parameters                              |
      | Administration->Operations->Database Release History                      | Database Release History                        |
      | Administration->Operations->Login Notices                                 | Login Notices                                   |
      | Administration->Batch Process Monitor                                     | Batch Process Monitor                           |
      | Administration->Queuing and Routing->Manage Queues                        | Manage Queues                                   |
      | Administration->Queuing and Routing->Manage Subscribers                   | Manage Subscribers                              |
      | Administration->Queuing and Routing->Manage Workflow Rules                | Manage Rules                                    |
      | Administration->Queuing and Routing->Manage Expressions                   | Manage Expressions                              |
      | Administration->Queuing and Routing->Import Configuration                 | Import Workflow Rules Configuration             |
      | Administration->Queuing and Routing->Export Configuration                 | Export Configuration                            |
      | Administration->Queuing and Routing->Reload Configuration                 |                                                 |

      | Application Builder->View All Applications                                | Application List                                |
      | Application Builder->New Application                                      | Application : Create                            |
      | Application Builder->Wizards->Section Generator                           | Generate Section                                |
      | Application Builder->Wizards->Field Generator                             | Generate Fields                                 |
      | Application Builder->Import Application                                   | Upload                                          |
      | Application Builder->Application Parameters                               | Application Parameters                          |
      | Application Builder->Reload Applications                                  |                                                 |
      | Application Builder->Search->Recently Changed                             | Recently Changed                                |
      | Application Builder->Search->General Search                               | Screen Search                                   |
      | Application Builder->Set up->Config Objects                               | Config Objects                                  |
      | Application Builder->Set up->Config Params                                | Config Params                                   |
      | Application Builder->Set up->App Config                                   | App Config                                      |
      | Application Builder->Dashboard Manager                                    | Dashboard Manager                               |
      | Application Builder->SQL Test Results                                     | SQL Test Results                                |
      | Application Builder->FTS Entity Configuration                             | FTS Entity Configuration                        |
      | Application Builder->Procedures                                           | Procedures List                                 |
      | Application Builder->Application Triggers                                 | Application Triggers                            |

      | Workflow Configurator->Workflows                                          | Workflow Configurator                           |
      | Workflow Configurator->Import Workflows                                   | Workflow Import/Export                          |
      | Workflow Configurator->Export Workflows                                   | Workflow Configurator                           |
      | Workflow Configurator->Merge Workflows                                    | Workflow Configurator                           |
      | Workflow Configurator->Reload Workflows                                   |                                                 |
      | Workflow Configurator->Consistency Checking Tools                         | Consistency Checking Tools                      |

      | Watchlist Manager->Lists->DowJones PFA                                    | Standard List Manager                           |
      | Watchlist Manager->Lists->Global Lists                                    | Worldcheck List Manager                         |
      | Watchlist Manager->Lists->Local Lists                                     | Dow Jones List Manager                          |
#      | Watchlist Manager->Lists->Standard Lists                                  | Standard List Manager   |
#      | Watchlist Manager->Lists->Worldcheck                                      | Worldcheck List Manager |
#      | Watchlist Manager->Lists->Factiva                                         | Dow Jones List Manager  |
#      | Watchlist Manager->Lists->Accuity                                         | Accuity List Manager    |
      | Watchlist Manager->Administration->Data Source Manager                    | DataSource Manager                              |
      | Watchlist Manager->Administration->Data Source Checks                     | Detection Check Manager                         |
      | Watchlist Manager->Administration->Data Labels                            | Detection Manager                               |
      | Watchlist Manager->Administration->Export WLM config                      | Export WLM Configuration                        |
      | Watchlist Manager->Administration->Import WLM config                      | Import WLM Configuration                        |
      | Watchlist Manager->Administration->Check Reason Manager                   | Check Reason Manager                            |
      | Watchlist Manager->Administration->Text Normalization Rule Sets           | Normalization Rule Sets                         |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules   | Text Normalization Data Source Rules            |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules    | Text Normalization Watch List Rules             |
      | Watchlist Manager->Administration->Text Normalization Test                | Text Normalization Test                         |
#      | Watchlist Manager->Administration->WLM Metrics                            | WLM Metrics  |
      | Watchlist Manager->Administration->WLM List Metrics                       | WLM Metrics List Report                         |
      | Watchlist Manager->Administration->WLM Indexes Metrics                    | WLM Metrics                                     |
      | Watchlist Manager->Administration->View Coverage Report                   | WLM Coverage Report                             |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag          | Calculate WLM BO Screening Flag                 |
      | Watchlist Manager->Business Areas->Business Area Listing                  | Business Area Listing                           |
      | Watchlist Manager->Business Areas->Create Business Area                   | Create Business Area                            |
#      | Watchlist Manager->Processing->Single Lookup                              | Single Lookup  |
      | Watchlist Manager->Processing->Batch Processing                           | Batch Processing                                |
      | Watchlist Manager->Processing->Business Area Processing                   | Business Area Processing                        |
#      | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing  | WLM Validation processing  |
#      | Watchlist Manager->Processing->WLM Validation->WLM Validation Results     | WLM Validation processing  |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                 | Match Exclusion Rules                           |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions             | Recorded Match Exclusions                       |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups                | Match Exclusion Groups                          |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration  |                                                 |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration  | Export Match Exclusion Configuration            |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration  | Import Match Exclusion Configuration            |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker          | Match Exclusion Rule Checker                    |
      | Watchlist Manager->Ad hoc Lookup                                          | Ad hoc Lookup                                   |
      | Watchlist Manager->Email Admin Table                                      | Email Request Admin Table                       |

#      | Scenario Manager->Scenario Manager                                        | Configurations                             |
#      | Scenario Manager->Scenario Manager Lists                                  | Top Level Configurations                   |
#      | Scenario Manager->System Log                                              | System Log                                 |
#      | Scenario Manager->Bulk Operations                                         | Scenario Manager - Bulk Operations         |

      | Scenario Manager - AML Suspicious Activity->Scenario Manager              | Configurations                                  |
      | Scenario Manager - AML Suspicious Activity->Shared List Management        | AML - Suspicious Activity Configurations        |
      | Scenario Manager - AML Suspicious Activity->Refresh                       | Refresh AML Configuration                       |

#      | Scenario Manager - AML Insurance->Scenario Manager                        | Configurations                             |
#      | Scenario Manager - AML Insurance->Shared List Management                  | AML - Insurance Configurations             |

      | Scenario Manager - CDD->Risk Model Administration->Risk Models            | Risk Model Manager                              |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager                              |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model      | Import Risk Model                               |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model      | Export Risk Model                               |
      | Scenario Manager - CDD->Scenario Manager                                  | Configurations                                  |
      | Scenario Manager - CDD->Scenario Manager Java Application                 |                                                 |
      | Scenario Manager - CDD->Shared List Management                            | CDD - Customer Acceptance Configurations        |
      | Scenario Manager - CDD->Refresh                                           | Refresh CDD - Customer Acceptance Configuration |
      | Scenario Manager - CDD->Rescore All                                       | CDD - Rescore All                               |

      | Services Manager->Services Configuration                                  | Services Manager                                |
      | Services Manager->Import Configuration                                    | Import Configuration                            |
      | Services Manager->Export Configuration                                    | Services Manager                                |
      | Services Manager->Reload Configuration                                    |                                                 |
      | Services Manager->Send Test Message                                       | Send Real-Time Message                          |
      | Services Manager->Error Log                                               | Services Manager Error Log                      |
      | Services Manager->Operations->Monitoring Configuration                    | Operations Monitoring Details                   |
      | Services Manager->Operations->Monitoring                                  |                                                 |
      | Services Manager->Acquisition Progress                                    | Acquisition Progress                            |

      | Command And Control->Configuration                                        | Command And Control                             |
      | Command And Control->Export Configuration                                 | Command And Control                             |
      | Command And Control->Import Configuration                                 | Import Configuration                            |
      | Command And Control->Reload Configuration                                 |                                                 |
      | Command And Control->Report Builder                                       | Report Builder                                  |
      | Command And Control->Metric Jobs                                          | Metric Populator Jobs                           |

      | Performance procedures->Session info (XML)                                |                                                 |