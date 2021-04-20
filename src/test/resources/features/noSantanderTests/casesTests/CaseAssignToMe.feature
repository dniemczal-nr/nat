#mvn clean verify -Dcucumber.filter.tags="@AML_CASE_WORKFLOW_ACTION_4_WITHOUT_PERMISSION_OTHER_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderCases
@P3
@AML_CASE_WORKFLOW_ACTION_4

Feature: Change Case Status - Assign to Me - Workflow 04

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_4_WITH_PERMISSION
  Scenario Outline: Checking if user with permissions can perform action 'Assign To Me'
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I am clicking on Assign To Me text to assign Case on All Cases Page
    Then I assert that Case is Assigned to "<assignment>" on Case Details Page

    Examples:
      | user            | status                     | assignment      |
      | isp aml officer | Proposed as Suspicious     | ISP AML Officer |
      | isp aml officer | Proposed as Not Suspicious | ISP AML Officer |
      | admin           | Proposed as Suspicious     | admin lastname  |
      | admin           | Proposed as Not Suspicious | admin lastname  |


  @AML_CASE_WORKFLOW_ACTION_4_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if user without permissions can perform action 'Assign To Me' - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page

    Examples:
      | user                           |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |


  @AML_CASE_WORKFLOW_ACTION_4_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if user without permissions can perform action 'Assign To Me' - other group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    Then I am not able to assign cases to me accessed from a All Cases Page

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