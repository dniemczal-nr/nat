#mvn clean verify -Dtags="@MainMenu" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCai
@NetRevealSanity
@P1
@NoWLM
@MainMenu

Feature: NetReveal Menu Items test

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    Examples:
      | page                                                                          | title                                             |
      | My Work->My Alerts->My Alerts                                                 | EIM: My Alerts                                    |
      | My Work->My Alerts->Create Alert                                              | EIM: Create Alert                                 |
      | My Work->Get Next Alert                                                       |                                                   |
      | My Work->Get Next TF Alert                                                    | EIM: Alert:                                       |
      | My Work->My Cases->My Cases                                                   | EIM: My Cases                                     |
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

      | Group Work->All Alerts                                                        | EIM: Search Alerts                                |
      | Group Work->All Cases                                                         | EIM: Search All Cases                             |
      | Group Work->All Minor Groups                                                  | EIM: Search Minor Groups                          |
      | Group Work->All E-Files                                                       | EIM: Search E-Files                               |

      | Back Office->Subjects->Counterparts / FSGs                                    | EIM: Search Subjects                              |
      | Back Office->Subjects->Individuals                                            | EIM: Search Subjects                              |
      | Back Office->Subjects->Counterparties                                         | EIM: Search Subjects                              |
      | Back Office->Accounts                                                         | EIM: Search Accounts                              |
      | Back Office->Transactions                                                     | EIM: Search Transactions                          |
      | Back Office->Cards                                                            | EIM: Search Cards                                 |
      | Back Office->Events                                                           | EIM: Search Events                                |
      | Back Office->Web Events                                                       | EIM: Search Web Events                            |
      | Back Office->Applications                                                     | EIM: Search for Applications                      |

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
      | Administration->Maintenance->Counterpart / FSG Statuses                       | Counterpart / FSG Statuses                                 |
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

      | Application Builder->View All Applications                                    | Application List                                  |
      | Application Builder->New Application                                          | Application : Create                              |
      | Application Builder->Wizards->Section Generator                               | Generate Section                                  |
      | Application Builder->Wizards->Field Generator                                 | Generate Fields                                   |
      | Application Builder->Import Application                                       | Upload                                            |
      | Application Builder->Application Parameters                                   | Application Parameters                            |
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

      | Workflow Configurator->Workflows                                              | Workflow Configurator                             |
      | Workflow Configurator->Import Workflows                                       | Workflow Import/Export                            |
      | Workflow Configurator->Export Workflows                                       | Workflow Configurator                             |
      | Workflow Configurator->Merge Workflows                                        | Workflow Configurator                             |
      | Workflow Configurator->Consistency Checking Tools                             | Consistency Checking Tools                        |

      | Scenario Manager->Scenario Manager                                            | Configurations                                    |
      | Scenario Manager->AML Suspicious Activity                                     |                                                   |
      | Scenario Manager->Shared List Management                                      | AML - Suspicious Activity Configurations          |
      | Scenario Manager->System Log                                                  | System Log                                        |
      | Scenario Manager->Bulk Operations                                             | Scenario Manager - Bulk Operations                |

      | CDD->Risk Model Administration->Risk Models                                   | Risk Model Manager                                |
      | CDD->Risk Model Administration->Risk Model Manager CDD                        | Risk Model Manager                                |
      | CDD->Risk Model Administration->Import Risk Model                             | Import Risk Model                                 |
      | CDD->Risk Model Administration->Export Risk Model                             | Export Risk Model                                 |
      | CDD->CDD Scenario Manager                                                     | Configurations                                    |

      | Services Manager->Services Configuration                                      | Services Manager                                  |
      | Services Manager->Import Configuration                                        | Import Configuration                              |
      | Services Manager->Export Configuration                                        | Services Manager                                  |
      | Services Manager->Send Test Message                                           | Send Real-Time Message                            |
      | Services Manager->Error Log                                                   | Services Manager Error Log                        |
      | Services Manager->Operations->Monitoring Configuration                        | Operations Monitoring Details                     |
      | Services Manager->Operations->Monitoring                                      |                                                   |
      | Services Manager->Acquisition Progress                                        | Acquisition Progress                              |

      | Command And Control->Configuration                                            | Command And Control                               |
      | Command And Control->Export Configuration                                     | Command And Control                               |
      | Command And Control->Import Configuration                                     | Import Configuration                              |
      | Command And Control->Report Builder                                           | Report Builder                                    |
      | Command And Control->Metric Jobs                                              | Metric Populator Jobs                             |














