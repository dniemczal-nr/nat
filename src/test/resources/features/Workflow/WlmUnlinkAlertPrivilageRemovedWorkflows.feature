#mvn clean verify -Dtags="@TESTAUTOAI-351" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@Dungeons&Dragons
@TESTAUTOAI-351
@AXAGC-509

Feature: To check if privilege to unlink alert for CoE Investigator is removed

  Background:
    Given I open NetReveal Environment

  @AXAGC-Escalation
  Scenario: As a CoE Alert Analyst I am escalating alert to check privilege for CoE Investigator is removed
    When I log into NetReveal as "test_coe_analyst"
    And I am on Home Page
    Then I assert that the screen ID of the page contains: "EIM_InvestigatorHomePage"
    When I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    And I enter a comment "Test1" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    But I assert that alert has no assignee on Database
    And I am logging out

  Scenario: To check if privilege to unlink alert for CoE Investigator is removed
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I click Link to existing case button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "test" and submit on Action Comment section
    And I click Save button on Select Reason and Comment page
    And I provide and submit a search criteria on Search Case page:
      | field           | value |
      | Case Identifier | %1    |
    And I select first case link on All Alerts page
    And I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    And I assert that there is section Key Actions on WLM Alert Details page
    But I assert that Key Actions section do not have option Unlink on WLM Alert Details page
    And I am logging out