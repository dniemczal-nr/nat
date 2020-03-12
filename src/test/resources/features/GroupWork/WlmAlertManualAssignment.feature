#mvn clean verify -Dtags="@AXAGC-723" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-723" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-386
@AXAGC-723

Feature: The CoE Supervisor should be able to assign manually alerts to the Analyst or Investigator.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: As CoE Supervisor I assign alert that is already in queue to "<User>"
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save alert identifier value for opened alert on WLM Alert Details page
    #Then I assert that alert is locked by checking in database
    When I am on Main Menu
    And I am logging out
    Then I assert that there is no assignee for saved alert in database
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field     | value      |
      | Date From | 11/02/2000 |
      | Alert ID  | saved      |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click Assign button on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_Assign"
    When I search for "<User>" on Alert Assign page
    And I click on matching user credentials from first row on Alert Assign page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "<Alert Status>" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    But I assert that alert ID from header is different than saved alert ID on WLM Alert Details page
    And I assert that saved alert is assigned to "<User Details>" in database
    When I am on Main Menu
    And I am logging out

    Examples:
      | User                  | Alert Status | User Details        |
#     | test_coe_analyst      | New          | Coe Analyst_AT      |
      | test_coe_investigator | Escalated    | Coe Investigator_AT |
