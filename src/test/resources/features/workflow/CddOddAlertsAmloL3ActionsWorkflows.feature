#mvn clean verify -Dtags="@AXAGC-1064" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-1064" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@TestCaseId:TESTAUTOAI-434
@AXAGC-1114

Feature: As a AMLO/Delegate (L3) I want to perform actions for CDD/ODD alerts

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click on "Assign to me" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    When I click on "Send for Review" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I log out

  Scenario: As a AMLO/Delegate(L3) I want to perform Close Accept Case for CDD - Customer Acceptance Cases as part of investigation from All Cases
    When I log into NetReveal as "test_cdd_amlo"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value                     |
      | Created Between To | /Today/                   |
      | Type/Sub-Type      | CDD - Customer Acceptance |
      | Status             | Final Review              |
    And I select first not locked case link on All Cases page
    Then I assert that status of the alert is "Final Review" on CDD Alert Details page
    When I click on "Close Accept" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "automated test" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    Then I assert that status of the alert is "Closed Accepted" on CDD Alert Details page
    And I log out

  Scenario: As a AMLO/Delegate(L3) I want to perform Close Reject Case for CDD - Customer Acceptance Cases as part of investigation from All Cases
    When I log into NetReveal as "test_cdd_amlo"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value                     |
      | Created Between To | /Today/                   |
      | Type/Sub-Type      | CDD - Customer Acceptance |
      | Status             | Final Review              |
    And I select first not locked case link on All Cases page
    Then I assert that status of the alert is "Final Review" on CDD Alert Details page
    When I click on "Close Reject" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "automated test" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    Then I assert that status of the alert is "Case Rejected" on CDD Alert Details page
    And I log out

  Scenario: As a AMLO/Delegate(L3) I want to perform Close Accept Case for CDD - ODD Cases as part of investigation from All Cases
    When I log into NetReveal as "test_cdd_amlo"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value        |
      | Created Between To | /Today/      |
      | Type/Sub-Type      | CDD - ODD    |
      | Status             | Final Review |
    And I select first not locked case link on All Cases page
    Then I assert that status of the alert is "Final Review" on CDD Alert Details page
    When I click on "Close Accept" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "automated test" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    Then I assert that status of the alert is "Closed Accepted" on CDD Alert Details page
    And I log out

  Scenario: As a AMLO/Delegate(L3) I want to perform Close Accept Case for CDD - ODD Cases as part of investigation from All Cases
    When I log into NetReveal as "test_cdd_amlo"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I provide and submit a search criteria on All Cases page:
      | field              | value        |
      | Created Between To | /Today/      |
      | Type/Sub-Type      | CDD - ODD    |
      | Status             | Final Review |
    And I select first not locked case link on All Cases page
    Then I assert that status of the alert is "Final Review" on CDD Alert Details page
    When I click on "Close Reject" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "automated test" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    Then I assert that status of the alert is "Case Rejected" on CDD Alert Details page
    And I log out
