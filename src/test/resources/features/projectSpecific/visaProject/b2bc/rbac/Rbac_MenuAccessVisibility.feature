#mvn clean verify -Dtags="@VisaNetRevealMenuItemsRBAC" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@VisaNetReveal
@VisaNetRevealSanity
@VisaNetRevealMenuItemsRBAC

Feature: Test of accessibility of NetReveal menu items for B2BC users

  Background:
    Given I open NetReveal Environment

  @VisaB2BCMenuItemsAreAvailableAsExpected
  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    @MenuItems_VisaSanctionManagerUser
    @OOTB_VisaPermissions
    Examples:
      | user            | page                                                       | title                                    | isItemAvailable | isStepActive |
      | test_b2bc_sm_02 | My Work                                                    |                                          | is              | is           |
      | test_b2bc_sm_02 | My Work->Home                                              | Home Page                                | is              | is           |
      | test_b2bc_sm_02 | My Work->My Alerts                                         |                                          | is              | is not       |
      | test_b2bc_sm_02 | My Work->My Alerts->My Active Alerts                       | My Alerts                                | is              | is           |
      | test_b2bc_sm_02 | My Work->My Alerts->Create Alert                           | Create Alert                             | is              | is           |
      | test_b2bc_sm_02 | My Work->Get Next Alert                                    |                                          | is              | is           |
      | test_b2bc_sm_02 | My Work->Get Next TF Alert                                 |                                          | is              | is           |
      | test_b2bc_sm_02 | My Work->Get Next SP Alert                                 |                                          | is              | is           |
      | test_b2bc_sm_02 | My Work->My Cases                                          |                                          | is              | is not       |
      | test_b2bc_sm_02 | My Work->My Cases->My Active Cases                         | My Cases                                 | is              | is           |
      | test_b2bc_sm_02 | My Work->My Cases->Create Case                             | Create Case                              | is              | is           |
      | test_b2bc_sm_02 | My Work->My Minor Groups                                   |                                          | is              | is not       |
      | test_b2bc_sm_02 | My Work->My Minor Groups->My Minor Groups                  | My Minor Groups                          | is              | is           |
      | test_b2bc_sm_02 | My Work->My Minor Groups->Create Minor Group               | Create Minor Group                       | is              | is           |
      | test_b2bc_sm_02 | My Work->My Tasks                                          |                                          | is              | is not       |
      | test_b2bc_sm_02 | My Work->My Tasks->Daily View                              | My Tasks - Daily View                    | is              | is           |
      | test_b2bc_sm_02 | My Work->My Tasks->Weekly View                             | My Tasks - Weekly View                   | is              | is           |
      | test_b2bc_sm_02 | My Work->My Tasks->Overdue                                 | My Tasks - Overdue View                  | is              | is           |
      | test_b2bc_sm_02 | My Work->My Delegated Tasks                                |                                          | is              | is not       |
      | test_b2bc_sm_02 | My Work->My Delegated Tasks->Daily View                    | My Delegated Tasks - Daily View          | is              | is           |
      | test_b2bc_sm_02 | My Work->My Delegated Tasks->Weekly View                   | My Delegated Tasks - Weekly View         | is              | is           |
      | test_b2bc_sm_02 | My Work->My Delegated Tasks->Overdue                       | My Delegated Tasks - Overdue  View       | is              | is           |
      | test_b2bc_sm_02 | My Work->My Notifications                                  |                                          | is              | is not       |
      | test_b2bc_sm_02 | My Work->My Notifications->Inbox                           | Notifications - Inbox                    | is              | is           |
      | test_b2bc_sm_02 | My Work->My Notifications->Sent Items                      | Notifications - Sent Items               | is              | is           |
      | test_b2bc_sm_02 | My Work->My Notifications->Deleted Items                   | Notifications - Deleted Items            | is              | is           |
      | test_b2bc_sm_02 | Group Work                                                 |                                          | is              | is not       |
      | test_b2bc_sm_02 | Group Work->All Alerts                                     | Search Alerts                            | is              | is           |
      | test_b2bc_sm_02 | Group Work->All Cases                                      | Search All Cases                         | is              | is           |
      | test_b2bc_sm_02 | Group Work->All Minor Groups                               | Search Minor Groups                      | is              | is           |
      | test_b2bc_sm_02 | Back Office                                                |                                          | is              | is not       |
      | test_b2bc_sm_02 | Back Office->Subjects                                      |                                          | is              | is not       |
      | test_b2bc_sm_02 | Back Office->Subjects->Customers                           | Search Subjects                          | is              | is           |
      | test_b2bc_sm_02 | Back Office->Subjects->Associated Parties                  | Search Subjects                          | is              | is           |
      | test_b2bc_sm_02 | Back Office->Transactions                                  | Search Transactions                      | is              | is           |
      | test_b2bc_sm_02 | Back Office->Cards                                         | Search Cards                             | is              | is           |
      | test_b2bc_sm_02 | Back Office->Events                                        | Search Events                            | is              | is           |
      | test_b2bc_sm_02 | Back Office->Accounts                                      | Search Accounts                          | is              | is           |
      | test_b2bc_sm_02 | Dashboards                                                 |                                          | is              | is not       |
      | test_b2bc_sm_02 | Dashboards->Alerts Dashboard                               | Alerts Dashboard                         | is              | is           |
      | test_b2bc_sm_02 | Dashboards->Cases Dashboard                                | Cases Dashboard                          | is              | is           |
      | test_b2bc_sm_02 | Dashboards->Customer Risk Dashboard                        | Customer Risk  Dashboard                 | is              | is           |
      | test_b2bc_sm_02 | Dashboards->ML Dashboard                                   | Model Results Comparison - Mode: PASSIVE | is              | is           |
      | test_b2bc_sm_02 | Administration->Queuing and Routing                        |                                          | is              | is not       |
      | test_b2bc_sm_02 | Administration->Queuing and Routing->Manage Queues         | Manage Queues                            | is              | is           |
      | test_b2bc_sm_02 | Administration->Queuing and Routing->Manage Subscribers    | Manage Subscribers                       | is              | is           |
      | test_b2bc_sm_02 | Administration->Queuing and Routing->Manage Workflow Rules | Manage Rules                             | is              | is           |
      | test_b2bc_sm_02 | Administration->Queuing and Routing->Manage Expressions    | Manage Expressions                       | is              | is           |
      | test_b2bc_sm_02 | Administration->Queuing and Routing->Reload Configuration  |                                          | is              | is not       |

    @MenuItems_SanctionAnalystUser
    @OOTB_Permissions
    Examples:
      | user            | page                                               | title               | isItemAvailable | isStepActive |
      | test_b2bc_sa_01 | My Work                                            |                     | is              | is           |
      | test_b2bc_sa_01 | My Work->Home                                      | Home Page           | is              | is           |
      | test_b2bc_sa_01 | My Work->My Alerts                                 |                     | is              | is not       |
      | test_b2bc_sa_01 | My Work->My Alerts->My Active Alerts               | My Alerts           | is              | is           |
      | test_b2bc_sa_01 | My Work->My Alerts->Create Alert                   | Create Alert        | is              | is           |
      | test_b2bc_sa_01 | My Work->Get Next Alert                            |                     | is              | is           |
      | test_b2bc_sa_01 | My Work->Get Next TF Alert                         |                     | is              | is           |
      | test_b2bc_sa_01 | My Work->Get Next SP Alert                         |                     | is              | is           |
      | test_b2bc_sa_01 | My Work->My Tasks                                  |                     | is              | is not       |
      | test_b2bc_sa_01 | My Work->My Tasks->Daily View                      | My Tasks            | is              | is           |
      | test_b2bc_sa_01 | My Work->My Tasks->Weekly View                     | My Tasks            | is              | is           |
      | test_b2bc_sa_01 | My Work->My Tasks->Overdue                         | My Tasks            | is              | is           |
      | test_b2bc_sa_01 | My Work->My Notifications                          |                     | is              | is not       |
      | test_b2bc_sa_01 | My Work->My Notifications->Inbox                   | Notifications       | is              | is           |
      | test_b2bc_sa_01 | My Work->My Notifications->Sent Items              | Notifications       | is              | is           |
      | test_b2bc_sa_01 | My Work->My Notifications->Deleted Items           | Notifications       | is              | is           |
      | test_b2bc_sa_01 | Group Work->All Alerts                             | Search Alerts       | is              | is           |
      | test_b2bc_sa_01 | Back Office                                        |                     | is              | is not       |
      | test_b2bc_sa_01 | Back Office->Subjects                              |                     | is              | is not       |
      | test_b2bc_sa_01 | Back Office->Subjects->Customers                   | Search Subjects     | is              | is not       |
      | test_b2bc_sa_01 | Back Office->Subjects->Associated Parties          | Search Subjects     | is              | is           |
      | test_b2bc_sa_01 | Back Office->Transactions                          | Search Transactions | is              | is           |
      | test_b2bc_sa_01 | Back Office->Cards                                 | Search Cards        | is              | is not       |
      | test_b2bc_sa_01 | Back Office->Events                                | Search Events       | is              | is           |
      | test_b2bc_sa_01 | Back Office->Accounts                              | Search Accounts     | is              | is           |
      | test_b2bc_sa_01 | Administration->Queuing and Routing                |                     | is              | is not       |
      | test_b2bc_sa_01 | Administration->Queuing and Routing->Manage Queues | Manage Queues       | is              | is           |

    @MenuItems_QA/QCRole
    @OOTB_Permissions
    Examples:
      | user            | page                                                           | title                       | isItemAvailable | isStepActive |
      | test_b2bc_qa_01 | Group Work                                                     |                             | is              | is not       |
      | test_b2bc_qa_01 | Group Work->All Alerts                                         | Search Alerts               | is              | is           |
      | test_b2bc_qa_01 | Group Work->All Cases                                          | Search All Cases            | is              | is           |
      | test_b2bc_qa_01 | Back Office                                                    |                             | is              | is not       |
      | test_b2bc_qa_01 | Back Office->Subjects                                          |                             | is              | is not       |
      | test_b2bc_qa_01 | Back Office->Subjects->Customers                               | Search Subjects             | is              | is           |
      | test_b2bc_qa_01 | Back Office->Subjects->Associated Parties                      | Search Subjects             | is              | is not       |
      | test_b2bc_qa_01 | Back Office->Transactions                                      | Search Transactions         | is              | is           |
      | test_b2bc_qa_01 | Back Office->Cards                                             | Search Cards                | is              | is           |
      | test_b2bc_qa_01 | Back Office->Events                                            | Search Events               | is              | is           |
      | test_b2bc_qa_01 | Back Office->Accounts                                          | Search Accounts             | is              | is           |
      | test_b2bc_qa_01 | Dashboards->Alerts Dashboard                                   | Alerts Dashboard            | is              | is           |
      | test_b2bc_qa_01 | Dashboards->Cases Dashboard                                    | Cases Dashboard             | is              | is           |
      | test_b2bc_qa_01 | Dashboards->Detection Dashboard                                | Detection Dashboard         | is              | is           |
      | test_b2bc_qa_01 | Dashboards->Fraud Detection Dashboard                          | Fraud Detection Dashboard   | is              | is           |
      | test_b2bc_qa_01 | Administration                                                 |                             | is              | is not       |
      | test_b2bc_qa_01 | Administration->Auditing                                       |                             | is              | is not       |
      | test_b2bc_qa_01 | Administration->Auditing->Audit Log Search                     | Audit Log Search            | is              | is           |
      | test_b2bc_qa_01 | Watchlist Manager->Administration->Detection Algorithm Manager | Detection Algorithm Manager | is              | is           |
      | test_b2bc_qa_01 | Command And Control                                            |                             | is              | is not       |
      | test_b2bc_qa_01 | Command And Control->Report Builder                            | Report Builder              | is              | is           |

    @MenuItems_VisaComplianceBusinessAdministratorUser
    @OOTB_Permissions
    Examples:
      | user             | page                                                       | title                                | isItemAvailable | isStepActive |
      | test_b2bc_cba_01 | Administration                                             |                                      | is              | is not       |
      | test_b2bc_cba_01 | Administration->Authentication->Users                      | Users                                | is              | is           |
      | test_b2bc_cba_01 | Administration->Authentication->Create User                | Create User                          | is              | is           |
      | test_b2bc_cba_01 | Administration->Authentication->Groups                     | Groups                               | is              | is           |
      | test_b2bc_cba_01 | Administration->Authentication->Create Group               | Create Group                         | is              | is           |
      | test_b2bc_cba_01 | Administration->Authentication->LDAP Servers               | LDAP Server List                     | is              | is           |
      | test_b2bc_cba_01 | Administration->Authorisation->Roles                       | Roles                                | is              | is           |
      | test_b2bc_cba_01 | Administration->Authorisation->Domains                     | Domains                              | is              | is           |
      | test_b2bc_cba_01 | Administration->Authorisation->Organizational Units        | Organizational Units                 | is              | is           |
      | test_b2bc_cba_01 | Administration->Auditing->Audit Log Search                 | Audit Log Search                     | is              | is           |
      | test_b2bc_cba_01 | Administration->Auditing->Audit Configuration              | Audit Configuration                  | is              | is           |
      | test_b2bc_cba_01 | Administration->Auditing->User Summary                     | User Summary                         | is              | is           |
      | test_b2bc_cba_01 | Administration->Auditing->Permission Analysis              | Permission Analysis                  | is              | is           |
      | test_b2bc_cba_01 | Administration->Auditing->Role Analysis                    | Role Analysis                        | is              | is           |
      | test_b2bc_cba_01 | Administration->Session Management->Active Sessions        | Active Sessions                      | is              | is           |
      | test_b2bc_cba_01 | Administration->Session Management->Session Parameters     | Session Parameters                   | is              | is           |
      | test_b2bc_cba_01 | Administration->Queuing and Routing->Manage Queues         | Manage Queues                        | is              | is           |
      | test_b2bc_cba_01 | Administration->Queuing and Routing->Manage Subscribers    | Manage Subscribers                   | is              | is           |
      | test_b2bc_cba_01 | Administration->Queuing and Routing->Manage Workflow Rules | Manage Rules                         | is              | is           |
      | test_b2bc_cba_01 | Administration->Queuing and Routing->Manage Expressions    | Manage Expressions                   | is              | is           |
      | test_b2bc_cba_01 | Administration->Queuing and Routing->Import Configuration  | Import Workflow Rules Configuration  | is              | is           |
      | test_b2bc_cba_01 | Administration->Queuing and Routing->Export Configuration  | Export Configuration                 | is              | is           |
      | test_b2bc_cba_01 | Workflow Configurator->Workflows                           | Workflow List                        | is              | is           |
      | test_b2bc_cba_01 | Workflow Configurator->Import Workflows                    | Workflow Import/Export               | is              | is           |
      | test_b2bc_cba_01 | Workflow Configurator->Export Workflows                    | Workflow Export                      | is              | is           |
      | test_b2bc_cba_01 | Workflow Configurator->Merge Workflows                     | Workflow Merge                       | is              | is           |
      | test_b2bc_cba_01 | Workflow Configurator->Reload Workflows                    |                                      | is              | is           |
      | test_b2bc_cba_01 | Workflow Configurator->Consistency Checking Tools          | Consistency Checking Tools           | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager->Scenario Manager                         | Configurations                       | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager->Scenario Manager Lists                   | Top Level Configurations             | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager->System Log                               | System Log                           | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager->Bulk Operations                          | SM Bulk Operations - List Operations | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager - IETWLMSP->Scenario Manager              | Configurations                       | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager - IETWLMSP->Shared List Management        | Sanctions & PEP Configurations       | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager - IETWLMSP->System Log                    | System Log                           | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager - IETWLMSP->Bulk Operations               | SM Bulk Operations - List Operations | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager - IETWLMTF->Scenario Manager              | Configurations                       | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager - IETWLMTF->Shared List Management        | Transaction Filtering Configurations | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager - IETWLMTF->System Log                    | System Log                           | is              | is           |
      | test_b2bc_cba_01 | Scenario Manager - IETWLMTF->Bulk Operations               | SM Bulk Operations - List Operations | is              | is           |

    @MenuItems_VisaReadOnlyRole
    @OOTB_Permissions
    Examples:
      | user            | page                                  | title                     | isItemAvailable | isStepActive |
      | test_b2bc_ro_01 | Group Work->All Cases                 | Search All Cases          | is              | is           |
      | test_b2bc_ro_01 | Group Work->All Alerts                | Search Alerts             | is              | is           |
      | test_b2bc_ro_01 | Dashboards->Alerts Dashboard          | Alerts Dashboard          | is              | is           |
      | test_b2bc_ro_01 | Dashboards->Cases Dashboard           | Cases Dashboard           | is              | is           |
      | test_b2bc_ro_01 | Dashboards->Detection Dashboard       | Detection Dashboard       | is              | is           |
      | test_b2bc_ro_01 | Dashboards->Fraud Detection Dashboard | Fraud Detection Dashboard | is              | is           |
