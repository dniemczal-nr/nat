#mvn clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SNB_AdminMenuAllOptions -Dheadless=false

@snb_apps_93
@SNB_AdminMenuAllOptions
@snb_apps_93_006
@smoketesting

Feature: SNB Admin - Consolidated Menu Options Smoke Test
  Covers all menu permission tests from:
  SSSML1VUIO-213, 237, 263, 264, 1362, 1639, 1641, 1643, 1644, 1645, 1646, 1649, 1650
  SSSMP1VUIO-229, 262, 265, 266, 267, 268, 269, 270, 271, 272, 1361, 1635, 1636, 1637, 1638, 1640, 1642, 1647, 1650
  Single admin login replaces ~30 separate per-user logins.

  Background:
    Given I open NetReveal Environment

  # ==========================================================================
  # ADMIN - My Work + Group Work + Back Office + Dashboards
  # Referenced in: SSSML1VUIO-263, 264, 213, 237, 1649, 1650, SSSMP1VUIO-229,
  #                262, 265, 266, 267, 1361, 1362, 1635, 1636, 1637, 1638, 1640,
  #                1641, 1642, 1643, 1644, 1645, 1646, 1647, 1650
  # ==========================================================================
  Scenario: Verify ALL My Work, Group Work, Back Office and Dashboards menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | My Work->Home                                | True | False |
      | My Work->My Alerts->My Active Alerts         | True | False |
      | My Work->My Alerts->Create Alert             | True | False |
      | My Work->Get Next SP Alert                   | True | False |
      | My Work->Get Next TF Alert                   | True | False |
      | My Work->My Cases->My Active Cases           | True | False |
      | My Work->My Cases->Create Case               | True | False |
      | My Work->My Minor Groups->My Minor Groups    | True | False |
      | My Work->My Minor Groups->Create Minor Group | True | False |
      | My Work->My Tasks->Daily View                | True | False |
      | My Work->My Tasks->Weekly View               | True | False |
      | My Work->My Tasks->Overdue                   | True | False |
      | My Work->My Delegated Tasks->Daily View      | True | False |
      | My Work->My Delegated Tasks->Weekly View     | True | False |
      | My Work->My Delegated Tasks->Overdue         | True | False |
      | My Work->My Notifications->Inbox             | True | False |
      | My Work->My Notifications->Sent Items        | True | False |
      | My Work->My Notifications->Deleted Items     | True | False |
      | Group Work->All Alerts                       | True | False |
      | Group Work->Transaction Worklist             | True | False |
      | Group Work->All Cases                        | True | False |
      | Group Work->All Minor Groups                 | True | False |
      | Group Work->All Screening Batches            | True | False |
      | Group Work->Alerting Subjects                | True | False |
      | Group Work->Query Team Alert Search          | True | False |
      | Back Office->Subjects->Customers             | True | False |
      | Back Office->Subjects->Associated Parties    | True | False |
      | Back Office->Transactions                    | True | False |
      | Back Office->Accounts                        | True | False |
      | Back Office->Cards                           | True | False |
      | Dashboards->Alerts Dashboard                 | True | False |
      | Dashboards->Transaction Filtering MIS        | True | False |
      | Dashboards->Transaction Filtering MIS Alerts | True | False |

  # ==========================================================================
  # ADMIN - Administration (all subsections)
  # Referenced in: SSSMP1VUIO-272, 268, 269
  # (all investigator/supervisor users do NOT have Administration access)
  # ==========================================================================
  Scenario: Verify ALL Administration menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | Administration->Authentication->Users                          | True | False |
      | Administration->Authentication->Create User                    | True | False |
      | Administration->Authentication->Groups                         | True | False |
      | Administration->Authentication->Create Group                   | True | False |
      | Administration->Authentication->Home Page Editor               | True | False |
      | Administration->Authentication->LDAP Servers                   | True | False |
      | Administration->User Monitoring->User Trace Results            | True | False |
      | Administration->Authorisation->Roles                           | True | False |
      | Administration->Authorisation->Permission Editor               | True | False |
      | Administration->Authorisation->Domains                         | True | False |
      | Administration->Authorisation->Organizational Units            | True | False |
      | Administration->Auditing->Audit Log Search                     | True | False |
      | Administration->Auditing->Audit Configuration                  | True | False |
      | Administration->Auditing->User Summary                         | True | False |
      | Administration->Auditing->Permission Analysis                  | True | False |
      | Administration->Auditing->Role Analysis                        | True | False |
      | Administration->Security->Security Classifications             | True | False |
      | Administration->Security->Authentication Control               | True | False |
      | Administration->Session Management->Active Sessions            | True | False |
      | Administration->Session Management->Session Parameters         | True | False |
      | Administration->Scheduler->Job Schedules                       | True | False |
      | Administration->Connectivity->Dynamic DataSources              | True | False |
      | Administration->Connectivity->DataSource Parameters            | True | False |
      | Administration->Connectivity->External Connectors              | True | False |
      | Administration->Maintenance->Account Statuses                  | True | False |
      | Administration->Maintenance->Product Source Types              | True | False |
      | Administration->Maintenance->Branches                          | True | False |
      | Administration->Maintenance->Countries                         | True | False |
      | Administration->Maintenance->Currencies                        | True | False |
      | Administration->Maintenance->Customer Statuses                 | True | False |
      | Administration->Maintenance->Customer Types                    | True | False |
      | Administration->Maintenance->Lookup List                       | True | False |
      | Administration->Maintenance->Lookup Range List                 | True | False |
      | Administration->Maintenance->Transaction Types                 | True | False |
      | Administration->System->Installed Modules                      | True | False |
      | Administration->System->System Parameters                      | True | False |
      | Administration->System->Licencing                              | True | False |
      | Administration->Config Management->Menu Editor                 | True | False |
      | Administration->Config Management->Import Configuration        | True | False |
      | Administration->Config Management->Export Configuration        | True | False |
      | Administration->Operations->Lock Manager                       | True | False |
      | Administration->Operations->System Metrics                     | True | False |
      | Administration->Operations->Server States                      | True | False |
      | Administration->Operations->User Activity Traces               | True | False |
      | Administration->Operations->Tracing Parameters                 | True | False |
      | Administration->Operations->Database Release History           | True | False |
      | Administration->Operations->Login Notices                      | True | False |
      | Administration->Batch Process Monitor                          | True | False |
      | Administration->Queuing and Routing->Manage Queues             | True | False |
      | Administration->Queuing and Routing->Manage My Queues          | True | False |
      | Administration->Queuing and Routing->Manage Subscribers        | True | False |
      | Administration->Queuing and Routing->Manage Workflow Rules     | True | False |
      | Administration->Queuing and Routing->Manage Expressions        | True | False |
      | Administration->Queuing and Routing->Import Configuration      | True | False |
      | Administration->Queuing and Routing->Export Configuration      | True | False |
      | Administration->Queuing and Routing->Reload Configuration      | True | False |

  # ==========================================================================
  # ADMIN - Watchlist Manager + Workflow Configurator + Application Builder
  #       + Command And Control + Services Manager + Compliance Simulation
  # Referenced in: SSSMP1VUIO-268, 269, 270, 272 + wszystkie investigator/supervisor
  # ==========================================================================
  Scenario: Verify ALL Watchlist Manager, Workflow Configurator, Application Builder, Command And Control, Services Manager and Compliance Simulation menu options are accessible as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | Watchlist Manager->Lists->Standard Lists                                    | True | False |
      | Watchlist Manager->Lists->Worldcheck                                        | True | False |
      | Watchlist Manager->Administration->Model Repository                         | True | False |
      | Watchlist Manager->Administration->Data Source Manager                      | True | False |
      | Watchlist Manager->Administration->Data Source Checks                       | True | False |
      | Watchlist Manager->Administration->Data Labels                              | True | False |
      | Watchlist Manager->Administration->Export WLM config                        | True | False |
      | Watchlist Manager->Administration->Import WLM config                        | True | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager               | True | False |
      | Watchlist Manager->Administration->Check Reason Manager                     | True | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets              | True | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules      | True | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules       | True | False |
      | Watchlist Manager->Administration->Text Normalization Test                  | True | False |
      | Watchlist Manager->Administration->Normalization Manager                    | True | False |
      | Watchlist Manager->Administration->View Coverage Report                     | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                   | True | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions               | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups                  | True | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration    | True | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration    | True | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration    | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker            | True | False |
      | Watchlist Manager->Business Areas->Business Area Listing                    | True | False |
      | Watchlist Manager->Business Areas->Create Business Area                     | True | False |
      | Watchlist Manager->Processing->Batch Processing                             | True | False |
      | Watchlist Manager->Processing->Business Area processing                     | True | False |
      | Watchlist Manager->Ad hoc Lookup                                            | True | False |
      | Workflow Configurator->Workflows                                            | True | False |
      | Workflow Configurator->Import Workflows                                     | True | False |
      | Workflow Configurator->Export Workflows                                     | True | False |
      | Workflow Configurator->Merge Workflows                                      | True | False |
      | Workflow Configurator->Consistency Checking Tools                           | True | False |
      | Workflow Configurator->Reload Workflows                                     | True | False |
      | Application Builder->View All Applications                                  | True | False |
      | Application Builder->Import Application                                     | True | False |
      | Application Builder->Reload Applications                                    | True | False |
      | Application Builder->SQL Test Results                                       | True | False |
      | Application Builder->Application Parameters                                 | True | False |
      | Application Builder->Dashboard Manager                                      | True | False |
      | Command And Control->Configuration                                          | True | False |
      | Command And Control->Report Builder                                         | True | False |
      | Command And Control->Metric Jobs                                            | True | False |
      | Services Manager->Services Configuration                                    | True | False |
      | Services Manager->Send Test Message                                         | True | False |
      | Services Manager->Error Log                                                 | True | False |
      | Services Manager->Acquisition Progress                                      | True | False |
      | Compliance Simulation                                                       | True | False |

  # ==========================================================================
  # SNB_IT_ADMIN - specific menu access
  # Based on SSSMP1VUIO-272 Scenario 2
  # snb_it_admin has Administration (except Queuing and Routing) + partial
  # Application Builder + partial Workflow Configurator + full WLM
  # ==========================================================================
  Scenario: Verify snb_it_admin can access all expected menu items
    When I log into NetReveal as "snb_it_admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | Administration->Authentication->Users                   | True | False |
      | Administration->Authentication->Create User             | True | False |
      | Administration->Authentication->Groups                  | True | False |
      | Administration->Authentication->Create Group            | True | False |
      | Administration->Authentication->Home Page Editor        | True | False |
      | Administration->Authentication->LDAP Servers            | True | False |
      | Administration->User Monitoring->User Trace Results     | True | False |
      | Administration->Authorisation->Roles                    | True | False |
      | Administration->Authorisation->Permission Editor        | True | False |
      | Administration->Authorisation->Domains                  | True | False |
      | Administration->Authorisation->Organizational Units     | True | False |
      | Administration->Auditing->Audit Log Search              | True | False |
      | Administration->Auditing->Audit Configuration           | True | False |
      | Administration->Auditing->User Summary                  | True | False |
      | Administration->Auditing->Permission Analysis           | True | False |
      | Administration->Auditing->Role Analysis                 | True | False |
      | Administration->Security->Security Classifications      | True | False |
      | Administration->Security->Authentication Control        | True | False |
      | Administration->Session Management->Active Sessions     | True | False |
      | Administration->Session Management->Session Parameters  | True | False |
      | Administration->Scheduler->Job Schedules                | True | False |
      | Administration->Connectivity->Dynamic DataSources       | True | False |
      | Administration->Connectivity->DataSource Parameters     | True | False |
      | Administration->Connectivity->External Connectors       | True | False |
      | Administration->Maintenance->Account Statuses           | True | False |
      | Administration->Maintenance->Product Source Types       | True | False |
      | Administration->Maintenance->Branches                   | True | False |
      | Administration->Maintenance->Countries                  | True | False |
      | Administration->Maintenance->Currencies                 | True | False |
      | Administration->Maintenance->Customer Statuses          | True | False |
      | Administration->Maintenance->Customer Types             | True | False |
      | Administration->Maintenance->Lookup List                | True | False |
      | Administration->Maintenance->Lookup Range List          | True | False |
      | Administration->Maintenance->Transaction Types          | True | False |
      | Administration->System->Installed Modules               | True | False |
      | Administration->System->System Parameters               | True | False |
      | Administration->System->Licencing                       | True | False |
      | Administration->Config Management->Menu Editor          | True | False |
      | Administration->Config Management->Import Configuration | True | False |
      | Administration->Config Management->Export Configuration | True | False |
      | Administration->Operations->Lock Manager                | True | False |
      | Administration->Operations->System Metrics              | True | False |
      | Administration->Operations->Server States               | True | False |
      | Administration->Operations->User Activity Traces        | True | False |
      | Administration->Operations->Tracing Parameters          | True | False |
      | Administration->Operations->Database Release History    | True | False |
      | Administration->Operations->Login Notices               | True | False |
      | Administration->Batch Process Monitor                   | True | False |
      | Application Builder->Import Application                 | True | False |
      | Application Builder->Reload Applications                | True | False |
      | Application Builder->SQL Test Results                   | True | False |
      | Workflow Configurator->Import Workflows                 | True | False |
      | Workflow Configurator->Export Workflows                 | True | False |
      | Workflow Configurator->Reload Workflows                 | True | False |
      | My Work                                                 | False | False |
      | Group Work                                              | False | False |
      | Back Office                                             | False | False |
      | Administration->Queuing and Routing                     | False | False |
      | Scenario Manager - IETWLMTF                             | False | False |
      | Scenario Manager - IETWLMSP                             | False | False |
      | Services Manager                                        | False | False |
      | Command And Control                                     | False | False |
      | Compliance Simulation                                   | False | False |

  # ==========================================================================
  # NON_SSU_ADMIN - specific menu access
  # Based on SSSMP1VUIO-268 Scenario 2 & 3
  # non_ssu_admin has Administration->Queuing and Routing + full WLM
  # (NO My Work, Group Work, Back Office, main Administration sections)
  # ==========================================================================
  Scenario: Verify non_ssu_admin can access all expected menu items
    When I log into NetReveal as "non_ssu_admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | Administration->Queuing and Routing->Manage Queues          | True | False |
      | Administration->Queuing and Routing->Manage My Queues        | True | False |
      | Administration->Queuing and Routing->Manage Subscribers      | True | False |
      | Administration->Queuing and Routing->Manage Workflow Rules   | True | False |
      | Administration->Queuing and Routing->Manage Expressions      | True | False |
      | Administration->Queuing and Routing->Import Configuration    | True | False |
      | Administration->Queuing and Routing->Export Configuration    | True | False |
      | Watchlist Manager->Lists->Standard Lists                     | True | False |
      | Watchlist Manager->Lists->Worldcheck                         | True | False |
      | Watchlist Manager->Administration->Model Repository          | True | False |
      | Watchlist Manager->Administration->Data Source Manager       | True | False |
      | Watchlist Manager->Administration->Data Source Checks        | True | False |
      | Watchlist Manager->Administration->Data Labels               | True | False |
      | Watchlist Manager->Administration->Export WLM config         | True | False |
      | Watchlist Manager->Administration->Import WLM config         | True | False |
      | Watchlist Manager->Administration->Detection Algorithm Manager | True | False |
      | Watchlist Manager->Administration->Check Reason Manager      | True | False |
      | Watchlist Manager->Administration->Text Normalization Rule Sets | True | False |
      | Watchlist Manager->Administration->Text Normalization Data Source Rules | True | False |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules | True | False |
      | Watchlist Manager->Administration->Text Normalization Test   | True | False |
      | Watchlist Manager->Administration->Normalization Manager     | True | False |
      | Watchlist Manager->Administration->View Coverage Report      | True | False |
      | Watchlist Manager->Business Areas->Business Area Listing     | True | False |
      | Watchlist Manager->Business Areas->Create Business Area      | True | False |
      | Watchlist Manager->Processing->Batch Processing              | True | False |
      | Watchlist Manager->Processing->Business Area processing      | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules    | True | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups   | True | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker | True | False |
      | My Work                               | False | False |
      | Group Work                            | False | False |
      | Back Office                           | False | False |
      | Administration->Authentication        | False | False |
      | Administration->Authorisation         | False | False |
      | Administration->User Monitoring       | False | False |
      | Administration->Auditing              | False | False |
      | Administration->Session Management    | False | False |
      | Administration->Security              | False | False |
      | Administration->Schedulers            | False | False |
      | Administration->Connectivity          | False | False |
      | Administration->Config Management     | False | False |
      | Administration->Batch Process Monitor | False | False |
      | Administration->Operations            | False | False |
      | Application Builder                   | False | False |
      | Workflow Configurator                 | False | False |
      | Scenario Manager - IETWLMTF           | False | False |
      | Scenario Manager - IETWLMSP           | False | False |
      | Services Manager                      | False | False |
      | Command And Control                   | False | False |
      | Compliance Simulation                 | False | False |

  # ==========================================================================
  # SSU_ADMIN - specific menu access
  # Based on SSSMP1VUIO-269
  # ssu_admin has Administration->Queuing and Routing + WLM->Match Exclusion
  # (NO My Work, Group Work, Back Office, main Administration sections,
  #  NO WLM->Administration, WLM->Lists->Worldcheck, WLM->Business Areas, WLM->Processing)
  # ==========================================================================
  Scenario: Verify ssu_admin can access all expected menu items
    When I log into NetReveal as "ssu_admin"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
      | Administration->Queuing and Routing->Manage Queues          | True | False |
      | Administration->Queuing and Routing->Manage My Queues        | True | False |
      | Administration->Queuing and Routing->Manage Subscribers      | True | False |
      | Administration->Queuing and Routing->Manage Workflow Rules   | True | False |
      | Administration->Queuing and Routing->Manage Expressions      | True | False |
      | Administration->Queuing and Routing->Import Configuration    | True | False |
      | Administration->Queuing and Routing->Export Configuration    | True | False |
      | Administration->Queuing and Routing->Reload Configuration    | True | False |
      | Watchlist Manager->Lists->Standard Lists                     | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules    | True | False |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups   | True | False |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | True | False |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker | True | False |
      | My Work                                  | False | False |
      | Group Work                               | False | False |
      | Back Office                              | False | False |
      | Administration->Authentication           | False | False |
      | Administration->Authorisation            | False | False |
      | Administration->User Monitoring          | False | False |
      | Administration->Auditing                 | False | False |
      | Administration->Session Management       | False | False |
      | Administration->Security                 | False | False |
      | Administration->Schedulers               | False | False |
      | Administration->Connectivity             | False | False |
      | Administration->Config Management        | False | False |
      | Administration->Batch Process Monitor    | False | False |
      | Administration->Operations               | False | False |
      | Application Builder                      | False | False |
      | Workflow Configurator                    | False | False |
      | Watchlist Manager->Administration        | False | False |
      | Watchlist Manager->Lists->Worldcheck     | False | False |
      | Watchlist Manager->Business Areas        | False | False |
      | Watchlist Manager->Processing            | False | False |
      | Scenario Manager - IETWLMTF              | False | False |
      | Scenario Manager - IETWLMSP              | False | False |
      | Services Manager                         | False | False |
      | Command And Control                      | False | False |
      | Compliance Simulation                    | False | False |



