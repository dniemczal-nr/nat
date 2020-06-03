#mvn clean verify -Dtags="@AXAGC-577" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@AXAGC-577
@TestCaseId:TESTAUTOAI-376
@P2
@GoldenCode
@Dungeons&Dragons

Feature: As a CDD Supervisor I should be able to perform actions on cases in the status Under Investigation

  Background:
    Given I open NetReveal Environment

  @AXAGC-helper
  Scenario: As a CoE investigator I create case to make sure that case with status Under Investigation exist for further tests
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I click button with label Create New Case on All Cases page
    Then I assert that the screen ID of the page contains: "EIM__CreateCaseStep1"
    When I provide data and execute Create New Case workflow:
      | field             | value                                   |
      | Name              | Case for AXAGC-577                      |
      | Description       | Case created by AT for ticket AXAGC-577 |
      | Type/Sub-Type     | WLM                                     |
      | Organization Unit | ES                                      |
      | Risk              | Low                                     |
      | Case Reason       | Further Investigation on Case           |
      | Due Date          | 01/01/2025                              |
    Then I assert that workflow action is completed successfully on Case Details page
    And I log out

  @AXAGC-Smoke
  Scenario: As a CoE Supervisor I should be able to see status Under Investigation
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field                | value               |
      | Created Between From | 01/02/2010          |
      | Type/Sub-Type        | WLM                 |
      | Status               | Under Investigation |
    And I click on first not locked case id link on All Cases page
    Then I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Under Investigation" on WLM Alert Details page
    And I log out

  @AXAGC-ElementsCheck
  Scenario: As a CoE Supervisor I should be able to see key actions on case in the status Under Investigation
    When I log into NetReveal as "test_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field                | value               |
      | Created Between From | 01/02/2010          |
      | Type/Sub-Type        | WLM                 |
      | Status               | Under Investigation |
    And I click on first not locked case id link on All Cases page
    Then I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Under Investigation" on WLM Alert Details page
    And I assert that "Rework needed" button is on WLM Alert Details page
    And I assert that "Confirm" button is on WLM Alert Details page
    And I assert that "Create disclosure" button is on WLM Alert Details page
    And I log out

  @AXAGC-Deep
  Scenario: As a CoE Supervisor I should be able to perform Rework needed on case in the status Under Investigation
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field                | value               |
      | Created Between From | 01/02/2010          |
      | Type/Sub-Type        | WLM                 |
      | Status               | Under Investigation |
    And I click on first not locked case id link on All Cases page
    Then I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Under Investigation" on WLM Alert Details page
    And I assert that "Rework needed" button is on WLM Alert Details page
    When I hover mouse over available Key Actions area on Case Details page
    And I click Rework needed button on WLM Alert Details page
    Then I assert that status of the alert is "Case Rejected" on WLM Alert Details page
    And I log out

  @AXAGC-helper
  Scenario: As a CoE investigator I create case to make sure that case with status Under Investigation exist for further tests
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I click button with label Create New Case on All Cases page
    Then I assert that the screen ID of the page contains: "EIM__CreateCaseStep1"
    When I provide data and execute Create New Case workflow:
      | field             | value                                   |
      | Name              | Case for AXAGC-577                      |
      | Description       | Case created by AT for ticket AXAGC-577 |
      | Type/Sub-Type     | WLM                                     |
      | Organization Unit | ES                                      |
      | Risk              | Low                                     |
      | Case Reason       | Further Investigation on Case           |
      | Due Date          | 01/01/2025                              |
    Then I assert that workflow action is completed successfully on Case Details page
    And I log out

  @AXAGC-Deep
  Scenario: As a CoE Supervisor I should be able to perform Confirm on case in the status Under Investigation
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field                | value               |
      | Created Between From | 01/02/2010          |
      | Type/Sub-Type        | WLM                 |
      | Status               | Under Investigation |
    And I click on first not locked case id link on All Cases page
    Then I assert that there is section Key Actions on WLM Alert Details page
    And I assert that status of the alert is "Under Investigation" on WLM Alert Details page
    And I assert that "Confirm" button is on WLM Alert Details page
    When I hover mouse over available Key Actions area on Case Details page
    And I click Confirm button on WLM Alert Details page
    And I fill fields To, CC, Body with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Approved" on WLM Alert Details page
    And I log out

  @AXAGC-helper
  Scenario: As a CoE investigator I create case to make sure that case with status Under Investigation exist for further tests
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I click button with label Create New Case on All Cases page
    Then I assert that the screen ID of the page contains: "EIM__CreateCaseStep1"
    When I provide data and execute Create New Case workflow:
      | field             | value                                   |
      | Name              | Case for AXAGC-577                      |
      | Description       | Case created by AT for ticket AXAGC-577 |
      | Type/Sub-Type     | WLM                                     |
      | Organization Unit | ES                                      |
      | Risk              | Low                                     |
      | Case Reason       | Further Investigation on Case           |
      | Due Date          | 01/01/2025                              |
    Then I assert that workflow action is completed successfully on Case Details page
    And I log out

  @AXAGC-deep-Disclosure
  Scenario: As a CoE Supervisor I should be able to perform Create disclosure on case in the status Under Investigation
    When I log into NetReveal as "test_coe_supervisor_l2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field                | value               |
      | Created Between From | 01/02/2010          |
      | Type/Sub-Type        | WLM                 |
      | Status               | Under Investigation |
    And I click on first not locked case id link on All Cases page
    Then I assert that status of the alert is "Under Investigation" on WLM Alert Details page
    And I assert that "Create disclosure" button is on WLM Alert Details page
    When I hover mouse over available Key Actions area on Case Details page
    And I click Create Disclosure button on WLM Alert Details page
    And I fill fields To, CC, Body with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Disclosure Determined" on WLM Alert Details page
    And I log out