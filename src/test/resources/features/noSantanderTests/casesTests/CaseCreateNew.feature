#mvn clean verify -Dcucumber.filter.tags="@AML_CASE_WORKFLOW_ACTION_1_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderCases
@P3
@AML_CASE_WORKFLOW_ACTION_1

Feature: Create a Case - Workflow 01

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_1_WITH_PERMISSION
  Scenario Outline: Checking if user can create case depending on the permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field         | value                     |
      | Name          | BEAST-TEST TC03.001       |
      | Description   | BEAST-TEST TC03.001       |
      | Type/Sub-Type | AML - Suspicious Activity |
    Then I see successfully created Case on case Details Page
    Examples:
      | user            |
      | admin           |
      | isp aml analyst |
      | isp aml officer |


  @AML_CASE_WORKFLOW_ACTION_1_WITHOUT_PERMISSION
  Scenario Outline: Checking if user can not create case depending on the permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I assert that case cannot be create

    Examples:
      | user                           |
      | isp governance audit           |
      | isp reviewer                   |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |
      | isp governance2                |
      | isp delegate                   |
      | isp quality assurance          |
      | isp quality assurance local    |