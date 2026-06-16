#mvn clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SNB_AdminMenuAllOptions -Dheadless=false

@snb_apps_93
@SNB_AdminMenuAllOptions
@snb_apps_93_006
@smoketesting
@2098-test-evidence

Feature: SNB Admin - Consolidated Menu Options Smoke Test
    Covers all menu permission tests from:
    SSSML1VUIO-213, 237, 263, 264, 1362, 1639, 1641, 1643, 1644, 1645, 1646, 1649, 1650
    SSSMP1VUIO-229, 262, 265, 266, 267, 268, 269, 270, 271, 272, 1361, 1635, 1636, 1637, 1638, 1640, 1642, 1647, 1650
    Single admin login replaces ~30 separate per-user logins.

    Background:
        Given I open NetReveal Environment

  # ==========================================================================
  # ADMIN - My Work + Group Work + Back Office + Dashboards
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
            | My Work->Get Next Alert                      | True | False |
            | My Work->Get Next TF Alert                   | True | False |
            | My Work->Get Next SP Alert                   | True | False |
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
            | Group Work->Query Team Alert Search          | True | False |
            | Group Work->All Alerts                       | True | False |
            | Group Work->Hibernated Alerts                | True | False |
            | Group Work->Alerting Subjects                | True | False |
            | Group Work->All Cases                        | True | False |
            | Group Work->All Minor Groups                 | True | False |
            | Group Work->All E-Files                      | True | False |
            | Group Work->Transaction Worklist             | True | False |
            | Group Work->Transaction Secondary Status     | True | False |
            | Group Work->All Screening Batches            | True | False |
            | Back Office->Subjects->Customers             | True | False |
            | Back Office->Subjects->Associated Parties    | True | False |
            | Back Office->Subjects->Counterparties        | True | False |
            | Back Office->Accounts                        | True | False |
            | Back Office->Transactions                    | True | False |
            | Back Office->Cards                           | True | False |
            | Back Office->Events                          | True | False |
            | Dashboards->Customer Risk Dashboard          | True | False |
            | Dashboards->Alerts Dashboard                 | True | False |
            | Dashboards->Cases Dashboard                  | True | False |
            | Dashboards->ML Dashboard                     | True | False |
            | Dashboards->Detection Dashboard              | True | False |
            | Dashboards->Transaction Filtering MIS        | True | False |
            | Dashboards->Transaction Filtering MIS Alerts | True | False |
            | Dashboards->Sanction & PEP MIS Alerts        | True | False |
      Then I am logging out

  # ==========================================================================
  # ADMIN - Administration (all subsections)
  # ==========================================================================
    Scenario: Verify ALL Administration menu options are accessible as admin
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I fetch and store all of the menu items available
        Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
            | Administration->Authentication->Users                      | True | False |
            | Administration->Authentication->Create User                | True | False |
            | Administration->Authentication->Groups                     | True | False |
            | Administration->Authentication->Create Group               | True | False |
            | Administration->Authentication->Home Page Editor           | True | False |
            | Administration->Authentication->LDAP Servers               | True | False |
            | Administration->User Monitoring->User Trace Results        | True | False |
            | Administration->Authorisation->Roles                       | True | False |
            | Administration->Authorisation->Permission Editor           | True | False |
            | Administration->Authorisation->Domains                     | True | False |
            | Administration->Authorisation->Organizational Units        | True | False |
            | Administration->Auditing->Audit Log Search                 | True | False |
            | Administration->Auditing->Audit Configuration              | True | False |
            | Administration->Auditing->User Summary                     | True | False |
            | Administration->Auditing->Permission Analysis              | True | False |
            | Administration->Auditing->Role Analysis                    | True | False |
            | Administration->Security->Security Classifications         | True | False |
            | Administration->Security->Authentication Control           | True | False |
            | Administration->Session Management->Active Sessions        | True | False |
            | Administration->Session Management->Session Parameters     | True | False |
            | Administration->Scheduler->Job Schedules                   | True | False |
            | Administration->Connectivity->Dynamic DataSources          | True | False |
            | Administration->Connectivity->DataSource Parameters        | True | False |
            | Administration->Connectivity->External Connectors          | True | False |
            | Administration->Maintenance->Account Statuses              | True | False |
            | Administration->Maintenance->Product Source Types          | True | False |
            | Administration->Maintenance->Branches                      | True | False |
            | Administration->Maintenance->Countries                     | True | False |
            | Administration->Maintenance->Currencies                    | True | False |
            | Administration->Maintenance->Customer Statuses             | True | False |
            | Administration->Maintenance->Customer Types                | True | False |
            | Administration->Maintenance->Lookup List                   | True | False |
            | Administration->Maintenance->Lookup Range List             | True | False |
            | Administration->Maintenance->Transaction Types             | True | False |
            | Administration->System->Installed Modules                  | True | False |
            | Administration->System->System Parameters                  | True | False |
            | Administration->System->Licencing                          | True | False |
            | Administration->Config Management->Menu Editor             | True | False |
            | Administration->Config Management->Import Configuration    | True | False |
            | Administration->Config Management->Export Configuration    | True | False |
            | Administration->Operations->Lock Manager                   | True | False |
            | Administration->Operations->System Metrics                 | True | False |
            | Administration->Operations->Server States                  | True | False |
            | Administration->Operations->User Activity Traces           | True | False |
            | Administration->Operations->Tracing Parameters             | True | False |
            | Administration->Operations->Database Release History       | True | False |
            | Administration->Operations->Login Notices                  | True | False |
            | Administration->Batch Process Monitor                      | True | False |
            | Administration->Queuing and Routing->Manage Queues         | True | False |
            | Administration->Queuing and Routing->Manage Subscribers    | True | False |
            | Administration->Queuing and Routing->Manage Workflow Rules | True | False |
            | Administration->Queuing and Routing->Manage Expressions    | True | False |
            | Administration->Queuing and Routing->Import Configuration  | True | False |
            | Administration->Queuing and Routing->Export Configuration  | True | False |
            | Administration->Queuing and Routing->Reload Configuration  | True | False |
      Then I am logging out

  # ==========================================================================
  # ADMIN - Watchlist Manager + Application Builder + Workflow Configurator
  #       + Scenario Manager + Services Manager + Command And Control
  #       + Compliance Simulation
  # ==========================================================================
    Scenario: Verify ALL Watchlist Manager, Application Builder, Workflow Configurator, Scenario Managers, Services Manager, Command And Control and Compliance Simulation menu options are accessible as admin
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I fetch and store all of the menu items available
        Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
            | Watchlist Manager->Lists->Standard Lists                                 | True | False |
            | Watchlist Manager->Lists->Worldcheck                                     | True | False |
            | Watchlist Manager->Lists->DowJones PFA                                   | True | False |
            | Watchlist Manager->Lists->Accuity                                        | True | False |
            | Watchlist Manager->Administration->Model Repository                      | True | False |
            | Watchlist Manager->Administration->Data Source Manager                   | True | False |
            | Watchlist Manager->Administration->Data Source Checks                    | True | False |
            | Watchlist Manager->Administration->Data Labels                           | True | False |
            | Watchlist Manager->Administration->Detection Algorithm Manager           | True | False |
            | Watchlist Manager->Administration->Export WLM config                     | True | False |
            | Watchlist Manager->Administration->Import WLM config                     | True | False |
            | Watchlist Manager->Administration->Check Reason Manager                  | True | False |
            | Watchlist Manager->Administration->Text Normalization Rule Sets          | True | False |
            | Watchlist Manager->Administration->Text Normalization Data Source Rules  | True | False |
            | Watchlist Manager->Administration->Text Normalization Watch List Rules   | True | False |
            | Watchlist Manager->Administration->Text Normalization Test               | True | False |
            | Watchlist Manager->Administration->Normalization Manager                 | True | False |
            | Watchlist Manager->Administration->WLM List Metrics                      | True | False |
            | Watchlist Manager->Administration->WLM Indexes Metrics                   | True | False |
            | Watchlist Manager->Administration->View Coverage Report                  | True | False |
            | Watchlist Manager->Administration->ReCalculate BO Screening Flag         | True | False |
            | Watchlist Manager->Business Areas->Business Area Listing                 | True | False |
            | Watchlist Manager->Business Areas->Create Business Area                  | True | False |
            | Watchlist Manager->Processing->Batch Processing                          | True | False |
            | Watchlist Manager->Processing->Business Area processing                  | True | False |
            | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | True | False |
            | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | True | False |
            | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | True | False |
            | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | True | False |
            | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | True | False |
            | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | True | False |
            | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | True | False |
            | Watchlist Manager->Synonyms->Synonym Rules Manager                       | True | False |
            | Watchlist Manager->Synonyms->Import Synonyms                             | True | False |
            | Watchlist Manager->Synonyms->Export Synonyms                             | True | False |
            | Watchlist Manager->Ad hoc Lookup                                         | True | False |
            | Watchlist Manager->Email Admin Table                                     | True | False |
            | Watchlist Manager->Test Message                                          | True | False |
            | Application Builder->View All Applications                               | True | False |
            | Application Builder->New Application                                     | True | False |
            | Application Builder->Wizards->Section Generator                          | True | False |
            | Application Builder->Wizards->Field Generator                            | True | False |
            | Application Builder->Import Application                                  | True | False |
            | Application Builder->Application Parameters                              | True | False |
            | Application Builder->Reload Applications                                 | True | False |
            | Application Builder->Search->Recently Changed                            | True | False |
            | Application Builder->Search->General Search                              | True | False |
            | Application Builder->Set up->Config Objects                              | True | False |
            | Application Builder->Set up->Config Params                               | True | False |
            | Application Builder->Set up->App Config                                  | True | False |
            | Application Builder->Dashboard Manager                                   | True | False |
            | Application Builder->SQL Test Results                                    | True | False |
            | Application Builder->FTS Entity Configuration                            | True | False |
            | Application Builder->Procedures                                          | True | False |
            | Application Builder->Application Triggers                                | True | False |
            | Workflow Configurator->Workflows                                         | True | False |
            | Workflow Configurator->Import Workflows                                  | True | False |
            | Workflow Configurator->Export Workflows                                  | True | False |
            | Workflow Configurator->Merge Workflows                                   | True | False |
            | Workflow Configurator->Reload Workflows                                  | True | False |
            | Workflow Configurator->Consistency Checking Tools                        | True | False |
            | Scenario Manager - IETWLMTF->Scenario Manager                            | True | False |
            | Scenario Manager - IETWLMTF->Shared List Management                      | True | False |
            | Scenario Manager - IETWLMTF->System Log                                  | True | False |
            | Scenario Manager - IETWLMTF->Bulk Operations                             | True | False |
            | Scenario Manager - IETWLMSP->Scenario Manager                            | True | False |
            | Scenario Manager - IETWLMSP->Shared List Management                      | True | False |
            | Scenario Manager - IETWLMSP->System Log                                  | True | False |
            | Scenario Manager - IETWLMSP->Bulk Operations                             | True | False |
            | Services Manager->Services Configuration                                 | True | False |
            | Services Manager->Import Configuration                                   | True | False |
            | Services Manager->Export Configuration                                   | True | False |
            | Services Manager->Reload Configuration                                   | True | False |
            | Services Manager->Send Test Message                                      | True | False |
            | Services Manager->Error Log                                              | True | False |
            | Services Manager->Operations->Monitoring Configuration                   | True | False |
            | Services Manager->Operations->Monitoring                                 | True | False |
            | Services Manager->Acquisition Progress                                   | True | False |
            | Command And Control->Configuration                                       | True | False |
            | Command And Control->Export Configuration                                | True | False |
            | Command And Control->Import Configuration                                | True | False |
            | Command And Control->Reload Configuration                                | True | False |
            | Command And Control->Report Builder                                      | True | False |
            | Command And Control->Metric Jobs                                         | True | False |
            | Compliance Simulation->WLM Simulation                                    | True | False |
      Then I am logging out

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
            | Administration->Authentication->Users                   | True  | False |
            | Administration->Authentication->Create User             | True  | False |
            | Administration->Authentication->Groups                  | True  | False |
            | Administration->Authentication->Create Group            | True  | False |
            | Administration->Authentication->Home Page Editor        | True  | False |
            | Administration->Authentication->LDAP Servers            | True  | False |
            | Administration->User Monitoring->User Trace Results     | True  | False |
            | Administration->Authorisation->Roles                    | True  | False |
            | Administration->Authorisation->Permission Editor        | True  | False |
            | Administration->Authorisation->Domains                  | True  | False |
            | Administration->Authorisation->Organizational Units     | True  | False |
            | Administration->Auditing->Audit Log Search              | True  | False |
            | Administration->Auditing->Audit Configuration           | True  | False |
            | Administration->Auditing->User Summary                  | True  | False |
            | Administration->Auditing->Permission Analysis           | True  | False |
            | Administration->Auditing->Role Analysis                 | True  | False |
            | Administration->Security->Security Classifications      | True  | False |
            | Administration->Security->Authentication Control        | True  | False |
            | Administration->Session Management->Active Sessions     | True  | False |
            | Administration->Session Management->Session Parameters  | True  | False |
            | Administration->Scheduler->Job Schedules                | True  | False |
            | Administration->Connectivity->Dynamic DataSources       | True  | False |
            | Administration->Connectivity->DataSource Parameters     | True  | False |
            | Administration->Connectivity->External Connectors       | True  | False |
            | Administration->Maintenance->Account Statuses           | True  | False |
            | Administration->Maintenance->Product Source Types       | True  | False |
            | Administration->Maintenance->Branches                   | True  | False |
            | Administration->Maintenance->Countries                  | True  | False |
            | Administration->Maintenance->Currencies                 | True  | False |
            | Administration->Maintenance->Customer Statuses          | True  | False |
            | Administration->Maintenance->Customer Types             | True  | False |
            | Administration->Maintenance->Lookup List                | True  | False |
            | Administration->Maintenance->Lookup Range List          | True  | False |
            | Administration->Maintenance->Transaction Types          | True  | False |
            | Administration->System->Installed Modules               | True  | False |
            | Administration->System->System Parameters               | True  | False |
            | Administration->System->Licencing                       | True  | False |
            | Administration->Config Management->Menu Editor          | True  | False |
            | Administration->Config Management->Import Configuration | True  | False |
            | Administration->Config Management->Export Configuration | True  | False |
            | Administration->Operations->Lock Manager                | True  | False |
            | Administration->Operations->System Metrics              | True  | False |
            | Administration->Operations->Server States               | True  | False |
            | Administration->Operations->User Activity Traces        | True  | False |
            | Administration->Operations->Tracing Parameters          | True  | False |
            | Administration->Operations->Database Release History    | True  | False |
            | Administration->Operations->Login Notices               | True  | False |
            | Administration->Batch Process Monitor                   | True  | False |
            | Application Builder->Import Application                 | True  | False |
            | Application Builder->Reload Applications                | True  | False |
            | Application Builder->SQL Test Results                   | True  | False |
            | Workflow Configurator->Import Workflows                 | True  | False |
            | Workflow Configurator->Export Workflows                 | True  | False |
            | Workflow Configurator->Reload Workflows                 | True  | False |
            | My Work                                                 | False | False |
            | Group Work                                              | False | False |
            | Back Office                                             | False | False |
            | Administration->Queuing and Routing                     | False | False |
            | Scenario Manager - IETWLMTF                             | False | False |
            | Scenario Manager - IETWLMSP                             | False | False |
            | Services Manager                                        | False | False |
            | Command And Control                                     | False | False |
            | Compliance Simulation                                   | False | False |
      Then I am logging out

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
            | Administration->Queuing and Routing->Manage Queues                       | True  | False |
            | Administration->Queuing and Routing->Manage My Queues                    | True  | False |
            | Administration->Queuing and Routing->Manage Subscribers                  | True  | False |
            | Administration->Queuing and Routing->Manage Workflow Rules               | True  | False |
            | Administration->Queuing and Routing->Manage Expressions                  | True  | False |
            | Administration->Queuing and Routing->Import Configuration                | True  | False |
            | Administration->Queuing and Routing->Export Configuration                | True  | False |
            | Administration->Queuing and Routing->Reload Configuration                | True  | False |
            | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
            | Watchlist Manager->Lists->Worldcheck                                     | True  | False |
            | Watchlist Manager->Lists->Accuity                                        | True  | False |
            | Watchlist Manager->Administration->Model Repository                      | True  | False |
            | Watchlist Manager->Administration->Data Source Manager                   | True  | False |
            | Watchlist Manager->Administration->Data Source Checks                    | True  | False |
            | Watchlist Manager->Administration->Data Labels                           | True  | False |
            | Watchlist Manager->Administration->Export WLM config                     | True  | False |
            | Watchlist Manager->Administration->Import WLM config                     | True  | False |
            | Watchlist Manager->Administration->Detection Algorithm Manager           | True  | False |
            | Watchlist Manager->Administration->Check Reason Manager                  | True  | False |
            | Watchlist Manager->Administration->Text Normalization Rule Sets          | True  | False |
            | Watchlist Manager->Administration->Text Normalization Data Source Rules  | True  | False |
            | Watchlist Manager->Administration->Text Normalization Watch List Rules   | True  | False |
            | Watchlist Manager->Administration->Text Normalization Test               | True  | False |
            | Watchlist Manager->Administration->Normalization Manager                 | True  | False |
            | Watchlist Manager->Administration->View Coverage Report                  | True  | False |
            | Watchlist Manager->Business Areas->Business Area Listing                 | True  | False |
            | Watchlist Manager->Business Areas->Create Business Area                  | True  | False |
            | Watchlist Manager->Processing->Batch Processing                          | True  | False |
            | Watchlist Manager->Processing->Business Area processing                  | True  | False |
            | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | True  | False |
            | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | True  | False |
            | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | True  | False |
            | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | True  | False |
            | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | True  | False |
            | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | True  | False |
            | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | True  | False |
            | My Work                                                                  | False | False |
            | Group Work                                                               | False | False |
            | Back Office                                                              | False | False |
            | Administration->Authentication                                           | False | False |
            | Administration->Authorisation                                            | False | False |
            | Administration->User Monitoring                                          | False | False |
            | Administration->Auditing                                                 | False | False |
            | Administration->Session Management                                       | False | False |
            | Administration->Security                                                 | False | False |
            | Administration->Schedulers                                               | False | False |
            | Administration->Connectivity                                             | False | False |
            | Administration->Config Management                                        | False | False |
            | Administration->Batch Process Monitor                                    | False | False |
            | Administration->Operations                                               | False | False |
            | Application Builder                                                      | False | False |
            | Workflow Configurator                                                    | False | False |
            | Scenario Manager - IETWLMTF                                              | False | False |
            | Scenario Manager - IETWLMSP                                              | False | False |
            | Services Manager                                                         | False | False |
            | Command And Control                                                      | False | False |
            | Compliance Simulation                                                    | False | False |
      Then I am logging out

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
            | Administration->Queuing and Routing->Manage Queues                       | True  | False |
            | Administration->Queuing and Routing->Manage My Queues                    | True  | False |
            | Administration->Queuing and Routing->Manage Subscribers                  | True  | False |
            | Administration->Queuing and Routing->Manage Workflow Rules               | True  | False |
            | Administration->Queuing and Routing->Manage Expressions                  | True  | False |
            | Administration->Queuing and Routing->Import Configuration                | True  | False |
            | Administration->Queuing and Routing->Export Configuration                | True  | False |
            | Administration->Queuing and Routing->Reload Configuration                | True  | False |
            | Watchlist Manager->Lists->Standard Lists                                 | True  | False |
            | Watchlist Manager->Match Exclusion->Match Exclusion Rules                | True  | False |
            | Watchlist Manager->Match Exclusion->Recorded Match Exclusions            | True  | False |
            | Watchlist Manager->Match Exclusion->Match Exclusion Groups               | True  | False |
            | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration | True  | False |
            | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration | True  | False |
            | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration | True  | False |
            | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker         | True  | False |
            | My Work                                                                  | False | False |
            | Group Work                                                               | False | False |
            | Back Office                                                              | False | False |
            | Administration->Authentication                                           | False | False |
            | Administration->Authorisation                                            | False | False |
            | Administration->User Monitoring                                          | False | False |
            | Administration->Auditing                                                 | False | False |
            | Administration->Session Management                                       | False | False |
            | Administration->Security                                                 | False | False |
            | Administration->Schedulers                                               | False | False |
            | Administration->Connectivity                                             | False | False |
            | Administration->Config Management                                        | False | False |
            | Administration->Batch Process Monitor                                    | False | False |
            | Administration->Operations                                               | False | False |
            | Application Builder                                                      | False | False |
            | Workflow Configurator                                                    | False | False |
            | Watchlist Manager->Administration                                        | False | False |
            | Watchlist Manager->Lists->Worldcheck                                     | False | False |
            | Watchlist Manager->Business Areas                                        | False | False |
            | Watchlist Manager->Processing                                            | False | False |
            | Scenario Manager - IETWLMTF                                              | False | False |
            | Scenario Manager - IETWLMSP                                              | False | False |
            | Services Manager                                                         | False | False |
            | Command And Control                                                      | False | False |
            | Compliance Simulation                                                    | False | False |
      Then I am logging out
