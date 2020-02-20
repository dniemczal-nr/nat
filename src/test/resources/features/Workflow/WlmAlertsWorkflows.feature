#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Tests roles and workflows in managing WLM alert queues

  Background:
    Given I open NetReveal Environment

  @EnterTheDragon
  @TESTAUTOAI-320
  @AXAGC-319
  @R-446
  Scenario: As a CoE Alert Analyst I want to have access to alerts which should be investigated in the first place
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I save alert identifier value for opened alert on WLM Alert Details page
    And I am on Main Menu
    When I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that saved alert identifier value is same as opened alert on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-333
  @AXAGC-320
  @R-444
  Scenario: As a CoE Alert Analyst I want to mark false-positive WLM alerts as part of my investigation
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I select all matches and click on Exclude button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Whitelisted" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-321
  @AXAGC-321
  @R-445
  Scenario: As a CoE Alert Analyst I want to close WLM alerts without excluding any alerts matches
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save Excluded statuses for All Matches and Individual Score Details on WLM Alert Details page
    And I click Close button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed" on WLM Alert Details page
    And I assert that Excluded statuses are unchanged on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-323
  @AXAGC-322
  @R-446
  Scenario: As a CoE Alert Analyst I want to escalate WLM alerts as part of my investigation
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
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

  @EnterTheDragon
  @TESTAUTOAI-322
  @AXAGC-323
  @R-444
  Scenario: As a CoE Alert Analyst I only want to perform the following actions for WLM alerts as part of my investigation
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that "Close" button is on WLM Alert Details page
    And I assert that "Escalate" button is on WLM Alert Details page
    And I assert that "Whitelist" button is on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-325-1
  @AXAGC-324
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

  @EnterTheDragon
  @TESTAUTOAI-325-2
  @AXAGC-324
  @R-448
  Scenario: As a CoE Alert Investigator I want to have access to alerts which should be investigated in the first place
    When I log into NetReveal as "test_coe_investigator"
    And I am on Home Page
    Then I assert that the screen ID of the page contains: "EIM_InvestigatorHomePage"
    When I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    And I assert that following sections are present on WLM Alert Details page:
      | Assemble and View Alert Information |
      | Key Actions                         |
      | Matches List                        |
      | Score Details                       |
      | Subject Details                     |
      | Watchperson Details                 |
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-324-1
  @AXAGC-325
  Scenario: As a CoE Alert Analyst I am escalating alert so it can be found in the L2 queue
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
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

  @EnterTheDragon
  @TESTAUTOAI-324-2
  @AXAGC-325
  @R-449
  Scenario: As a CoE Alert Analyst I want to mark false-positive WLM alerts as part of my investigation
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I select all matches and click on Exclude button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Whitelisted" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out
    
  @EnterTheDragon
  @TESTAUTOAI-331-analyst-helper
  @AXAGC-326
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

  @EnterTheDragon
  @TESTAUTOAI-331
  @AXAGC-326
  Scenario: As a CoE Alert Investigator I want to close WLM alerts as part of my investigation without excluding any alert matches
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save Excluded statuses for All Matches and Individual Score Details on WLM Alert Details page
    And I save alert identifier value for opened alert on WLM Alert Details page
    Then I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I click Close button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed L2" on WLM Alert Details page
    And I assert that Excluded statuses are unchanged on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-326-analyst-helper
  @AXAGC-327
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

  @EnterTheDragon
  @TESTAUTOAI-326
  @AXAGC-327
  Scenario: As a CoE Alert Investigator I want to move the alert to awaiting information in case I need external information for the investigations
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Request Information button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    Then I assert that status of the alert is "Awaiting Information" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-328-analyst-helper
  @AXAGC-328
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

  @EnterTheDragon
  @TESTAUTOAI-328
  @AXAGC-328
  Scenario: As a CoE Alert Investigator when I receive external information I want to come back to investigation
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
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-327-analyst-helper
  @AXAGC-329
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

  @EnterTheDragon
  @TESTAUTOAI-327
  @AXAGC-329
  Scenario: As a CoE Alert Investigator I want to link an alert to the case in case I confirm the match of an alert
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I click Link alert to new case button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    And I provide data and execute Create New Case workflow:
      | field             | value                         |
      | Name              | Test                          |
      | Description       | Test                          |
      | Type/Sub-Type     | Sanctions & PEP               |
      | Organization Unit | ES                            |
      | Risk              | Low                           |
      | Case Reason       | Further Investigation on Case |
      | Due Date          | 01/08/2021                    |
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-327-helper
  @AXAGC-329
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
    Then I assert that workflow action is completed successfully on Case Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @TESTAUTOAI-327-analyst-helper
  @AXAGC-329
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

  @EnterTheDragon
  @TESTAUTOAI-327
  @AXAGC-329
  Scenario: As a CoE Alert Investigator I want to link an alert to the case in case I confirm the match of an alert
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I click Link to existing case button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    And I provide and submit a search criteria on Search Case page:
      | field           | value |
      | Case Identifier | %1    |
    And I select first case link on All Alerts page
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @ignore
  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-329
  @AXAGC-330
  @WF012
  @draft
  Scenario: As a CoE Alert Supervisor L1 I want to assign/reassign the alert to CoE Alert Analyst
    When I log into NetReveal as "test_coe_supervisor_l1"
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
    And I search and select user "Coe Analyst" on Assign Alert workflow
    And I enter a comment "AT test" and submit on Action Comment section
    And I enter email address "centos@localhost.ld" and send a test message on Assign Alert workflow
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I assert that workflow action is completed successfully on All Alerts page
    And I assert that saved alert status is unchanged on All Alerts page
    And I assert that first alert is assigned to user "test_coe_analyst" on All Alerts page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-332
  @AXAGC-331
  @R-454
  @WF013
  @draft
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
    And I search and select user "Coe Investigator" on Assign Alert workflow
    And I enter a comment "AT test" and submit on Action Comment section
    And I enter email address "centos@localhost.ld" and send a test message on Assign Alert workflow
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I assert that workflow action is completed successfully on All Alerts page
    And I assert that saved alert status is unchanged on All Alerts page
    And I assert that first alert is assigned to user "test_coe_investigator" on All Alerts page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-330
  @AXAGC-332
  Scenario: As a CoE Alert Analyst I want to close alert so it can be reopened by Supervisor L1 in the next scenario
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save alert identifier value for opened alert on WLM Alert Details page
    Then I assert that status of the alert is "New" on WLM Alert Details page
    When I click Close button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @Dungeons&Dragons
  @TESTAUTOAI-330
  @AXAGC-332
  Scenario: As a COE Supervisor L1 I want to reopen alert (Closed -> New) so it can go to queue of COE Alert Analyst
    When I log into NetReveal as "test_coe_supervisor_l1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | WLM        |
      | Active/Inactive | Inactive   |
      | Status          | Closed     |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click ReopenL1 button on WLM Alert Details page
    And I click Save button on Action Comment Section in reopen workflow
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "New" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @Dungeons&Dragons
  @TESTAUTOAI-330
  @AXAGC-332
  Scenario: As a CoE Alert Analyst I want to close alert so it can be reopened by Supervisor L2 in the next scenario
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I save alert identifier value for opened alert on WLM Alert Details page
    Then I assert that status of the alert is "New" on WLM Alert Details page
    When I click Close button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @Dungeons&Dragons
  @TESTAUTOAI-330
  @AXAGC-332
  Scenario: As a COE Supervisor L2 I want to reopen alert (Closed -> Escalated) so it can go to queue of COE Alert Investigator
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | WLM        |
      | Active/Inactive | Inactive   |
      | Status          | Closed     |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click ReopenL2 button on WLM Alert Details page
    And I click Save button on Action Comment Section in reopen workflow
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @HappyNewSprint
  @TESTAUTOAI-350
  @AXAGC-508
  Scenario Outline: As a CoE Alert Investigator and Analyst I have priviliges to access the audit log
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there are tabs with below labels on WLM Alert Details page:
      | Audit Logs |
    And I assert that there are labels with below names on WLM Alert Details page:
      | Audit |
    When I am on Main Menu
    And I am logging out
    Examples:
      | user                  |
      | test_coe_analyst      |
      | test_coe_investigator |

  @HappyNewSprint
  @NetRevealSanity
  Scenario Outline: As a CoE Alert Investigator and Analyst I have privileges to access the audit log
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there are tabs with below labels on WLM Alert Details page:
      | Audit Logs       |
      | All Matches      |
      | BO Relationships |
      | Documents        |
      | Audit Logs       |
      | Subject Details  |
      | Alert Management |
    And I assert that there are labels with below names on WLM Alert Details page:
      | Audit         |
      | Alert Details |
      | Tasks         |
      | Subjects      |
      | Entities      |
      | Content       |
    When I am on Main Menu
    And I am logging out
    Examples:
      | user                  |
      | test_coe_analyst      |
      | test_coe_investigator |

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-closed-helper
  @AXAGC-418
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

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-closed
  @AXAGC-418
  Scenario: As a COE Supervisor L2 I should be able to close escalated alert
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    When I click Close button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed L2" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-whitelisted-helper
  @AXAGC-418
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

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-whitelisted
  @AXAGC-418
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

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-awaiting_information_referred_closed-helper
  @AXAGC-418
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

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-awaiting_information_referred_closed
  @AXAGC-418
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
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed L2" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-awaiting_information_referred_whitelisted-helper
  @AXAGC-418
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

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-awaiting_information_referred_whitelisted
  @AXAGC-418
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

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-awaiting_information_referred_linkedToExistingCase-helper
  @AXAGC-418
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

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-awaiting_information_referred_linkedToExistingCase-helper
  @AXAGC-418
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

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-awaiting_information_referred_linkedToExistingCase
  @AXAGC-418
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
    And I enter a comment "test" and submit on Action Comment section
    And I perform Link to existing case workflow on Select Reason And Comment page
    And I provide and submit a search criteria on Search Case page:
      | field     | value              |
      | Case Name | Case for AXAGC-418 |
    And I select first case link on All Alerts page
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-awaiting_information_referred_linkedToNewCase-helper
  @AXAGC-418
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

  @EnterTheDragon
  @HappyNewSprint
  @Dungeons&Dragons
  @TESTAUTOAI-349-escalated-awaiting_information_referred_linkedToNewCase
  @AXAGC-418
  Scenario: As a CoE Alert Investigator I want to link an alert to the existing case from alert with status referred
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
    And I enter a comment "test" and submit on Action Comment section
    And I provide data and execute Create New Case workflow:
      | field             | value                         |
      | Name              | Case for AXAGC-418 (new case) |
      | Description       | Test                          |
      | Type/Sub-Type     | Sanctions & PEP               |
      | Organization Unit | ES                            |
      | Risk              | Low                           |
      | Case Reason       | Further Investigation on Case |
      | Due Date          | 01/08/2021                    |
    Then I assert that status of the case is "Under Investigation" on Case Details page
    When I click on first alert id link on Case Details page
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out


  @Dungeons&Dragons
  @TESTAUTOAI-351-helper
  @AXAGC-509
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
    When I am on Main Menu
    And I am logging out

  @Dungeons&Dragons
  @TESTAUTOAI-351
  @AXAGC-509
  Scenario: To check if privilege to unlink alert for CoE Investigator is removed
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I click Link to existing case button on WLM Alert Details page
    And I enter a comment "test" and submit on Action Comment section
    And I provide and submit a search criteria on Search Case page:
      | field           | value |
      | Case Identifier | %1    |
    And I select first case link on All Alerts page
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    And I assert that there is section Key Actions on WLM Alert Details page
    But I assert that Key Actions section do not have option Unlink on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @Dungeons&Dragons
  @TESTAUTOAI-352
  @AXAGC-510
  Scenario: To check if privilege to unlink alert for CoE Supervisor is visible
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | WLM              |
      | Active/Inactive | Active           |
      | Status          | Linked/Confirmed |
    And I save alert identifier values for first "1" alerts in Matching Alerts section on All Alerts page
    And I select check box for first "1" alerts in Matching Alerts section on All Alerts page
    And I click on first alert id link on All Alerts page
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    And I assert that there is section Key Actions on WLM Alert Details page
    And I assert that Key Actions section has option Unlink on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @Dungeons&Dragons
  @TESTAUTOAI-376-smoke
  @AXAGC-577
  Scenario: As a Entity Alert Supervisor I should be able to perform actions on cases in the status Under Investigation
    When I log into NetReveal as "test_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field                | value               |
      | Created Between From | 01/02/2010          |
      | Status               | Under Investigation |
    And I select first case link on All Cases page
    Then I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Under Investigation" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @Dungeons&Dragons
  @TESTAUTOAI-376-first-check
  @AXAGC-577
  Scenario: As a Entity Alert Supervisor I should be able to perform actions on cases in the status Under Investigation
    When I log into NetReveal as "test_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field                | value               |
      | Created Between From | 01/02/2010          |
      | Status               | Under Investigation |
    And I select first case link on All Cases page
    Then I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Under Investigation" on WLM Alert Details page
    And I assert that "Rework needed" button is on WLM Alert Details page
    And I assert that "Confirm" button is on WLM Alert Details page
    And I assert that "Create disclosure" button is on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @Dungeons&Dragons
  @TESTAUTOAI-376-deep-Rework
  @AXAGC-577
  Scenario: As a Entity Alert Supervisor I should be able to perform actions on cases in the status Under Investigation
    When I log into NetReveal as "test_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field                | value               |
      | Created Between From | 01/02/2010          |
      | Status               | Under Investigation |
    And I select first case link on All Cases page
    Then I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Under Investigation" on WLM Alert Details page
    And I assert that "Rework needed" button is on WLM Alert Details page
    When I click Rework needed button on WLM Alert Details page
    Then I assert that status of the alert is "Case Rejected" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @Dungeons&Dragons
  @TESTAUTOAI-376-deep-Confirm
  @AXAGC-577
  Scenario: As a Entity Alert Supervisor I should be able to perform actions on cases in the status Under Investigation
    When I log into NetReveal as "test_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field                | value               |
      | Created Between From | 01/02/2010          |
      | Status               | Under Investigation |
    And I select first case link on All Cases page
    Then I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Under Investigation" on WLM Alert Details page
    And I assert that "Confirm" button is on WLM Alert Details page
    When I click Confirm button on WLM Alert Details page
    Then I assert that status of the alert is "Approved" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @Dungeons&Dragons
  @TESTAUTOAI-376-deep-Disclosure
  @AXAGC-577
  Scenario: As a Entity Alert Supervisor I should be able to perform actions on cases in the status Under Investigation
    When I log into NetReveal as "test_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field                | value               |
      | Created Between From | 01/02/2010          |
      | Status               | Under Investigation |
    And I select first case link on All Cases page
    Then I assert that status of the alert is "Under Investigation" on WLM Alert Details page
    And I assert that "Create disclosure" button is on WLM Alert Details page
    When I click Create Disclosure button on WLM Alert Details page
    Then I assert that status of the alert is "Disclosure Determined" on WLM Alert Details page
    When I am on Main Menu
    And I am logging out

  @ignore
  @todo
  @GoldenCode
  @TESTAUTOAI-378
  @AXAGC-618
  Scenario: The case management solution must keep a full audit trail of all investigation results and decisions
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click Close button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed" on WLM Alert Details page
    And I assert that there are labels with below names on WLM Alert Details page:
      | Audit |
    When I click Audit button on WLM Alert Details Page
    Then I assert that the screen ID of the page contains: "WLM__AlertAuditLog_Batch"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                | value   |
      | Performed Between To | /Today/ |
    Then I assert that elements are displayed on list table on Alert Audit Log page:
    When I am on Main Menu
    And I am logging out
