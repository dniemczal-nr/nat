#mvn clean verify -Dtags="@AXAGC-617v1v4" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenCode
@TestCaseId:TESTAUTOAI-380
@AXAGC-617v4

Feature: As admin I want to check if an action on Save section is not missing for Under Investigation Status

  Background:
    Given I open NetReveal Environment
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
    And I log out
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Escalated" on WLM Alert Details page
    When I click Link alert to new case button on WLM Alert Details page
    And I select Stay on this alert on Select Reason and Comment page
    And I enter a comment "test" and submit on Action Comment section
    And I click Save button on Select Reason and Comment page
    And I provide data and execute Create New Case workflow:
      | field             | value                         |
      | Name              | Test                          |
      | Description       | Test                          |
      | Type/Sub-Type     | WLM                           |
      | Organization Unit | ES                            |
      | Risk              | Low                           |
      | Case Reason       | Further Investigation on Case |
      | Due Date          | 01/08/2021                    |
    And I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that status of the alert is "Linked/Confirmed" on WLM Alert Details page
    And I log out
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | WLM              |
      | Active/Inactive | Active           |
      | Status          | Linked/Confirmed |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I click Unlink button on WLM Alert Details page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Under Investigation - Case Rejected" on WLM Alert Details page
    And I log out
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @AXAGC-617v1v4
  Scenario Outline: As admin I want to check if an action on Save section is not missing close positive Close Disprove Whitelist Alert
    When I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | WLM        |
      | Active/Inactive | Active     |
      | Status          | <status>   |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "<status>" on WLM Alert Details page
    When I hover mouse over available Key Actions area on WLM Alert Details page
    Then I assert that "<keyActionAvailable>" button is on WLM Alert Details page
    When I click "<keyActionClick>" button on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "WLM__SelectReasonAndComment_GetNext"
    When I select action "<actionOnSave>" on save on Select Reason and Comment page
    And I click Save button on Select Reason and Comment page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "<finalStatus>" on WLM Alert Details page
    And I log out

    Examples:
    | status                              | keyActionAvailable | keyActionClick | actionOnSave       | finalStatus |
    | Under Investigation - Case Rejected | Close              | Close          | Stay on this alert | Closed L2   |
    | Under Investigation - Case Rejected | Close              | Close          | Get next alert     | Escalated   |
    | Under Investigation - Case Rejected | Whitelist          | Close          | Get next alert     | Escalated   |

  @AXAGC-617v2
  Scenario Outline: As admin I want to check if an action on Save section is not missing close positive Link Single Alert To Existing Case
    When I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | WLM        |
      | Active/Inactive | Active     |
      | Status          | <status>   |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "<status>" on WLM Alert Details page
    When I hover mouse over available Key Actions area on WLM Alert Details page
    Then I assert that "<keyActionAvailable>" button is on WLM Alert Details page
    When I click "<keyActionClick>" button on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert_LinkAlToCase"
    When I select action "<actionOnSave>" on save on Select Reason and Comment page
    And I enter a comment "Auto Test" and submit on Action Comment section
    And I enter a comment "Auto Test" and submit on Action Comment section
    And I enter a comment "Auto Test" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "EIM__SearchCaseForLinking_ToAlert"
    When I provide and submit a search criteria on Search Case page:
      | field           | value |
      | Case Identifier | %1    |
    And I select first case link on Search Case page
    Then I assert that the screen ID of the page contains: "AXA_GC_Alert_CreateEmail"
    When I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "<finalStatus>" on WLM Alert Details page
    And I log out

    Examples:
      | status                              | keyActionAvailable    | keyActionClick        | actionOnSave       | finalStatus      |
      | Under Investigation - Case Rejected | Link to existing case | Link to existing case | Get next alert     | Escalated        |
      | Under Investigation - Case Rejected | Link to existing case | Link to existing case | Stay on this alert | Linked/Confirmed |

  @AXAGC-617v2
  Scenario Outline: As admin I want to check if an action on Save section is not missing close positive Link Single Alert To Existing Case
    When I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | WLM        |
      | Active/Inactive | Active     |
      | Status          | <status>   |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "<status>" on WLM Alert Details page
    When I hover mouse over available Key Actions area on WLM Alert Details page
    Then I assert that "<keyActionAvailable>" button is on WLM Alert Details page
    When I click "<keyActionClick>" button on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert_LinkAlToCase"
    When I select action "<actionOnSave>" on save on Select Reason and Comment page
    And I enter a comment "Auto Test" and submit on Action Comment section
    And I enter a comment "Auto Test" and submit on Action Comment section
    And I enter a comment "Auto Test" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "EIM__SearchCaseForLinking_ToAlert"
    When I provide and submit a search criteria on Search Case page:
      | field           | value |
      | Case Identifier | %1    |
    And I save alert status value for first alert in Matching Alerts section on All Alerts page
    And I select first case link on Search Case page
    Then I assert that the screen ID of the page contains: "AXA_GC_Alert_CreateEmail"
    When I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that the screen ID of the page contains: "WLM__iCaseDetails"
    And I assert that saved alert status is unchanged on All Alerts page
    And I log out

    Examples:
      | status                              | keyActionAvailable    | keyActionClick        | actionOnSave       |
      | Under Investigation - Case Rejected | Link to existing case | Link to existing case | Go to case details |

  @AXAGC-617v2
  Scenario Outline: As admin I want to check if an action on Save section is not missing close positive Link Single Alert To New Case
    When I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | WLM        |
      | Active/Inactive | Active     |
      | Status          | <status>   |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    And I assert that status of the alert is "<status>" on WLM Alert Details page
    When I hover mouse over available Key Actions area on WLM Alert Details page
    Then I assert that "<keyActionAvailable>" button is on WLM Alert Details page
    When I click "<keyActionClick>" button on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_GetNextAlert_LinkAlToCase"
    When I select action "<actionOnSave>" on save on Select Reason and Comment page
    And I enter a comment "Auto Test" and submit on Action Comment section
    And I enter a comment "Auto Test" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "EIM__CreateCaseStep1"
    When I provide data and execute Create New Case workflow:
      | field             | value                         |
      | Name              | Test                          |
      | Description       | Test                          |
      | Type/Sub-Type     | Sanctions & PEP               |
      | Organization Unit | ES                            |
      | Risk              | Low                           |
      | Case Reason       | Further Investigation on Case |
      | Due Date          | 01/08/2021                    |
    Then I assert that the screen ID of the page contains: "AXA_GC_Alert_CreateEmail"
    When I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "<finalStatus>" on WLM Alert Details page
    And I log out

    Examples:
      | status                              |  keyActionAvailable     | keyActionClick         | actionOnSave       | finalStatus         |
      | Under Investigation - Case Rejected |  Link alert to new case | Link alert to new case | Go to case details | Under Investigation |
      | Under Investigation - Case Rejected |  Link alert to new case | Link alert to new case | Get next alert     | Escalated           |
      | Under Investigation - Case Rejected |  Link alert to new case | Link alert to new case | Stay on this alert | Linked/Confirmed    |