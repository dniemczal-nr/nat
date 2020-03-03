#mvn clean verify -Dtags="@TESTAUTOAI-298" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Tests changes on Alert Details page

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu

  @FromAXAWithLove
  @TESTAUTOAI-298
  @AXAGC-187
  Scenario: Check content of Alert Details page
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I search for alert that has linked operation ID on All Alerts page
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that there are tabs with below labels on Alert Details page:
     | Customer Policies |
    And I assert that dropdown contains option with text on Alerts Details page
     | dropdown name               | dropdown option |
     | Create New Case             | AML - Insurance |
     | Create New Alert            | AML - Insurance |
    And I assert that dropdown do not contains option with text on Alerts Details page
      | dropdown name         | dropdown option |
      | Subjects              | Counterparties  |
      | Entities              | Transactions    |
      | Entities              | CB Transactions |
      | Entities              | Accounts        |
      | Entities              | Cards           |
    And I assert that following columns are present on Alert Details page:
      | Operation ID  |
      | Policy ID     |
      | Policy Name   |
      | Policy Viewer |
    And I assert that Operation button is present on Alert Details page