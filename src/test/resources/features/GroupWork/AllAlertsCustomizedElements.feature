#mvn clean verify -Dtags="@TESTAUTOAI-300" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Tests changes on All Alerts screen

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @FromAXAWithLove
  @TESTAUTOAI-300
  @AXAGC-187
  Scenario: Check if drop downs items are added correctly on All Alerts screen
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts screen
    Then I assert that the title of the page contains: "INS: Search Alerts"
    And I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I assert that dropdown contains option with text on All Alerts page
      | dropdown name               | dropdown option  |
      | Create New Case             | AML - Insurance  |
      | Create New Alert            | AML - Insurance  |
      | Type/Sub-Type               | AML - Insurance  |
      | Link alert(s) to a new case | AML - Insurance  |
#      | Organization Unit           | Europe             | - waiting for data
    And I assert that fields on All Alerts page are:
      | Policy Holder Name: |
      | Policy ID:          |
      | Party Type:         |
    And I assert that elements are displayed on list table on All Alerts page:
      | Party Type |
      | Compare    |
    And I am on Main Menu
    And I am logging out