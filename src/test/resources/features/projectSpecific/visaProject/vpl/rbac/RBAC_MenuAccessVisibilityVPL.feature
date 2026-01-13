#mvn clean verify -Dtags="@NetRevealMenuItems" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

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
      | user  | page                                                                                | title                                   | isItemAvailable | isStepActive |
                 #VPL Manager Role
                       #My Work
      | test_vpl_sm_01  | My Work->Home                                                           | Home Page                                | is              | is not       |
                  # My Alerts
      #| test_vpl_sm_01 | My Work->My Alerts                                                       |                                          | is              | is not       |
      | test_vpl_sm_01 | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is              | is           |
      | test_vpl_sm_01 | My Work->My Alerts->Create Alert                                         | Create Alert                             | is              | is           |
                              # My Cases
      #| test_vpl_sm_01 | My Work->My Cases                                                        |                                          | is not          | is not       |
      | test_vpl_sm_01 | My Work->My Cases->My Active Cases                                       | My Cases                                 | is              | is        |
      | test_vpl_sm_01 | My Work->My Cases->Create Case                                           | Create Case                              | is              | is        |
                    # My Minor Groups
      #| test_vpl_sm_01 | My Work->My Minor Groups                                                 |                                          | is not          | is not       |
      #| test_vpl_sm_01 | My Work->My Minor Groups->My Minor Groups                                | Search Minor Groups                          | is           | is       |
      | test_vpl_sm_01 | Group Work->All Minor Groups                                              | Search  Minor Groups                       | is           | is        |

                   # My Tasks
      #| test_vpl_sm_01 | My Work->My Tasks                                                        |                                          | is              | is not       |
      | test_vpl_sm_01 | My Work->My Tasks->Daily View                                            | My Tasks                                 | is              | is           |
      | test_vpl_sm_01 | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is              | is           |
      | test_vpl_sm_01 | My Work->My Tasks->Overdue                                               | My Tasks                                 | is              | is           |
                     #My Delegated Task
     # | test_vpl_sm_01 | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is not          | is not       |
      | test_vpl_sm_01 | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is           | is not       |
      | test_vpl_sm_01 | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is           | is not       |

                      # My Notifications
     # | test_vpl_sm_01 | My Work->My Notifications                                                |                                          | is              | is not       |
      | test_vpl_sm_01 | My Work->My Notifications->Inbox                                         | Notifications                            | is              | is            |
      | test_vpl_sm_01 | My Work->My Notifications->Sent Items                                    | Notifications                            | is              | is           |
      | test_vpl_sm_01 | My Work->My Notifications->Deleted Items                                 | Notifications                            | is              | is           |
                                    #Group Work
     # | test_vpl_sm_01 | Group Work                                                               |                                          | is              | is not       |
      | test_vpl_sm_01 | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_vpl_sm_01 | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | test_vpl_sm_01 | Group Work->All Minor Group                                              | Search Minor Groups                     | is              | is           |

                              #Back Office
                  # Subjects
     # | test_vpl_sm_01 | Back Office                                                              |                                          | is              | is not       |
      | test_vpl_sm_01 | Back Office->Subjects->Customers                                         | Search Subjects                          | is              | is           |
      | test_vpl_sm_01 | Back Office->Subjects->Associated Parties                                | Search Subjects                          | is              | is           |
      | test_vpl_sm_01 | Back Office->Transactions                                                | Search Transactions                      | is              | is           |
      | test_vpl_sm_01 | Back Office->Cards                                                       | Search Cards                             | is              | is           |
      | test_vpl_sm_01 | Back Office->Events                                                      | Search Events                            | is              | is        |
      | test_vpl_sm_01 | Back Office->Accounts                                                    | Search Accounts                          | is              | is           |

                       # Queuing and Routing
      #| test_vpl_sm_01 | Administration->Queuing and Routing                                      |                                          | is              | is        |
      | test_vpl_sm_01 | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                            | is              | is        |
      | test_vpl_sm_01 | Administration->Queuing and Routing->Manage Subscribers                                     |                                          | is              | is        |
      | test_vpl_sm_01 | Administration->Queuing and Routing->Manage Workflow Rules                       | Manage Rules                            | is              | is        |
      | test_vpl_sm_01 | Administration->Queuing and Routing->Manage Expressions                                      |                                          | is              | is        |
      | test_vpl_sm_01 | Administration->Queuing and Routing->Reload Configuration                       | Home Page                            | is              | is        |
    @123
    @MenuItems_SanctionAnalystUserRole
    @OOTB_Permissions
    Examples:
      | user  | page                                                                     | title                                    | isItemAvailable | isStepActive |
                 #VPL Analyst Role
                             #Back Office
                  # Subjects
     # | test_vpl_sa_01 | Back Office                                                              |                                          | is              | is not       |
      | test_vpl_sa_01 | Back Office->Subjects->Customers                                         | Search Subjects                          | is              | is           |
      | test_vpl_sa_01 | Back Office->Subjects->Associated Parties                                | Search Subjects                          | is              | is           |
      | test_vpl_sa_01 | Back Office->Transactions                                                | Search Transactions                      | is              | is           |
      | test_vpl_sa_01 | Back Office->Cards                                                       | Search Cards                             | is              | is           |
      | test_vpl_sa_01 | Back Office->Events                                                      | Search Events                            | is         | is      |
      | test_vpl_sa_01 | Back Office->Accounts                                                    | Search Accounts                          | is              | is           |

                       # Help
    #  | test_vpl_sa_01 | Help->Documentation Center                                  |                        SymphonyAI                  | is              | is not       |
    #  | test_vpl_sa_01 | Help->About                      | About NetReveal                     | is not       | is not   |

    @MenuItems_QA/QCRole
    @OOTB_Permissions
    Examples:
      | user  | page                                                                     | title                                    | isItemAvailable | isStepActive |
                 #VPL QA/QC Role
                            #Back Office
                  # Subjects
     # | test_vpl_qa_01 | Back Office                                                              |                                          | is              | is not       |
      | test_vpl_qa_01 | Back Office->Subjects->Customers                                         | Search Subjects                          | is              | is           |
      | test_vpl_qa_01 | Back Office->Subjects->Associated Parties                                | Search Subjects                          | is              | is           |
      | test_vpl_qa_01 | Back Office->Transactions                                                | Search Transactions                      | is              | is           |
      | test_vpl_qa_01 | Back Office->Cards                                                       | Search Cards                             | is              | is           |
      | test_vpl_qa_01 | Back Office->Events                                                      | Search Events                            | is not          | is not       |
      | test_vpl_qa_01 | Back Office->Accounts                                                    | Search Accounts                          | is              | is           |
      #Dashboard
      | test_vpl_qa_01 | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is not          | is not       |
      | test_vpl_qa_01 | Dashboards->Sanction & PEP MIS Alerts                                    | Sanction & PEP MIS                       | is not          | is not       |
      | test_vpl_qa_01 | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is not          | is not       |
             # Auditing
      | test_vpl_qa_01 | Administration->Auditing                                                 |                                          | is not          | is not       |
      | test_vpl_qa_01 | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is not          | is not       |
          #Watchlist Manager
      | test_vpl_qa_01 | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is              | is           |
          #Command And Control
      | test_vpl_sm_01 | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |
                 # Help
    #  | test_vpl_qa_01 | Help->Documentation Center                                  |                        SymphonyAI                  | is              | is not       |
    #  | test_vpl_qa_01 | Help->About                      | About NetReveal                     | is not       | is not   |

    @MenuItems_VisaComplainceBusinessAdministratorUser
    @OOTB_Permissions
    Examples:
      | user  | page                                                                     | title                                    | isItemAvailable | isStepActive |
                 #VPL Complaince Business Administrator Role
         #Administration
      | test_vpl_cba_01 | Administration                                                           |                                          | is              | is not       |
                  # Authentication
    #  | test_vpl_cba_01 | Administration->Authentication                                           |                                          | is              | is not       |
      | test_vpl_cba_01 | Administration->Authentication->Users                                    | Users                                    | is              | is           |
      | test_vpl_cba_01 | Administration->Authentication->Create User                              | Create User                              | is              | is           |
      | test_vpl_cba_01 | Administration->Authentication->Groups                                   | Groups                                   | is              | is           |
      | test_vpl_cba_01 | Administration->Authentication->Create Group                             | Create Group                             | is              | is           |
      | test_vpl_cba_01 | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is              | is           |
                  # Authorisation
    #  | test_vpl_cba_01 | Administration->Authorisation                                            |                                          | is              | is not       |
      | test_vpl_cba_01 | Administration->Authorisation->Roles                                     | Roles                                    | is              | is           |
      | test_vpl_cba_01 | Administration->Authorisation->Domains                                   | Domains                                  | is              | is           |
      | test_vpl_cba_01 | Administration->Authorisation->Organizational Units                       | Organizational Units                     | is              | is           |
                  # Auditing
    #  | test_vpl_cba_01 | Administration->Auditing                                                  |                                          | is              | is not       |
      | test_vpl_cba_01 | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is              | is           |
      | test_vpl_cba_01 | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is              | is           |
      | test_vpl_cba_01 | Administration->Auditing->User Summary                                   | User Summary                             | is              | is           |
      | test_vpl_cba_01 | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is              | is           |
      | test_vpl_cba_01 | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is              | is           |
                  # Session Management
    #  | test_vpl_cba_01 | Administration->Session Management                                       |                                          | is              | is not       |
      | test_vpl_cba_01 | Administration->Session Management->Active Sessions                      | Active Sessions                          | is              | is           |
      | test_vpl_cba_01 | Administration->Session Management->Session Parameters                   | Session Parameters                       | is              | is           |
                                 # Scheduler
      | test_vpl_cba_01 | Administration->Scheduler                                                |                                          | is not          | is not       |
      #| test_vpl_cba_01 | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is not          | is not       |
                 # Maintenance
      | test_vpl_cba_01 | Administration->Maintenance                                              |                                          | is           | is       |
      | test_vpl_cba_01 | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is          | is        |
      | test_vpl_cba_01 | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is          | is        |
      | test_vpl_cba_01 | Administration->Maintenance->Branches                                    | Branches                                 | is           | is        |
      | test_vpl_cba_01 | Administration->Maintenance->Countries                                   | Countries                                | is          | is        |
      | test_vpl_cba_01 | Administration->Maintenance->Currencies                                  | Currencies                               | is           | is        |
      | test_vpl_cba_01 | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is           | is        |
      | test_vpl_cba_01 | Administration->Maintenance->Customer Types                              | Customer Types                           | is           | is        |
      | test_vpl_cba_01 | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is           | is        |
      | test_vpl_cba_01 | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is           | is       |
      | test_vpl_cba_01 | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is           | is        |

                   # Queuing and Routing
    #  | test_vpl_cba_01 | Administration->Queuing and Routing                                      |                                          | is              | is not       |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                       | is        | is    |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                  | is       | is   |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                        | is      | is    |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                  | is       | is    |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration | is        | is   |
      | test_vpl_cba_01 | Administration->Queuing and Routing->Export Configuration                | Export Configuration                | is       | is   |
      | admin | Administration->Queuing and Routing->Reload Configuration                | Export Configuration                | is not       | is    |
                 #Workflow Configurator
    #  | test_vpl_cba_01 | Workflow Configurator                                                    |                                          | is              | is not       |
      | test_vpl_cba_01 | Workflow Configurator->Workflows                                         | Workflow List                            | is              | is           |
      | test_vpl_cba_01 | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is              | is           |
      | test_vpl_cba_01 | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is              | is           |
      | test_vpl_cba_01 | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is              | is           |
      | test_vpl_cba_01 | Workflow Configurator->Reload Workflows                                  |                                          | is              | is           |
      | test_vpl_cba_01 | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is              | is           |
                    #Watchlist Manager
                  # Lists
      | test_vpl_cba_01 | Watchlist Manager->Lists                                                 |                                          | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Lists->Standard Lists                                 | Standard List Manager                    | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Lists->Worldcheck                                     | Worldcheck List Manager                  | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Lists->DowJones PFA                                   | Dow Jones List Manager     | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Lists->Accuity                                        | Accuity List Manager - Select List       | is not          | is not       |
             # Administration
      | test_vpl_cba_01 | Watchlist Manager->Administration                                        |                                          | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->WLM Indexes Metrics                   | WLM Metrics                              | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->WLM List Metrics                      | WLM Metrics List Report                  | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Model Repository                      | Model Repository                         | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Data Source Manager                   | DataSource Manager                       | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Data Source Checks                    | Detection Check Manager                  | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Data Labels                           | Data Label Manager                       | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Detection Algorithm Manager           | Detection Algorithm Manager              | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Export WLM config                     | Export WLM Configuration                 | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Import WLM config                     | Import WLM Configuration                 | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Check Reason Manager                  | Check Reason Manager                     | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Text Normalization Rule Sets          | Normalization Rule Sets                  | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Text Normalization Data Source Rules  | Text Normalization Data Source Rules     | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Text Normalization Watch List Rules   | Text Normalization Watch List Rules      | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Text Normalization Test               | Text Normalization Test                  | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->Normalization Manager                 | Normalization Manager                    | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->View Coverage Report                  | WLM Coverage Report                      | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | Calculate BO WLM Screening Flag          | is not          | is not       |
                 # Business Areas
      | test_vpl_cba_01 | Watchlist Manager->Business Areas->Business Area Listing                 | Business Area Listing                    | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Business Areas->Create Business Area                  | Create Business Area                     | is not          | is not       |
           # Processing
      | test_vpl_cba_01 | Watchlist Manager->Processing->Single Lookup                             | Single Lookup                            | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Processing->Batch Processing                          | Batch Processing                         | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Processing->Business Area processing                  | Business Area Processing                 | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Processing->WLM Validation->WLM Validation Processing | WLM Validation processing                | is              | is           |
      | test_vpl_cba_01 | Watchlist Manager->Processing->WLM Validation->WLM Validation Results    | WLM Validation processing                | is              | is           |
                     # Match Exclusion
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | Match Exclusion Rules                    | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | Recorded Match Exclusions                | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | Match Exclusion Groups                   | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration |                                          | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | Export Match Exclusion Configuration     | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | Import Match Exclusion Configuration     | is not          | is not       |
      | test_vpl_cba_01 | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | Match Exclusion Rule Checker             | is not          | is not       |
                  # Synonyms
     # | test_vpl_cba_01 | Watchlist Manager->Synonyms->Ad hoc Lookup                       | Synonym Rules                            | is not          | is not       |
      #| test_vpl_cba_01 | Watchlist Manager->Synonyms->Email Admin Table                             | Import Synonyms Configuration            | is not          | is not       |
      #| test_vpl_cba_01 | Watchlist Manager->Synonyms->Test Message                             | Export Synonyms Configuration            | is not          | is not       |

                    #Scenario Manager Role
    #  | test_vpl_cba_01 | Scenario Manager                                                         |                                          | is              | is not       |
      | test_vpl_cba_01 | Scenario Manager->Scenario Manager                                       | Configurations                           | is              | is           |
      | test_vpl_cba_01 | Scenario Manager->Scenario Manager Lists                                 | Top Level Configurations                 | is              | is           |
      | test_vpl_cba_01 | Scenario Manager->System Log                                             | System Log                               | is              | is           |
      | test_vpl_cba_01 | Scenario Manager->Bulk Operations                                        | SM Bulk Operations - List Operations     | is              | is           |
                  #Scenario Manager - IETWLMSP
    #  | test_vpl_cba_01 | Scenario Manager - IETWLMSP                                              |                                          | is not          | is not       |
      | test_vpl_cba_01 | Scenario Manager - IETWLMSP->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_vpl_cba_01 | Scenario Manager - IETWLMSP->Shared List Management                      | Sanctions & PEP Configurations           | is not          | is not       |
      | test_vpl_cba_01 | Scenario Manager - IETWLMSP->System Log                                  | System Log                               | is not          | is not       |
      | test_vpl_cba_01 | Scenario Manager - IETWLMSP->Bulk Operations                             | Scenario Manager - Bulk Operations       | is not          | is not       |
                    #Scenario Manager - IETWLMTF
    #  | test_vpl_cba_01 | Scenario Manager - IETWLMTF                                              |                                          | is not          | is not       |
      | test_vpl_cba_01 | Scenario Manager - IETWLMTF->Scenario Manager                            | Configurations                           | is not          | is not       |
      | test_vpl_cba_01 | Scenario Manager - IETWLMTF->Shared List Management                      | Sanctions & PEP Configurations           | is not          | is not       |
      | test_vpl_cba_01 | Scenario Manager - IETWLMTF->System Log                                  | System Log                               | is not          | is not       |
      | test_vpl_cba_01 | Scenario Manager - IETWLMTF->Bulk Operations                             | Scenario Manager - Bulk Operations       | is not          | is not       |
      #Services Manager
      | test_vpl_cba_01| Services Manager                                                         |                                          | is              | is not       |
      | test_vpl_cba_01 | Services Manager->Services Configuration                                 | Services Manager                         | is              | is           |
      | test_vpl_cba_01 | Services Manager->Import Configuration                                   | Import Configuration                     | is              | is           |
      | test_vpl_cba_01 | Services Manager->Export Configuration                                   | Services Manager                         | is              | is           |
      | test_vpl_cba_01 | Services Manager->Reload Configuration                                   |                                          | is              | is not       |
      | test_vpl_cba_01 | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is              | is           |
      | test_vpl_cba_01 | Services Manager->Error Log                                              | Services Manager Error Log               | is              | is           |
      | test_vpl_cba_01 | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is              | is           |
      | test_vpl_cba_01 | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is              | is           |
      | test_vpl_cba_01 | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is              | is           |

    @MenuItems_VisaReadOnlyRole
    @OOTB_Permissions
    Examples:
      | user  | page                                                                     | title                                    | isItemAvailable | isStepActive |

                   #VPL Read Only Role
      | test_vpl_ro_01 | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | test_vpl_ro_01 | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | test_vpl_ro_01 | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is              | is           |
      | test_vpl_ro_01 | Dashboards->Cases Dashboard                                              | Alerts Dashboard                         | is              | is           |
      | test_vpl_ro_01 | Dashboards->Detection Dashboard                                          | Alerts Dashboard                         | is              | is           |
      | test_vpl_ro_01 | Dashboards->Fraud Payment Dashboard                                             | Alerts Dashboard                         | is              | is           |
    #  | test_vpl_ro_01 | Help->Documentation Centre                                          | Alerts Dashboard                         | is              | is           |
     # | test_vpl_ro_01 | Help->About                                         | Alerts Dashboard                         | is              | is           |

    @MenuItems_VisaVPLBusinessAdministratorRole
    @OOTB_Permissions
    Examples:
      | user  | page                                                                     | title                                    | isItemAvailable | isStepActive |

      #VPL Business Administrator Role
    #Command And Control
      | test_vpl_ba_01 | Command And Control                                                      |                                          | is not          | is not       |
      | test_vpl_ba_01 | Command And Control->Configuration                                       | Command And Control                      | is not          | is not       |
      | test_vpl_ba_01 | Command And Control->Export Configuration                                | Command And Control                      | is not          | is not       |
      | test_vpl_ba_01 | Command And Control->Import Configuration                                | Import Configuration                     | is not          | is not       |
      | test_vpl_ba_01 | Command And Control->Reload Configuration                                |                                          | is not          | is not       |
      | test_vpl_ba_01 | Command And Control->Report Builder                                      | Report Builder                           | is not          | is not       |
      | test_vpl_ba_01 | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is not          | is not       |
          # Help
    #  | test_vpl_ba_01 | Help->Documentation Center                                  |                        SymphonyAI                  | is              | is not       |
    #  | test_vpl_ba_01 | Help->About                      | About NetReveal                     | is not       | is not   |
