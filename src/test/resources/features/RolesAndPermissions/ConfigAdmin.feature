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

Feature: NetReveal User Roles Access test - Config Admin

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "axagcgfcc"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                                                                      | title                                           |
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

      | Watchlist Manager->Administration->Text Normalization Rule Sets           | Normalization Rule Sets                         |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules   | Text Normalization Data Source Rules            |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules    | Text Normalization Watch List Rules             |
      | Watchlist Manager->Administration->Text Normalization Test                | Text Normalization Test                         |

      | Scenario Manager->System Log                                              | System Log                                      |
      | Scenario Manager->Bulk Operations                                         | Scenario Manager - Bulk Operations              |

      | Scenario Manager - AML Insurance->Scenario Manager                        | Configurations                                  |
      | Scenario Manager - AML Insurance->Scenario Manager Java Application       |                                                 |
      | Scenario Manager - AML Insurance->Shared List Management                  | AML - Insurance Configurations                  |
      | Scenario Manager - AML Insurance->Refresh                                 |                                                 |

      | Scenario Manager - CDD->Risk Model Administration->Risk Models            | Risk Model Manager                              |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager                              |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model      | Import Risk Model                               |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model      | Export Risk Model                               |
      | Scenario Manager - CDD->Scenario Manager                                  | Configurations                                  |
      | Scenario Manager - CDD->Scenario Manager Java Application                 |                                                 |
      | Scenario Manager - CDD->Shared List Management                            | CDD - Customer Acceptance Configurations        |
      | Scenario Manager - CDD->Refresh                                           | Refresh CDD - Customer Acceptance Configuration |
      | Scenario Manager - CDD->Rescore All                                       | CDD - Rescore All                               |


  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "europeconfigadmin"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                                                                      | title                                           |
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

      | Watchlist Manager->Administration->Text Normalization Rule Sets           | Normalization Rule Sets                         |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules   | Text Normalization Data Source Rules            |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules    | Text Normalization Watch List Rules             |
      | Watchlist Manager->Administration->Text Normalization Test                | Text Normalization Test                         |

      | Scenario Manager->System Log                                              | System Log                                      |
      | Scenario Manager->Bulk Operations                                         | Scenario Manager - Bulk Operations              |

      | Scenario Manager - AML Insurance->Scenario Manager                        | Configurations                                  |
      | Scenario Manager - AML Insurance->Scenario Manager Java Application       |                                                 |
      | Scenario Manager - AML Insurance->Shared List Management                  | AML - Insurance Configurations                  |
      | Scenario Manager - AML Insurance->Refresh                                 |                                                 |

      | Scenario Manager - CDD->Risk Model Administration->Risk Models            | Risk Model Manager                              |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager                              |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model      | Import Risk Model                               |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model      | Export Risk Model                               |
      | Scenario Manager - CDD->Scenario Manager                                  | Configurations                                  |
      | Scenario Manager - CDD->Scenario Manager Java Application                 |                                                 |
      | Scenario Manager - CDD->Shared List Management                            | CDD - Customer Acceptance Configurations        |
      | Scenario Manager - CDD->Refresh                                           | Refresh CDD - Customer Acceptance Configuration |
      | Scenario Manager - CDD->Rescore All                                       | CDD - Rescore All                               |