#mvn clean verify -Dcucumber.filter.tags="@AML_CASE_WORKFLOW_ACTION_8_9_WITHOUT_PERMISSION_OTHER_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderCases
@P3
@AML_CASE_WORKFLOW_ACTION_8
@AML_CASE_WORKFLOW_ACTION_9

Feature: Change Case Status - Propose As Suspicious or Not Suspicious KA - Workflow 08 and 09

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_8_9_WITH_PERMISSION
  Scenario Outline: Checking if user with permissions can properly perform 'Propose as Suspicious' and 'Propose as Not Suspicious' Key Actions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for Cases in status "Under Investigation" and assignment "<assignment>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "<action type>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "<status>" on Case Details Page

    Examples:
      | user            | action type               | status                     | assignment      |
      #AML_CASE_WORKFLOW_ACTION_8
      | admin           | Propose as Not Suspicious | Proposed as Not Suspicious |                 |
      | isp aml officer | Propose as Not Suspicious | Proposed as Not Suspicious |                 |
      | isp aml analyst | Propose as Not Suspicious | Proposed as Not Suspicious | ISP AML Analyst |
      #AML_CASE_WORKFLOW_ACTION_9
      | admin           | Propose as Suspicious     | Proposed as Suspicious     |                 |
      | isp aml officer | Propose as Suspicious     | Proposed as Suspicious     |                 |
      | isp aml analyst | Propose as Suspicious     | Proposed as Suspicious     | ISP AML Analyst |


  @AML_CASE_WORKFLOW_ACTION_8_9_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if user without permissions can properly perform 'Propose as Suspicious' and 'Propose as Not Suspicious' Key Actions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page

    Examples:
      | user                           |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |


  @AML_CASE_WORKFLOW_ACTION_8_9_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if user without permissions can properly perform 'Propose as Suspicious' and 'Propose as Not Suspicious' Key Actions - other group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I am not able to select key action type: "<action type>" on Case Details Page

    Examples:
      | user                        | action type                |
      #AML_CASE_WORKFLOW_ACTION_8
      | isp governance audit        | Propose as Not Suspicious  |
      | isp reviewer                | Propose as Not Suspicious  |
      | isp governance2             | Propose as Not Suspicious  |
      | isp delegate                | Propose as Not Suspicious  |
      | isp quality assurance       | Propose as Not Suspicious  |
      | isp quality assurance local | Proposed as Not Suspicious |
      #AML_CASE_WORKFLOW_ACTION_9
      | isp governance audit        | Propose as Suspicious      |
      | isp reviewer                | Propose as Suspicious      |
      | isp governance2             | Propose as Suspicious      |
      | isp delegate                | Propose as Suspicious      |
      | isp quality assurance       | Propose as Suspicious      |
      | isp quality assurance local | Proposed as Suspicious     |
