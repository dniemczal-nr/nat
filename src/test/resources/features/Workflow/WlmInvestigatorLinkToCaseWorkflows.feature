#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@EnterTheDragon
@TESTAUTOAI-327
@AXAGC-329

Feature: As a CoE Alert Investigator I want to link an alert to the case in case I confirm the match of an alert

  Background:
    Given I open NetReveal Environment

  @AXAGC-Escalation
  Scenario: As a CoE Alert Analyst I provide Escalated alert to link an alert to the case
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
    When I am on Main Menu
    And I am logging out

  Scenario: As a CoE Alert Investigator I want to link an alert to the case in case I confirm the match of an alert
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I click Link alert to new case button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    And I click Save button on Select Reason and Comment page
    And I provide data and execute Create New Case workflow:
      | field             | value                         |
      | Name              | Test                          |
      | Description       | Test                          |
      | Type/Sub-Type     | Sanctions & PEP               |
      | Organization Unit | ES                            |
      | Risk              | Low                           |
      | Case Reason       | Further Investigation on Case |
      | Due Date          | 01/08/2021                    |
    And I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  Scenario: As a CoE investigator I create case to make sure that I am able to link alert to an existing case
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I click button with label Create New Case on All Cases page
    Then I assert that the screen ID of the page contains: "EIM__CreateCaseStep1"
    When I provide data and execute Create New Case workflow:
      | field             | value                                   |
      | Name              | Case for AXAGC-329                      |
      | Description       | Case created by AT for ticket AXAGC-329 |
      | Type/Sub-Type     | WLM                                     |
      | Organization Unit | CH                                      |
      | Risk              | Low                                     |
      | Case Reason       | Further Investigation on Case           |
      | Due Date          | 01/01/2025                              |
    And I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that workflow action is completed successfully on Case Details page
    When I am on Main Menu
    And I am logging out

  @AXAGC-Escalation
  Scenario: As a CoE Alert Analyst I provide Escalated alert to link an alert to the case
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
    When I am on Main Menu
    And I am logging out

  Scenario: As a CoE Alert Investigator I want to link an alert to the case in case I confirm the match of an alert
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I click Link to existing case button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    And I click Save button on Select Reason and Comment page
    And I provide and submit a search criteria on Search Case page:
      | field           | value |
      | Case Identifier | %1    |
    And I select first case link on All Alerts page
    And I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out