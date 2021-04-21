#mvn clean verify -Dcucumber.filter.tags="@MenuItemsAccess" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@MainMenu
@NetReveal
@NetRevealIkano
@NetRevealSanity
@P1
@MenuItemsAccess
@UserRolesAccess

Feature: NetReveal User Roles Access test - superuser

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - superuser
    When I log into NetReveal as "superuser"
    And I am on Main Menu
    And I assert that menu items are:
      | menuItem                                                                                  | status  |
	  | My Work->Home                                                                             | visible |
	  | My Work->My Alerts->My Active Alerts                                                      | visible |                                             
      | My Work->My Alerts->Create Alert                                                          | visible |                                                   
	  | My Work->Get Next Alert				                                                      | visible |
	  | My Work->Get Next TF Alert				                                                  | visible |
	  | My Work->Get Next SP Alert                                                                | visible |
	  | My Work->My Cases->My Active Cases                                                        | visible |
      | My Work->My Cases->Create Case                                                            | visible |
	  | My Work->My Minor Groups->My Minor Groups                                                 | visible |
	  | My Work->My Minor Groups->Create Minor Group                                              | visible |
	  | My Work->My Tasks->Daily View                                                             | visible |
      | My Work->My Tasks->Weekly View                                                            | visible |
      | My Work->My Tasks->Overdue                                                                | visible |
	  | My Work->My Delegated Tasks->Daily View                                                   | visible |
	  | My Work->My Delegated Tasks->Weekly View                                                  | visible |
	  | My Work->My Delegated Tasks->Overdue                                                      | visible |
	  | My Work->My Notifications->Inbox                                                          | visible |
      | My Work->My Notifications->Sent Items                                                     | visible |
      | My Work->My Notifications->Deleted Items                                                  | visible |
	  | Group Work->All Alerts                                                                    | visible |
	  | Group Work->Historical Alerts                                                             | visible |
	  | Group Work->Alerting Subjects                                                             | visible |
	  | Group Work->All Cases                                                                     | visible |
	  | Group Work->All Minor Groups                                                              | visible |
	  | Group Work->Transaction Worklist                                                          | visible |
	  | Group Work->All Screening Batches                                                         | visible |
	  | Back Office->Subjects->Customers                                                          | visible |
	  | Back Office->Subjects->Associated Parties                                                 | visible |
	  | Back Office->Subjects->Counterparties                                                     | visible |
	  | Back Office->Accounts                                                                     | visible |
	  | Back Office->Transactions                                                                 | visible |
	  | Dashboards->Customer Risk Dashboard                                                       | visible |
	  | Dashboards->Alerts Dashboard                                                              | visible |
	  | Dashboards->Cases Dashboard                                                               | visible |
	  | Dashboards->Transaction Filtering MIS                                                     | visible |
	  | Dashboards->Transaction Filtering MIS Alerts                                              | visible |
	  | Dashboards->Sanction & PEP MIS Alerts                                                     | visible |
	  | Administration->Authentication->Users                                                     | visible |
	  | Administration->Authentication->Create User                                               | visible |
	  | Administration->Authentication->Groups                                                    | visible |
	  | Administration->Authentication->Create Group                                              | visible |
	  | Administration->Authentication->Home Page Editor                                          | visible |                                  
	  | Administration->Authentication->LDAP Servers                                              | visible |
	  | Administration->User Monitoring->User Trace Results                                       | visible |
	  | Administration->Authorisation->Roles                                                      | visible |
	  | Administration->Authorisation->Permission Editor                                          | visible |
	  | Administration->Authorisation->Domains                                                    | visible |
	  | Administration->Authorisation->Organizational Units                                       | visible |
	  | Administration->Processing Framework Monitor                                              | visible |
	  | Administration->Auditing->Audit Log Search                                                | visible |
	  | Administration->Auditing->Audit Configuration                                             | visible |
	  | Administration->Auditing->User Summary                                                    | visible |
	  | Administration->Auditing->Permission Analysis                                             | visible |
	  | Administration->Auditing->Role Analysis                                                   | visible |
	  | Administration->Security->Security Classifications                                        | visible |
	  | Administration->Security->Authentication Control                                          | visible |
	  | Administration->Session Management->Active Sessions                                       | visible |
	  | Administration->Session Management->Session Parameters                                    | visible |
	  | Administration->Scheduler->Job Schedules                                                  | visible |
	  | Administration->Connectivity->Dynamic Data Sources                                        | visible |
	  | Administration->Connectivity->DataSource Parameters                                       | visible |
	  | Administration->Connectivity->External Connectors                                         | visible |
	  | Administration->Maintenance->Account Statuses                                             | visible |
	  | Administration->Maintenance->Branches                                                     | visible |
	  | Administration->Maintenance->Countries                                                    | visible |                                             
	  | Administration->Maintenance->Currencies                                                   | visible |
	  | Administration->Maintenance->Customer Statuses                                            | visible |
	  | Administration->Maintenance->Customer Types                                               | visible |
	  | Administration->Maintenance->Lookup List                                                  | visible |
	  | Administration->Maintenance->Lookup Range List                                            | visible |
	  | Administration->Maintenance->Transaction Types                                            | visible |
	  | Administration->System->Installed Modules                                                 | visible |
	  | Administration->System->System Parameters                                                 | visible |
	  | Administration->System->Licencing                                                         | visible |
	  | Administration->Config Management->Menu Editor                                            | visible |
	  | Administration->Config Management->Import Configuration                                   | visible |
	  | Administration->Config Management->Eksport Configuration                                  | visible |
	  | Administration->Operations->Lock Manager                                                  | visible |
	  | Administration->Operations->System Metrics                                                | visible |
	  | Administration->Operations->Server States                                                 | visible |
	  | Administration->Operations->User Activity Traces                                          | visible |                                   
	  | Administration->Operations->Tracing Parameters                                            | visible |
	  | Administration->Operations->Database Release History                                      | visible |
	  | Administration->Operations->Login Notices                                                 | visible |
	  | Administration->Batch Process Monitor                                                     | visible |
	  | Administration->Queuing and Routing->Manage Queues                                        | visible |
	  | Administration->Queuing and Routing->Manage Subscribers                                   | visible |
	  | Administration->Queuing and Routing->Manage Expressions                                   | visible |
	  | Administration->Queuing and Routing->Import Configuration                                 | visible |
	  | Administration->Queuing and Routing->Export Configuration                                 | visible |
	  | Administration->Queuing and Routing->Reload Configuration                                 | visible |
	  | Application Builder->View All Applications                                                | visible |
	  | Application Builder->New Application                                                      | visible |
	  | Application Builder->Wizards->Section Generator                                           | visible |                                    
	  | Application Builder->Wizards->Field Generator                                             | visible |
	  | Application Builder->Import Application                                                   | visible |
	  | Application Builder->Application Parameters                                               | visible |
	  | Application Builder->Reload Applications                                                  | visible |
	  | Application Builder->Search->Recently Chnaged                                             | visible |
	  | Application Builder->Search->General Search                                               | visible |
	  | Application Builder->Set Up->Config Objects                                               | visible |
	  | Application Builder->Set Up->Config Params                                                | visible |
	  | Application Builder->Set Up->App Config                                                   | visible |
	  | Application Builder->Dashboard Manager                                                    | visible |
	  | Application Builder->SQL Test Results                                                     | visible |
	  | Application Builder->Procedures                                                           | visible |
	  | Application Builder->Application Triggers                                                 | visible |
      | Workflow Configurator->Workflows                                                          | visible |
      | Workflow Configurator->Import Workflows                                                   | visible |
      | Workflow Configurator->Export Workflows                                                   | visible |
      | Workflow Configurator->Merge Workflows                                                    | visible |
	  | Workflow Configurator->Reload Workflows                                                   | visible |
      | Workflow Configurator->Consistency Checking Tools                                         | visible |  
      | Watchlist Manager->Lists->DowJones PFA                                                    | visible |                                                                                         
	  | Watchlist Manager->Lists->Standard Lists                                                  | visible |
	  | Watchlist Manager->Lists->Worldcheck                                                      | visible |               
      | Watchlist Manager->Lists->Accuity                                                         | visible |
      | Watchlist Manager->Administration->Model Repository	                                      | visible |
	  | Watchlist Manager->Administration->Data Source Manager                                    | visible |
	  | Watchlist Manager->Administration->Data Source Checks                                     | visible |
	  | Watchlist Manager->Administration->Data Labels                                            | visible |
	  | Watchlist Manager->Administration->Export WLM config                                      | visible |
	  | Watchlist Manager->Administration->Import WLM config                                      | visible |
	  | Watchlist Manager->Administration->Check Reason Manager                                   | visible |
	  | Watchlist Manager->Administration->Text Normalization Rule Sets                           | visible |
	  | Watchlist Manager->Administration->Text Normalization Data Source Rules                   | visible |
      | Watchlist Manager->Administration->Text Normalization Watch List Rules                    | visible |
      | Watchlist Manager->Administration->Text Normalization Test                                | visible |
      | Watchlist Manager->Administration->Normalization Manager	                              | visible |
      | Watchlist Manager->Administration->WLM List Metrics                                       | visible |
      | Watchlist Manager->Administration->WLM Indexes Metrics                                    | visible |
      | Watchlist Manager->Administration->View Coverage Report                                   | visible |
      | Watchlist Manager->Administration->ReCalculate BO Screening Flag                          | visible |
      | Watchlist Manager->Business Areas->Business Area Listing                                  | visible |
      | Watchlist Manager->Business Areas->Create Business Area                                   | visible |             
      | Watchlist Manager->Processing->Batch Processing                                           | visible |
      | Watchlist Manager->Processing->Business Area Processing                                   | visible |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rules                                 | visible |
      | Watchlist Manager->Match Exclusion->Recorded Match Exclusions                             | visible |
      | Watchlist Manager->Match Exclusion->Match Exclusion Groups                                | visible |
      | Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration                  | visible |
      | Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration                  | visible |
      | Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration                  | visible |
      | Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker                          | visible |
      | Watchlist Manager->Ad hoc Lookup                                                          | visible |
      | Watchlist Manager->Email Admin Table           	                                          | visible |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD                 | visible |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model                      | visible |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model                      | visible |
      | Scenario Manager - CDD->Scenario Manager                                                  | visible |
      | Scenario Manager - CDD->Shared List Management                                            | visible |
      | Scenario Manager - CDD->Refresh                                                           | visible |
      | Scenario Manager - CDD->Rescore All                                                       | visible |
      | Services Manager->Services Configuration               	                                  | visible |
      | Services Manager->Import Configuration                                                    | visible |
      | Services Manager->Export Configuration                                                    | visible |
      | Services Manager->Reload Configuration                                                    | visible |
      | Services Manager->Send Test Message                                                       | visible |
      | Services Manager->Send Kafka Message	                                                  | visible |
      | Services Manager->Error Log                                                               | visible |
      | Services Manager->Operations->Monitoring Configuration                                    | visible |
      | Services Manager->Operations->Monitoring                                                  | visible |
      | Services Manager->Acquisition Progress                                                    | visible |
      | Command And Control->Configuration       	                                              | visible |
      | Command And Control->Export Configuration                                                 | visible |
      | Command And Control->Import Configuration                                                 | visible |
      | Command And Control->Reload Configuration                                                 | visible |
      | Command And Control->Report Builder                                                       | visible |
      | Command And Control->Metric Jobs                                                          | visible |
    And I log out