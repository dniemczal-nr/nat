#mvn clean verify -Dtags="@85" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@85" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@EBE000320-2647
@ignore
@NetReveal
@P2
@85
@EBE000320-2855

Feature: Verify that on Transaction Filtering MIS Report and on Transaction Filtering MIS Alert Report screens columns are displayed correctly

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "qa_tasks_l1_supervisor_2"
    And I am on Main Menu

  @85-1
  @Positive
  Scenario: Check that on Transaction Filtering MIS Report Date Source column is present and Currency column is not present
    When I open menu item: "Dashboards->Transaction Filtering MIS"
    Then I assert that screen ID of the page contains: "WLM__TransactionFilteringReportMIS_EimInt"
    When I set alert date between fields to now and ten days in the past on Transaction Filtering MIS screen
    And I click button with label: "Submit"
    Then I assert that "Data Source" column is present on Transaction Filtering MIS screen
    And I assert that "Currency" column is not present on Transaction Filtering MIS screen
    And I am on Main Menu
    And I log out

  @85-2
  @Positive
  Scenario: Check that on Transaction Filtering MIS Alerts report Transaction ID column is present
    When I open menu item: "Dashboards->Transaction Filtering MIS Alerts"
    Then I assert that screen ID of the page contains: "WLM__TransactionFilteringMISAlertsReport"
    When I click button with label: "Submit"
    Then I assert that "Transaction ID" column is present on Transaction Filtering MIS Alerts screen
    And I am on Main Menu
    And I log out