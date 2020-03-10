#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@EnterTheDragon
@HappyNewSprint
@Dungeons&Dragons
@TESTAUTOAI-332
@AXAGC-331

Feature: As a CoE Alert Supervisor L2 I want to assign/reassign the alert to a different CoE Alert Investigator

  Background:
    Given I open NetReveal Environment

  Scenario: As a CoE Alert Supervisor L2 I want to assign/reassign the alert to CoE Alert Investigator
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I save alert identifier values for first "1" alerts in Matching Alerts section on All Alerts page
    And I save alert status value for first alert in Matching Alerts section on All Alerts page
    And I select check box for first "1" alerts in Matching Alerts section on All Alerts page
    And I click on Assign button on All Alerts page
    And I search and select user "Coe Investigator_AT" on Assign Alert workflow
    And I enter a comment "AT test" and submit on Action Comment section
    And I enter email address "centos@localhost.ld" and send a test message on Assign Alert workflow
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I assert that workflow action is completed successfully on All Alerts page
    And I assert that saved alert status is unchanged on All Alerts page
    And I assert that first alert is assigned to user "test_coe_investigator" on All Alerts page
    When I am on Main Menu
    And I am logging out