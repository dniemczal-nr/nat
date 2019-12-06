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

Feature: NetReveal User Roles Access test - Global Admin

  Background:
    Given I open NetReveal Environment
#    When I log into NetReveal as "test_global_admin"
    When I log into NetReveal as "axagcgfcc"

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
      | My Work->Get Next TF Alert                                                |                                                 |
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

      | Application Builder->Import Application                                   | Upload                                          |
      | Application Builder->Reload Applications                                  |                                                 |
      | Application Builder->SQL Test Results                                     | SQL Test Results                                |

      | Workflow Configurator->Import Workflows                                   | Workflow Import/Export                          |
      | Workflow Configurator->Export Workflows                                   | Workflow Configurator                           |
      | Workflow Configurator->Reload Workflows                                   | Workflow Configurator                           |

      | Watchlist Manager->Lists->Standard Lists                                  | Standard List Manager                           |
      | Watchlist Manager->Lists->Worldcheck                                      | Worldcheck List Manager                         |
      | Watchlist Manager->Lists->DowJones PFA                                    | Dow Jones List Manager                          |
      | Watchlist Manager->Lists->Accuity                                         | Accuity List Manager                            |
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
      | Watchlist Manager->Administration->WLM Metrics                            | WLM Metrics                                     |
      | Watchlist Manager->Administration->WLM List Metrics                       | WLM Metrics List Report                         |
      | Watchlist Manager->Administration->WLM Indexes Metrics                    | WLM Metrics                                     |
      | Watchlist Manager->Administration->View Coverage Report                   | WLM Coverage Report                             |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag          | Calculate WLM BO Screening Flag                 |
      | Watchlist Manager->Business Areas->Business Area Listing                  | Business Area Listing                           |
      | Watchlist Manager->Business Areas->Create Business Area                   | Create Business Area                            |
      | Watchlist Manager->Processing->Single Lookup                              | Single Lookup                                   |
      | Watchlist Manager->Processing->Batch Processing                           | Batch Processing                                |
      | Watchlist Manager->Processing->Business Area processing                   | Business Area Processing                        |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                 | Match Exclusion Rules                           |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions             | Recorded Match Exclusions                       |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups                | Match Exclusion Groups                          |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration  | Export Match Exclusion Configuration            |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration  | Export Match Exclusion Configuration            |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration  | Import Match Exclusion Configuration            |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker          | Match Exclusion Rule Checker                    |
      | Watchlist Manager->Ad hoc Lookup                                          | Ad hoc Lookup                                   |
      | Watchlist Manager->Email Admin Table                                      | Email Request Admin Table                       |

      | Scenario Manager->System Log                                              | System Log                                      |
      | Scenario Manager->Bulk Operations                                         | Scenario Manager - Bulk Operations              |

      | Scenario Manager - CDD->Risk Model Administration->Risk Models            | Risk Model Manager                              |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager                              |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model      | Import Risk Model                               |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model      | Export Risk Model                               |
      | Scenario Manager - CDD->Scenario Manager                                  | Configurations                                  |
      | Scenario Manager - CDD->Scenario Manager Java Application                 |                                                 |
      | Scenario Manager - CDD->Shared List Management                            | CDD - Customer Acceptance Configurations        |
      | Scenario Manager - CDD->Refresh                                           | Refresh CDD - Customer Acceptance Configuration |
      | Scenario Manager - CDD->Rescore All                                       | CDD - Rescore All                               |