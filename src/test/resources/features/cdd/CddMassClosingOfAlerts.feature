#mvn clean verify -Dtags="@AXAGC-1071" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-1071" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@ClosingCddAlerts
@GenerationOfTestData

#Mass closing cdd alerts in order to generate later on ODD alerts - needed for generation of test data
Feature: As a Local Entity Supervisor I want to perform actions for CDD/ODD alerts

  Background:
    Given I open NetReveal Environment

  Scenario: I close CDD alerts in status new
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field             | value                     |
      | Date From         | 01/10/2009                |
      | Type/Sub-Type     | CDD - Customer Acceptance |
      | Active/Inactive   | Active                    |
      | Status            | New                       |
      | Organization Unit | ES                        |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click on "Close Accept" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert"
    When I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "automated test" and submit on Action Comment section
    Then I assert that status of the alert is "Closed Accepted" on CDD Alert Details page