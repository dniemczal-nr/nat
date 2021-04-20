#mvn clean verify -Dcucumber.filter.tags="@AML_CASE_WORKFLOW_ACTION_14_WITHOUT_PERMISSION_OTHER_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderCases
@P3
@AML_CASE_WORKFLOW_ACTION_14
@ignore

Feature: Change Case Status - Automation Cron Process - Workflow 14

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_14_WITH_PERMISSION
  @ignore
  Scenario Outline: Checking if case can update status after automatic cron action for users with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Store as Not Suspicious" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    And I am getting Case ID from main content on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" without open Supplementary Attributes Section on All Cases Page
    Then I assert that Case with correct ID is displayed on All Cases Page

    Examples:
      | user            | status                     |
      | admin           | Proposed as Not Suspicious |
      | admin           | Proposed as Suspicious     |
      | isp aml officer | Proposed as Not Suspicious |
      | isp aml officer | Proposed as Suspicious     |


  @AML_CASE_WORKFLOW_ACTION_14_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if case can update status after automatic cron action for users without permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page

    Examples:
      | user                           |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |


  @AML_CASE_WORKFLOW_ACTION_14_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if case not update status after automatic cron action for users without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I am not able to select key action type: "Store as Not Suspicious" on Case Details Page

    Examples:
      | user                        | status                     |
      | isp aml analyst             | Proposed as Suspicious     |
      | isp aml analyst             | Proposed as Not Suspicious |
      | isp governance audit        | Proposed as Suspicious     |
      | isp governance audit        | Proposed as Not Suspicious |
      | isp reviewer                | Proposed as Suspicious     |
      | isp reviewer                | Proposed as Not Suspicious |
      | isp governance2             | Proposed as Suspicious     |
      | isp governance2             | Proposed as Not Suspicious |
      | isp delegate                | Proposed as Suspicious     |
      | isp delegate                | Proposed as Not Suspicious |
      | isp quality assurance       | Proposed as Suspicious     |
      | isp quality assurance       | Proposed as Not Suspicious |
      | isp quality assurance local | Proposed as Suspicious     |
      | isp quality assurance local | Proposed as Not Suspicious |