#mvn clean verify -Dcucumber.filter.tags="@AML_CASE_WORKFLOW_ACTION_7_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderCases
@P3
@AML_CASE_WORKFLOW_ACTION_7

Feature: Edit a Case - Workflow 07

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_7_WITH_PERMISSION
  Scenario Outline: Checking if user with permissions can edit Case
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for Cases in status "<status>" and assignment "<assignment>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I am updating description area with text on Case Details Page
    Then I assert that description area contains text entered during the edition on Case Details Page

    Examples:
      | user            | status                     | assignment      |
      | admin           | Under Investigation        |                 |
      | admin           | Proposed as Not Suspicious |                 |
      | admin           | Proposed as Suspicious     |                 |
      | admin           | Awaiting Information       |                 |
      | isp aml analyst | Under Investigation        | ISP AML Analyst |
      | isp aml analyst | Proposed as Not Suspicious | ISP AML Analyst |
      | isp aml analyst | Proposed as Suspicious     | ISP AML Analyst |
      | isp aml analyst | Awaiting Information       | ISP AML Analyst |
      | isp aml officer | Under Investigation        |                 |
      | isp aml officer | Proposed as Not Suspicious |                 |
      | isp aml officer | Proposed as Suspicious     |                 |
      | isp aml officer | Awaiting Information       |                 |


  @AML_CASE_WORKFLOW_ACTION_7_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if user without permissions can edit Case - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page

    Examples:
      | user                           |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |


  @AML_CASE_WORKFLOW_ACTION_7_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if user without permissions can edit Case - other group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I assert that there is no Update Case Details Button on Case Details Page

    Examples:
      | user                        | status                     |
      | isp governance audit        | Under Investigation        |
      | isp governance audit        | Proposed as Not Suspicious |
      | isp governance audit        | Proposed as Suspicious     |
      | isp governance audit        | Awaiting Information       |
      | isp reviewer                | Under Investigation        |
      | isp reviewer                | Proposed as Not Suspicious |
      | isp reviewer                | Proposed as Suspicious     |
      | isp reviewer                | Awaiting Information       |
      | isp governance2             | Under Investigation        |
      | isp governance2             | Proposed as Not Suspicious |
      | isp governance2             | Proposed as Suspicious     |
      | isp governance2             | Awaiting Information       |
      | isp delegate                | Under Investigation        |
      | isp delegate                | Proposed as Not Suspicious |
      | isp delegate                | Proposed as Suspicious     |
      | isp delegate                | Awaiting Information       |
      | isp quality assurance       | Under Investigation        |
      | isp quality assurance       | Proposed as Not Suspicious |
      | isp quality assurance       | Proposed as Suspicious     |
      | isp quality assurance       | Awaiting Information       |
      | isp quality assurance local | Under Investigation        |
      | isp quality assurance local | Proposed as Not Suspicious |
      | isp quality assurance local | Proposed as Suspicious     |
      | isp quality assurance local | Awaiting Information       |