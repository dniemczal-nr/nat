#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-268 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true


@Background

@snb_apps_93
@SSSMP1VUIO-269
@snb_apps_93_1.2.0

Feature: SSSMP1VUIO-269-Verify SSU Admin user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Non SSU Admin user can access expected Standard Lists

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I see the following values in field-value pairs in Lists section
    | Expected Key                                   | Expected Value          |
    | AML Monitoring Exclusion List-SARIE            |  Generic List           |
    | AML Monitoring List - SARIE                    |  Generic List           |
    | AML Monitoring List - SWIFT                    |  Generic List           |
    | High Risk Countries List                       |  Generic List           |
    | Internal BIC Codes List                        |  Generic List           |
    | Internal Currency List                         |  Generic List           |
    | Internal Keywords List                         |  Generic List           |
    | OFAC Country List                              |  Generic List           |
    | SNB Internal Exclusion List                    |  Generic List           |
    | SNB Internal List                              |  Generic List           |
    | Worldcheck SARIE Exclusion List                |  Generic List           |
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Accuity"

    Examples:

      | user      |
      | ssu_admin |

  Scenario Outline: Verify if SSU Admin can navigate to all required menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    #Test Main Menu Administration Queuing and Routing accessibility
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    And I see page with title: "Manage Queues"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage My Queues"
    And I see page with title: "Manage My Queues"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I see page with title: "Manage Subscribers"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Workflow Rules"
    And I see page with title: "Manage Rules"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Expressions"
    And I see page with title: "Manage Expressions"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Import Configuration"
    And I see page with title: "Import Workflow Rules Configuration"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Export Configuration"
    And I see page with title: "Export Configuration"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Reload Configuration"
    #test match exclusion accessibility
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    Then I see page with title: "Match Exclusion Rules"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Recorded Match Exclusions"
    Then I see page with title: "Recorded Match Exclusions"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Groups"
    Then I see page with title: "Match Exclusion Groups"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration"
    Then I see page with title: "Reload Match Exclusion Configuration"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Export Match Exclusion Configuration"
    Then I see page with title: "Export Match Exclusion Configuration"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration"
    Then I see page with title: "Import Match Exclusion Configuration"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rule Checker"
    Then I see page with title: "Match Exclusion Rule Checker"

    Examples:
      | users     |
      | ssu_admin |

  Scenario Outline: Verify if SSU Admin does not see unpermitted menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected
    #    | path to menu item | is path expected | is submenu |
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
      | Watchlist Manager->Administration     | False | False |
      | Watchlist Manager->Lists->Worldcheck  | False | False |
      | Watchlist Manager->Business Areas     | False | False |
      | Watchlist Manager->Processing         | False | False |


    Examples:
      | users             |
      | ssu_admin         |