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

Feature: NetReveal User Roles Access test - User Admin

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "testasianuseradmin"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out

    Examples:
      | page                                                                      | title                                           |
      | My Work->Get Next Alert                                                   |                                                 |

      | Administration->Authentication->Users                                     | Users                                           |
      | Administration->Authentication->Create User                               | Create User                                     |
      | Administration->Authentication->Groups                                    | Groups                                          |
      | Administration->Authentication->Create Group                              | Create Group                                    |
      | Administration->Authentication->Home Page Editor                          | Home Page Editor                                |
      | Administration->Authentication->LDAP Servers                              | LDAP Server List                                |
      | Administration->Authorisation->Roles                                      | Roles                                           |
      | Administration->Authorisation->Permission Editor                          | Permission Editor                               |
      | Administration->Authorisation->Domains                                    | Domains                                         |
      | Administration->Authorisation->Organizational Units                       | Organizational Units                            |
      | Administration->Auditing->Audit Log Search                                | Audit Log Search                                |
      | Administration->Auditing->Audit Configuration                             | Audit Configuration                             |
      | Administration->Auditing->User Summary                                    | User Summary                                    |
      | Administration->Auditing->Permission Analysis                             | Permission Analysis                             |
      | Administration->Auditing->Role Analysis                                   | Role Analysis                                   |
      | Administration->Session Management->Active Sessions                       | Active Sessions                                 |
      | Administration->Session Management->Session Parameters                    | Session Parameters                              |
      | Administration->Queueing and Routing->Manage Queues                       | Manage Queues                                   |
      | Administration->Queueing and Routing->Manage Subscribers                  | Manage Subscribers                              |
      | Administration->Queueing and Routing->Manage Workflow Rules               | Manage Rules                                    |
      | Administration->Queueing and Routing->Manage Expressions                  | Manage Expressions                              |
      | Administration->Queueing and Routing->Import Configuration                | Import Workflow Rules Configuration             |
      | Administration->Queueing and Routing->Export Configuration                | Export Configuration                            |
      | Administration->Queueing and Routing->Reload Configuration                |                                                 |

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "axagcuseradmeu"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out

    Examples:
      | page                                                                      | title                                           |
      | My Work->Get Next Alert                                                   |                                                 |

      | Administration->Authentication->Users                                     | Users                                           |
      | Administration->Authentication->Create User                               | Create User                                     |
      | Administration->Authentication->Groups                                    | Groups                                          |
      | Administration->Authentication->Create Group                              | Create Group                                    |
      | Administration->Authentication->Home Page Editor                          | Home Page Editor                                |
      | Administration->Authentication->LDAP Servers                              | LDAP Server List                                |
      | Administration->Authorisation->Roles                                      | Roles                                           |
      | Administration->Authorisation->Permission Editor                          | Permission Editor                               |
      | Administration->Authorisation->Domains                                    | Domains                                         |
      | Administration->Authorisation->Organizational Units                       | Organizational Units                            |
      | Administration->Auditing->Audit Log Search                                | Audit Log Search                                |
      | Administration->Auditing->Audit Configuration                             | Audit Configuration                             |
      | Administration->Auditing->User Summary                                    | User Summary                                    |
      | Administration->Auditing->Permission Analysis                             | Permission Analysis                             |
      | Administration->Auditing->Role Analysis                                   | Role Analysis                                   |
      | Administration->Session Management->Active Sessions                       | Active Sessions                                 |
      | Administration->Session Management->Session Parameters                    | Session Parameters                              |
      | Administration->Queueing and Routing->Manage Queues                       | Manage Queues                                   |
      | Administration->Queueing and Routing->Manage Subscribers                  | Manage Subscribers                              |
      | Administration->Queueing and Routing->Manage Workflow Rules               | Manage Rules                                    |
      | Administration->Queueing and Routing->Manage Expressions                  | Manage Expressions                              |
      | Administration->Queueing and Routing->Import Configuration                | Import Workflow Rules Configuration             |
      | Administration->Queueing and Routing->Export Configuration                | Export Configuration                            |
      | Administration->Queueing and Routing->Reload Configuration                |                                                 |