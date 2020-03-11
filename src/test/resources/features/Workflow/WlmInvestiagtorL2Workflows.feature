#mvn clean verify -Dtags="@AXAGC-418" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@EnterTheDragon
@HappyNewSprint
@Dungeons&Dragons
@TESTAUTOAI-349
@AXAGC-418

Feature: As CoE Alerts Investigator (L2) I should be able to do the actions

  Background:
    Given I open NetReveal Environment

  @AXAGC-Escalation
  Scenario: As a CoE Alert Analyst I am escalating alert so it can be found in the L2 queue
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
    And I assert that alert has no assignee on Database
    When I am on Main Menu
    And I am logging out

  @AXAGC-Escalation-Closed
  Scenario: As a COE Supervisor L2 I should be able to close escalated alert
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Close button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed L2" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @AXAGC-Escalation-Whitelisted
  Scenario: As a CoE Alert Analyst I am escalating alert so it can be found in the L2 queue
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

  @AXAGC-Whitelisted
  Scenario: As a COE Supervisor L2 I should be able to whitelist escalated alert
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I select all matches and click on Exclude button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Whitelisted" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @AXAGC-Escalation-Awaiting_information_referred_closed
  Scenario: As a CoE Alert Analyst I am escalating alert so it can be found in the L2 queue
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

  @AXAGC-Awaiting_information_referred_closed
  Scenario: As a COE Supervisor L2 I should be able to perform awaiting information, info received workflow from escalated alert and close workflow from referred alert
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Request Information button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Awaiting Information" on WLM Alert Details page
    When I click Info Received button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Referred" on WLM Alert Details page
    When I click Close button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed L2" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @AXAGC-Escalation-Awaiting_information_referred_whitelisted
  Scenario: As a CoE Alert Analyst I am escalating alert so it can be found in the L2 queue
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
    And I assert that alert has no assignee on Database
    When I am on Main Menu
    And I am logging out

  @AXAGC-Awaiting_information_referred_whitelisted
  Scenario: As a COE Supervisor L2 I should be able to perform whitelist workflow from referred alert
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Request Information button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Awaiting Information" on WLM Alert Details page
    When I click Info Received button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Referred" on WLM Alert Details page
    When I select all matches and click on Exclude button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Whitelisted" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @AXAGC-Escalation-awaiting_information_referred_linkedToNewCase
  Scenario: As a CoE Investigator I create case to make sure that I am able to link alert to an existing case
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I click button with label Create New Case on All Cases page
    Then I assert that the screen ID of the page contains: "EIM__CreateCaseStep1"
    When I provide data and execute Create New Case workflow:
      | field             | value                                   |
      | Name              | Case for AXAGC-418                      |
      | Description       | Case created by AT for ticket AXAGC-418 |
      | Type/Sub-Type     | WLM                                     |
      | Organization Unit | ES                                      |
      | Risk              | Low                                     |
      | Case Reason       | Further Investigation on Case           |
      | Due Date          | 01/01/2025                              |
    Then I assert that workflow action is completed successfully on Case Details page
    When I am on Main Menu
    And I am logging out

  @AXAGC-Escalation-Awaiting_information_referred_linkedToExistingCase
  Scenario: As a CoE Alert Analyst I am escalating alert so it can be found in the L2 queue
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

  @AXAGC-Awaiting_information_referred_linkedToExistingCase
  Scenario: As a CoE Alert Investigator I want to link an alert to the existing case from alert with status referred
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I save alert identifier value for opened alert on WLM Alert Details page
    And I click Request Information button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Awaiting Information" on WLM Alert Details page
    When I click Info Received button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Referred" on WLM Alert Details page
    When I click Link to existing case button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "test" and submit on Action Comment section
    And I click Save button on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    And I perform Link to existing case workflow on Select Reason And Comment page
    And I provide and submit a search criteria on Search Case page:
      | field     | value              |
      | Case Name | Case for AXAGC-418 |
    And I select first case link on All Alerts page
    And I fill fields To, CC, Body with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @AXAGC-Escalation-awaiting_information_referred_linkedToNewCase
  Scenario: As a CoE Alert Analyst I am escalating alert so it can be found in the L2 queue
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

  @AXAGC-Awaiting_information_referred_linkedToNewCase
  Scenario: As a CoE Alert Investigator I want to link an alert to new case from alert with status referred
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Request Information button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Awaiting Information" on WLM Alert Details page
    When I click Info Received button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Referred" on WLM Alert Details page
    When I click Link alert to new case button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "test" and submit on Action Comment section
    And I click Save button on Select Reason and Comment page
    And I provide data and execute Create New Case workflow:
      | field             | value                         |
      | Name              | Case for AXAGC-418 (new case) |
      | Description       | Test                          |
      | Type/Sub-Type     | Sanctions & PEP               |
      | Organization Unit | ES                            |
      | Risk              | Low                           |
      | Case Reason       | Further Investigation on Case |
      | Due Date          | 01/08/2021                    |
    And I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that status of the case is "Under Investigation" on Case Details page
    When I click on first alert id link on Case Details page
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out