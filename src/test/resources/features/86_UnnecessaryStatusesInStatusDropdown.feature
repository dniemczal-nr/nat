#mvn clean verify -Dtags="@86" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0732 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@86" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@EBE000320-2727
@ignore
@NetReveal
@P2
@86
@EBE000320-2737

Feature: Verify that on All Alerts and My Alerts screens the statuses dropdowns from searching results table contain only WLM related options

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "qa_4eyesrules_l2_investigator_1"
    And I am on Main Menu

  @86-1
  @Positive
  Scenario: Check that on All Alerts screen in searching result table the status dropdown contains only WLM related options
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    Then I assert that screen ID of the page contains: "AlertSearch"
    And I assert that dropdown for Status column contains only following options on All Alerts screen:
#      | L1 Close                |
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    And I am on Main Menu
    And I log out

    @86-2
    @Positive
    Scenario: Check that on My Alerts screen in searching result table the status dropdown contains only WLM related options
    When I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "Watch List Manager"
    Then I assert that screen ID of the page contains: "WLM__MyAlertsSearch"
    And I assert that dropdown for Status column contains only following options on My Alerts screen:
#      | L1 Close                |
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    And I am on Main Menu
    And I log out