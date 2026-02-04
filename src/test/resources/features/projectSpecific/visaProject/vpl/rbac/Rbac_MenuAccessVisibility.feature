#mvn clean verify -Dtags="@VisaNetRevealMenuItemsRBAC" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@VisaNetReveal
@VisaNetRevealSanity
@VisaNetRevealMenuItemsRBAC

Feature: Test of accessibility of NetReveal menu items for VPL users

  Background:
    Given I open NetReveal Environment

  @VisaMenuItemsAreAvailableAsExpected
  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    @MenuItems_VisaSanctionManagerUser
    @OOTB_VisaPermissions
    Examples:
      | user           | page                                                         | title                             | isItemAvailable | isStepActive |
      | test_vpl_sm_01 | My Work->Home                                                | Home Page                         | is              | is           |
      | test_vpl_sm_01 | My Work->My Alerts->My Active Alerts                         | My Alerts - Generic View          | is              | is           |
      | test_vpl_sm_01 | My Work->My Cases->My Active Cases                           | My Cases                          | is              | is           |
      | test_vpl_sm_01 | My Work->My Tasks->Daily View                                | My Tasks - Daily View             | is              | is           |
      | test_vpl_sm_01 | My Work->My Tasks->Weekly View                               | My Tasks - Weekly View            | is              | is           |
      | test_vpl_sm_01 | My Work->My Tasks->Overdue                                   | My Tasks - Overdue View           | is              | is           |
      | test_vpl_sm_01 | My Work->My Delegated Tasks->Daily View                      | My Delegated Tasks - Daily View   | is              | is           |
      | test_vpl_sm_01 | My Work->My Delegated Tasks->Weekly View                     | My Delegated Tasks - Weekly View  | is              | is           |
      | test_vpl_sm_01 | My Work->My Delegated Tasks->Overdue                         | My Delegated Tasks - Overdue View | is              | is           |
      | test_vpl_sm_01 | My Work->My Notifications->Inbox                             | Notifications - Inbox             | is              | is           |
      | test_vpl_sm_01 | My Work->My Notifications->Sent Items                        | Notifications - Sent Items        | is              | is           |
      | test_vpl_sm_01 | My Work->My Notifications->Deleted Items                     | Notifications - Deleted Items     | is              | is           |
      | test_vpl_sm_01 | Group Work->All Alerts                                       | Search Alerts - Generic View      | is              | is           |
      | test_vpl_sm_01 | Group Work->All Cases                                        | Search All Cases                  | is              | is           |
      | test_vpl_sm_01 | Group Work->All Minor Groups                                 | Search Minor Groups               | is              | is           |
      | test_vpl_sm_01 | Back Office->Subjects->Customers                             | Search Subjects                   | is              | is           |
      | test_vpl_sm_01 | Back Office->Subjects->Associated Parties                    | Search Subjects                   | is              | is not       |
      | test_vpl_sm_01 | Back Office->Transactions                                    | Search Transactions               | is              | is           |
      | test_vpl_sm_01 | Back Office->Cards                                           | Search Cards                      | is              | is           |
      | test_vpl_sm_01 | Back Office->Events                                          | Search Events                     | is              | is           |
      | test_vpl_sm_01 | Administration->Queuing and Routing->Manage Queues           | Manage Queues                     | is              | is           |
      | test_vpl_sm_01 | Administration->Queuing and Routing->Manage Subscribers      | Manage Subscribers                | is              | is           |
      | test_vpl_sm_01 | Administration->Queuing and Routing->Manage Workflow Rules   | Manage Rules                      | is              | is           |
      | test_vpl_sm_01 | Administration->Queuing and Routing->Manage Expressions      | Manage Expressions                | is              | is           |
      | test_vpl_sm_01 | Administration->Queuing and Routing->Reload Configuration    | Home Page                         | is              | is           |

    @MenuItems_SanctionAnalystUserRole
    @OOTB_Permissions
    Examples:
      | user           | page                                                                     | title                                    | isItemAvailable | isStepActive |
      | test_vpl_sa_01 | Back Office->Subjects->Customers                                         | Search Subjects                          | is              | is not       |
      | test_vpl_sa_01 | Back Office->Subjects->Associated Parties                                | Search Subjects                          | is              | is           |
      | test_vpl_sa_01 | Back Office->Transactions                                                | Search Transactions                      | is              | is           |
      | test_vpl_sa_01 | Back Office->Cards                                                       | Search Cards                             | is              | is not       |
      | test_vpl_sa_01 | Back Office->Events                                                      | Search Events                            | is              | is           |
      | test_vpl_sa_01 | Back Office->Accounts                                                    | Search Accounts                          | is              | is           |

    @MenuItems_QA/QCRole
    @OOTB_Permissions
    Examples:
      | user           | page                                                                     | title                                    | isItemAvailable | isStepActive |
      | test_vpl_qa_01 | Back Office->Subjects->Customers                                         | Search Subjects                          | is              | is           |
      | test_vpl_qa_01 | Back Office->Subjects->Associated Parties                                | Search Subjects                          | is              | is not       |
      | test_vpl_qa_01 | Back Office->Transactions                                                | Search Transactions                      | is              | is           |
      | test_vpl_qa_01 | Back Office->Cards                                                       | Search Cards                             | is              | is           |
      | test_vpl_qa_01 | Back Office->Events                                                      | Search Events                            | is              | is           |
      | test_vpl_qa_01 | Back Office->Accounts                                                    | Search Accounts                          | is              | is           |
      | test_vpl_qa_01 | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is              | is           |
      | test_vpl_qa_01 | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is              | is not       |
      | test_vpl_qa_01 | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is              | is           |
      | test_vpl_qa_01 | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |

    @MenuItems_VisaComplianceBusinessAdministratorUser
    @OOTB_Permissions
    Examples:
      | user            | page                                                                     | title                                    | isItemAvailable | isStepActive |
      | test_vpl_cba_01 | Administration->Authentication->Users                                    | Users                                    | is              | is           |
      | test_vpl_cba_01 | Administration->Authentication->Create User                              | Create User                              | is              | is           |
      | test_vpl_cba_01 | Administration->Authentication->Groups                                   | Groups                                   | is              | is           |
      | test_vpl_cba_01 | Administration->Authentication->Create Group                             | Create Group                             | is              | is           |
      | test_vpl_cba_01 | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is              | is           |
      | test_vpl_cba_01 | Administration->Authorisation->Roles                                     | Roles                                    | is              | is           |
      | test_vpl_cba_01 | Administration->Authorisation->Domains                                   | Domains                                  | is              | is           |
      | test_vpl_cba_01 | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is              | is           |
      | test_vpl_cba_01 | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is              | is           |
      | test_vpl_cba_01 | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is              | is           |
      | test_vpl_cba_01 | Administration->Auditing->User Summary                                   | User Summary                             | is              | is           |
      | test_vpl_cba_01 | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is              | is           |
      | test_vpl_cba_01 | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is              | is           |
      | test_vpl_cba_01 | Administration->Session Management->Active Sessions                      | Active Sessions                          | is              | is           |
      | test_vpl_cba_01 | Administration->Session Management->Session Parameters                   | Session Parameters                       | is              | is           |
      | test_vpl_cba_01 | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is              | is           |
      | test_vpl_cba_01 | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is              | is           |
      | test_vpl_cba_01 | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is              | is           |
      | test_vpl_cba_01 | Administration->Maintenance->Branches                                    | Branches                                 | is              | is           |
      | test_vpl_cba_01 | Administration->Maintenance->Countries                                   | Countries                                | is              | is           |
      | test_vpl_cba_01 | Administration->Maintenance->Currencies                                  | Currencies                               | is              | is           |
      | test_vpl_cba_01 | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is              | is           |
      | test_vpl_cba_01 | Administration->Maintenance->Customer Types                              | Customer Types                           | is              | is           |
      | test_vpl_cba_01 | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is              | is           |
      | test_vpl_cba_01 | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is              | is           |
      | test_vpl_cba_01 | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is              | is           |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                            | is              | is           |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                       | is              | is           |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                             | is              | is           |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                       | is              | is           |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration      | is              | is           |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Export Configuration                | Export Configuration                     | is              | is           |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Reload Configuration                |                                          | is              | is not       |
      | test_vpl_cba_01 | Workflow Configurator->Workflows                                         | Workflow List                            | is              | is           |
      | test_vpl_cba_01 | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is              | is           |
      | test_vpl_cba_01 | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is              | is           |
      | test_vpl_cba_01 | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is              | is           |
      | test_vpl_cba_01 | Workflow Configurator->Reload Workflows                                  |                                          | is              | is           |
      | test_vpl_cba_01 | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager                   | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager                     | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is              | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is              | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is              | is           |
