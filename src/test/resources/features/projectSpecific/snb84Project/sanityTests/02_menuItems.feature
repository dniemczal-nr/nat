#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=
#snb_qa1 -Dcucumber.filter.tags=@SNBv8_MenuItems

@SNBv8_MenuItems

Feature: Test of accessibility of NetReveal menu items for users

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    Examples:
      | user  | page                                                                     | title                                    | isItemAvailable | isStepActive |
    #My Work
      | admin | My Work->Home                                                            | Home Page                                | is              | is not       |
    # My Alerts
      | admin | My Work->My Alerts                                                       |                                          | is              | is not       |
      | admin | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is              | is           |
      | admin | My Work->My Alerts->Create Alert                                         | Create Alert                             | is              | is           |
    # Get Next SP Alert
      | admin | My Work->Get Next SP Alert                                               |                                          | is              | is           |
    # Get Next TF Alert
      | admin | My Work->Get Next TF Alert                                               |                                          | is              | is           |
    # My Cases
      | admin | My Work->My Cases                                                        |                                          | is              | is not       |
      | admin | My Work->My Cases->My Active Cases                                       | My Cases                                 | is              | is           |
      | admin | My Work->My Cases->Create Case                                           | Create Case                              | is              | is           |
    # My Minor Groups
      | admin | My Work->My Minor Groups                                                 |                                          | is              | is not       |
      | admin | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is              | is           |
      | admin | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is              | is           |
    # My Tasks
      | admin | My Work->My Tasks                                                        |                                          | is              | is not       |
      | admin | My Work->My Tasks->Daily View                                            | My Tasks                                 | is              | is           |
      | admin | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is              | is           |
      | admin | My Work->My Tasks->Overdue                                               | My Tasks                                 | is              | is           |
    # My Delegated Tasks
      | admin | My Work->My Delegated Tasks                                              |                                          | is              | is not       |
      | admin | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is              | is           |
      | admin | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is              | is           |
      | admin | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is              | is           |
    # My Notifications
      | admin | My Work->My Notifications                                                |                                          | is              | is not       |
      | admin | My Work->My Notifications->Inbox                                         | Notifications                            | is              | is           |
      | admin | My Work->My Notifications->Sent Items                                    | Notifications                            | is              | is           |
      | admin | My Work->My Notifications->Deleted Items                                 | Notifications                            | is              | is           |
    #Group Work
      | admin | Group Work                                                               |                                          | is              | is not       |
      | admin | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      | admin | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      | admin | Group Work->All Screening Batches                                        | All Screening Batches                    | is              | is           |
      #| admin | Group Work->Acquisition Progress                                         | Acquisition Progress                     | no              | is not       |
      | admin | Group Work->All Minor Groups                                             | Search Minor Groups                      | is              | is           |
      | admin | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      | admin | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is              | is           |
    #Back Office
    #Subjects
      | admin | Back Office                                                              |                                          | is              | is not       |
      | admin | Back Office->Subjects->Customers                                         | Search Subjects                          | is              | is           |
      | admin | Back Office->Subjects->Associated Parties                                | Search Subjects                          | is              | is           |
      | admin | Back Office->Subjects->Counterparties                                    | Search Subjects                          | is              | is           |
      | admin | Back Office->Transactions                                                | Search Transactions                      | is              | is           |
      | admin | Back Office->Cards                                                       | Search Cards                             | is              | is           |
      | admin | Back Office->Events                                                      | Search Events                            | is              | is           |
      | admin | Back Office->Accounts                                                    | Search Accounts                          | is              | is           |
    #Dashboards
      | admin | Dashboards                                                               |                                          | is              | is not       |
      | admin | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is              | is           |
      | admin | Dashboards->Sanction & PEP MIS Alerts                                    | Sanction & PEP MIS                       | is              | is           |
      | admin | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is              | is           |
    #Administration
      | admin | Administration                                                           |                                          | is              | is not       |
                  # Authentication
      | admin | Administration->Authentication                                           |                                          | is              | is not       |
      | admin | Administration->Authentication->Users                                    | Users                                    | is              | is           |
      | admin | Administration->Authentication->Create User                              | Create User                              | is              | is           |
      | admin | Administration->Authentication->Groups                                   | Groups                                   | is              | is           |
      | admin | Administration->Authentication->Create Group                             | Create Group                             | is              | is           |
      | admin | Administration->Authentication->Home Page Editor                         | Home Page Editor                         | is              | is           |
      | admin | Administration->Authentication->LDAP Servers                             | LDAP Server List                         | is              | is           |
                  # User Monitoring
      | admin | Administration->User Monitoring                                          |                                          | is              | is not       |
      | admin | Administration->User Monitoring->User Trace Results                      | User Trace Results                       | is              | is           |
                  # Authorisation
      | admin | Administration->Authorisation                                            |                                          | is              | is not       |
      | admin | Administration->Authorisation->Roles                                     | Roles                                    | is              | is           |
      | admin | Administration->Authorisation->Permission Editor                         | Permission Editor                        | is              | is           |
      | admin | Administration->Authorisation->Domains                                   | Domains                                  | is              | is           |
      | admin | Administration->Authorisation->Organizational Units                      | Organizational Units                     | is              | is           |
                  # Auditing
      | admin | Administration->Auditing                                                 |                                          | is              | is not       |
      | admin | Administration->Auditing->Audit Log Search                               | Audit Log Search                         | is              | is           |
      | admin | Administration->Auditing->Audit Configuration                            | Audit Configuration                      | is              | is           |
      | admin | Administration->Auditing->User Summary                                   | User Summary                             | is              | is           |
      | admin | Administration->Auditing->Permission Analysis                            | Permission Analysis                      | is              | is           |
      | admin | Administration->Auditing->Role Analysis                                  | Role Analysis                            | is              | is           |
                  # Security
      | admin | Administration->Security                                                 |                                          | is              | is not       |
      | admin | Administration->Security->Security Classifications                       | Security Classifications                 | is              | is           |
      | admin | Administration->Security->Authentication Control                         | Authentication Control                   | is              | is           |
                  # Session Management
      | admin | Administration->Session Management                                       |                                          | is              | is not       |
      | admin | Administration->Session Management->Active Sessions                      | Active Sessions                          | is              | is           |
      | admin | Administration->Session Management->Session Parameters                   | Session Parameters                       | is              | is           |
                  # Scheduler
      | admin | Administration->Scheduler                                                |                                          | is              | is not       |
      | admin | Administration->Scheduler->Job Schedules                                 | Job Schedules                            | is              | is           |
                  # Connectivity
      | admin | Administration->Connectivity                                             |                                          | is              | is not       |
                  # Maintenance
      | admin | Administration->Maintenance                                              |                                          | is              | is not       |
      | admin | Administration->Maintenance->Account Statuses                            | Account Statuses                         | is              | is           |
      | admin | Administration->Maintenance->Product Source Types                        | Product Source Types                     | is              | is           |
      | admin | Administration->Maintenance->Branches                                    | Branches                                 | is              | is           |
      | admin | Administration->Maintenance->Countries                                   | Countries                                | is              | is           |
      | admin | Administration->Maintenance->Currencies                                  | Currencies                               | is              | is           |
      | admin | Administration->Maintenance->Customer Statuses                           | Customer Statuses                        | is              | is           |
      | admin | Administration->Maintenance->Customer Types                              | Customer Types                           | is              | is           |
      | admin | Administration->Maintenance->Lookup List                                 | Lookup Types                             | is              | is           |
      | admin | Administration->Maintenance->Lookup Range List                           | Lookup Range Types                       | is              | is           |
      | admin | Administration->Maintenance->Transaction Types                           | Transaction Types                        | is              | is           |
                  # System
      | admin | Administration->System                                                   |                                          | is              | is not       |
      | admin | Administration->System->Installed Modules                                | Installed Modules                   | is           | is       |
      | admin | Administration->System->System Parameters                                | System Parameters                   | is           | is       |
      | admin | Administration->System->Licencing                                        | Licencing                           | is           | is       |
                  # Config Management
      | admin | Administration->Config Management                                        |                                          | is              | is not       |
      | admin | Administration->Config Management->Menu Editor                           | Menu Editor                              | is              | is           |
      | admin | Administration->Config Management->Import Configuration                  | Configuration                            | is              | is           |
      | admin | Administration->Config Management->Export Configuration                  | Base Platform Configuration Export       | is              | is           |
                  # Operations
      | admin | Administration->Operations                                               |                                          | is              | is not       |
      | admin | Administration->Operations->Lock Manager                                 | Lock Manager                             | is              | is           |
      | admin | Administration->Operations->System Metrics                               | System Metrics                           | is              | is           |
      | admin | Administration->Operations->Server States                                | Server States                            | is              | is           |
      | admin | Administration->Operations->User Activity Traces                         | User Activity Traces                     | is              | is           |
      | admin | Administration->Operations->Tracing Parameters                           | Tracing Parameters                       | is              | is           |
      | admin | Administration->Operations->Database Release History                     | Database Release History                 | is              | is           |
      | admin | Administration->Operations->Login Notices                                | Login Notices                            | is              | is           |
                  # Batch Process Monitor
      | admin | Administration->Batch Process Monitor                                    | Batch Processes                          | is              | is           |
                  # Queuing and Routing
      | admin | Administration->Queuing and Routing                                      |                                          | is              | is           |
      | admin | Administration->Queuing and Routing->Manage Queues                       | Manage Queues                            | is              | is           |
      | admin | Administration->Queuing and Routing->Manage Subscribers                  | Manage Subscribers                       | is              | is           |
      | admin | Administration->Queuing and Routing->Manage Workflow Rules               | Manage Rules                             | is              | is           |
      | admin | Administration->Queuing and Routing->Manage Expressions                  | Manage Expressions                       | is              | is           |
      | admin | Administration->Queuing and Routing->Import Configuration                | Import Workflow Rules Configuration      | is              | is           |
      | admin | Administration->Queuing and Routing->Export Configuration                | Export Configuration                     | is              | is           |
    #Command And Control
      | admin | Command And Control                                                      |                                          | is              | is not       |
      | admin | Command And Control->Configuration                                       | Command And Control                      | is              | is           |
      | admin | Command And Control->Export Configuration                                | Command And Control                      | is              | is           |
      | admin | Command And Control->Import Configuration                                | Import Configuration                     | is              | is           |
      | admin | Command And Control->Reload Configuration                                |                                          | is              | is not       |
      | admin | Command And Control->Report Builder                                      | Report Builder                           | is              | is           |
      | admin | Command And Control->Metric Jobs                                         | Metric Populator Jobs                    | is              | is           |
    #Workflow Configurator
      | admin | Workflow Configurator                                                    |                                          | is              | is not       |
      | admin | Workflow Configurator->Workflows                                         | Workflow List                            | is              | is           |
      | admin | Workflow Configurator->Import Workflows                                  | Workflow Import/Export                   | is              | is           |
      | admin | Workflow Configurator->Export Workflows                                  | Workflow Export                          | is              | is           |
      | admin | Workflow Configurator->Merge Workflows                                   | Workflow Merge                           | is              | is           |
      | admin | Workflow Configurator->Reload Workflows                                  |                                          | is              | is           |
      | admin | Workflow Configurator->Consistency Checking Tools                        | Consistency Checking Tools               | is              | is           |
    #Services Manager
      | admin | Services Manager                                                         |                                          | is              | is not       |
      | admin | Services Manager->Services Configuration                                 | Services Manager                         | is              | is           |
      | admin | Services Manager->Import Configuration                                   | Import Configuration                     | is              | is           |
      | admin | Services Manager->Export Configuration                                   | Services Manager                         | is              | is           |
      | admin | Services Manager->Reload Configuration                                   |                                          | is              | is not       |
      | admin | Services Manager->Send Test Message                                      | Send Real-Time Message                   | is              | is           |
      | admin | Services Manager->Error Log                                              | Services Manager Error Log               | is              | is           |
      | admin | Services Manager->Operations->Monitoring Configuration                   | Operations Monitoring Details            | is              | is           |
      | admin | Services Manager->Operations->Monitoring                                 | Operations Monitoring Details            | is              | is           |
      | admin | Services Manager->Acquisition Progress                                   | Acquisition Progress                     | is              | is           |
    #Scenario Manager
      | admin | Scenario Manager                                                         |                                          | is              | is not       |
      #| admin | Scenario Manager->Scenario Manager                                       | Configurations                           | is              | is           |
      | admin | Scenario Manager->Scenario Manager Lists                                 | Top Level Configurations                 | is              | is           |
      | admin | Scenario Manager->System Log                                             | System Log                               | is              | is           |
      | admin | Scenario Manager->Bulk Operations                                        | SM Bulk Operations - List Operations     | is              | is           |
