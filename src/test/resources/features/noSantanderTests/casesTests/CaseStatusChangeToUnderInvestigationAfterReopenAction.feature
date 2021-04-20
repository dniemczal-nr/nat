#mvn clean verify -Dcucumber.filter.tags="@AML_CASE_WORKFLOW_ACTION_10_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderCases
@P3
@AML_CASE_WORKFLOW_ACTION_10

Feature: Change Case Status - Reopen KA - Workflow 10

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_10_WITH_PERMISSION
  Scenario Outline: Checking if user with permissions can properly perform 'Reopen' Key Action
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for Cases in status "<status>" and assignment "<assignment>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Reopen" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Under Investigation" on Case Details Page

    Examples:
      | user            | status                     | assignment      |
      | admin           | Proposed as Suspicious     |                 |
      | admin           | Proposed as Not Suspicious |                 |
      | isp aml officer | Proposed as Suspicious     |                 |
      | isp aml officer | Proposed as Not Suspicious |                 |
      | isp aml analyst | Proposed as Suspicious     | ISP AML Analyst |
      | isp aml analyst | Proposed as Not Suspicious | ISP AML Analyst |


  @AML_CASE_WORKFLOW_ACTION_10_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if user without permissions can properly perform 'Reopen' Key Action - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page

    Examples:
      | user                           |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |


  @AML_CASE_WORKFLOW_ACTION_10_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if user without permissions can properly perform 'Reopen' Key Action - other group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I am not able to select key action type: "Reopen" on Case Details Page

    Examples:
      | user                        | status                     |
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