#      | test_vpl_cba_01 | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is              | is           |
#      | test_vpl_cba_01 | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing results        | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | Reload Match Exclusion Configuration     | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is              | is           |
      | test_vpl_cba_01 | Scenario Manager->Scenario Manager                                       | Configurations                           | is              | is           |
      | test_vpl_cba_01 | Scenario Manager->Scenario Manager Lists                                 | Top Level Configurations                 | is              | is           |
      | test_vpl_cba_01 | Scenario Manager->System Log                                             | System Log                               | is              | is           |
      | test_vpl_cba_01 | Scenario Manager->Bulk Operations                                        | SM Bulk Operations - List Operations     | is              | is           |
      | test_vpl_cba_01 | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is              | is           |
      | test_vpl_cba_01 | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is              | is           |
      | test_vpl_cba_01 | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is              | is           |
      | test_vpl_cba_01 | Scenario Manager - IETWLMSP->Bulk Operations                             | SM Bulk Operations - List Operations     | is              | is           |
      | test_vpl_cba_01 | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is              | is           |
      | test_vpl_cba_01 | Scenario Manager - IETWLMTF->Shared List Management                      | Transaction Filtering Configurations     | is              | is           |
      | test_vpl_cba_01 | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is              | is           |
      | test_vpl_cba_01 | Scenario Manager - IETWLMTF->Bulk Operations                             | SM Bulk Operations - List Operations     | is              | is           |
      | test_vpl_cba_01 | Services Manager->Services Configuration                                 | Services Manager - Sequence List         | is              | is           |
      | test_vpl_cba_01 | Services Manager->Import Configuration                                   | Import Configuration                     | is              | is           |
      | test_vpl_cba_01 | Services Manager->Export Configuration                                   | Services Manager - Export                | is              | is           |
      | test_vpl_cba_01 | Services Manager->Reload Configuration                                   |                                          | is              | is not       |
      | test_vpl_cba_01 | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is              | is           |
      | test_vpl_cba_01 | Services Manager->Error Log                                              | Services Manager Error Log - List        | is              | is           |
      | test_vpl_cba_01 | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is              | is           |
      | test_vpl_cba_01 | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is              | is           |

    @MenuItems_VisaReadOnlyRole
    @OOTB_Permissions
    Examples:
      | user           | page                                                                     | title                                    | isItemAvailable | isStepActive |
      | test_vpl_ro_01 | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | test_vpl_ro_01 | Group Work->All Alerts                                                   | Search Alerts - Generic View             | is              | is           |
      | test_vpl_ro_01 | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is              | is           |
      | test_vpl_ro_01 | Dashboards->Cases Dashboard                                              | Cases Dashboard                          | is              | is           |
      | test_vpl_ro_01 | Dashboards->Detection Dashboard                                          | Detection Dashboard                      | is              | is           |
      | test_vpl_ro_01 | Dashboards->Fraud Detection Dashboard                                    | Fraud Detection Dashboard                | is              | is           |

    @MenuItems_VisaVPLBusinessAdministratorRole
    @OOTB_Permissions
    Examples:
      | user           | page                                                                     | title                                    | isItemAvailable | isStepActive |
      | test_vpl_ba_01 | Command And Control->Configuration                                       | Command And Control - Channel List       | is              | is           |
      | test_vpl_ba_01 | Command And Control->Export Configuration                                | Command And Control - Export             | is              | is           |
      | test_vpl_ba_01 | Command And Control->Import Configuration                                | Import Configuration                     | is              | is           |
      | test_vpl_ba_01 | Command And Control->Reload Configuration                                |                                          | is              | is not       |
      | test_vpl_ba_01 | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |
      | test_vpl_ba_01 | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is              | is           |
