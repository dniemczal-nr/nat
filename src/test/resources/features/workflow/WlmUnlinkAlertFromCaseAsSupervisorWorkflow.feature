#mvn clean verify -Dtags="@TESTAUTOAI-375" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-366-tabs_switching" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-375
@AXAGC-646

Feature: As CoE Alert Supervisor L2 I want to unlink alert from the case

  Background:
    Given I open NetReveal Environment

  @AXAGC-helper
  Scenario: As CoE Alert Analyst I escalate the alert so CoE Investigator can link it to new case
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Escalate button on WLM Alert Details page
    And I enter a comment "AT" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    And I assert that alert has no assignee on Database
    When I am on Home Page
    And I log out

  @AXAGC-helper
  Scenario: As a CoE Alert Investigator I want to link an alert to new case so CoE Supervisor L2 can unlink it
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I hover mouse over available Key Actions area on WLM Alert Details page
    When I click Link alert to new case button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "AT" and submit on Action Comment section
    And I click Save button on Select Reason and Comment page
    And I provide data and execute Create New Case workflow:
      | field             | value                         |
      | Name              | AXAGC-646-test                |
      | Description       | AXAGC-646-test                |
      | Type/Sub-Type     | Sanctions & PEP               |
      | Organization Unit | ES                            |
      | Risk              | Low                           |
      | Case Reason       | Further Investigation on Case |
      | Due Date          | 01/08/2021                    |
    And I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that status of the case is "Under Investigation" on WLM Case Details page
    When I am on Home Page
    And I log out

  Scenario: As CoE Alert Supervisor L2 I want to unlink alert from the case
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field         | value          |
      | Date From     | 01/10/2009     |
      | Case Name     | AXAGC-646-test |
      | Type/Sub-Type | WLM            |
    And I go to details of case from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__iCaseDetails"
    When I save case ID on WLM Case Details page
    And I go to details of alert from first row on WLM Case Details page
    And I click Unlink button on WLM Alert Details page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Under Investigation - Case Rejected" on WLM Alert Details page
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field           | value |
      | Case Identifier | saved |
    And I select first not locked case link on All Cases page
    And I unlink alerts if there are any by entering them and clicking on Unlink buttons on WLM Case Details page
    Then I assert that status of the case is "Inactive" on WLM Case Details page
    When I am on Home Page
    And I log out