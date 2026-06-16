#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-267Menu -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-267Menu
@snb_apps_93_1.3.0
@snb_apps_93_006
@2098-test-evidence

Feature: SSSMP1VUIO-267-Query Team Menu permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if Query Team can navigate to all required menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I assert that menu item: "Group Work->Query Team Alert Search" "is" available
    And I open menu item: "Group Work->Query Team Alert Search"
    Then I am logging out

    Examples:
      | users      |
      | query_user |

  Scenario Outline: Verify if Query Team does not see prohibited menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I fetch and store all of the menu items available
    Then I compare the actual menu items with expected

      | My Work                                          | False        | False  |
      | Group Work->All Alerts                           | False        | False  |
      | Group Work->All Cases                            | False        | False  |
      | Group Work->Hibernated Alerts                    | False        | False  |
      | Group Work->Alerting Subjects                    | False        | False  |
      | Group Work->All Minor Groups                     | False        | False  |
      | Group Work->All E-Files                          | False        | False  |
      | Group Work->Transaction Worklist                 | False        | False  |
      | Group Work->Transaction Secondary Status         | False        | False  |
      | Group Work->All Screening Batches                | False        | False  |
      | Back Office                                      | False        | False  |
      | Dashboards                                       | False        | False  |
      | Administration                                   | False        | False  |
      | Application Builder                              | False        | False  |
      | Workflow Configurator                            | False        | False  |
      | Watchlist Manager                                | False        | False  |
      | Scenario Manager - IETWLMTF                      | False        | False  |
      | Scenario Manager - IETWLMSP                      | False        | False  |
      | Services Manager                                 | False        | False  |
      | Command And Control                              | False        | False  |
      | Compliance Simulation                            | False        | False  |
    Then I am logging out

    Examples:
      | users      |
      | query_user |
