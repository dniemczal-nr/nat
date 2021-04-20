#mvn clean verify -Dcucumber.filter.tags="@AML_ALERT_WORKFLOW_ACTION_02_WITHOUT_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderAlerts
@P3
@AML_ALERT_WORKFLOW_ACTION_02

Feature: Create an Alert - Workflow 02

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_02_WITH_PERMISSION
  Scenario Outline: Check if specified user is allowed to create an alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I choose group: "Officer", fill description: "An alert description" and score: "1"
    And I see successfully created or assigned Manual Alert with alert ID, status: "Assigned" and description on Manual Alert Details screen

    Examples:
      | user                           |
      | admin                          |
      | isp aml officer                |
      | isp aml analyst                |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |


  @AML_ALERT_WORKFLOW_ACTION_02_WITHOUT_PERMISSION
  Scenario Outline: Check if specified user is not allowed to create an alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I "am not" able to create a manual alert on the home page

    Examples:
      | user                         |
      | isp governance audit         |
      | isp governance2              |
      | isp delegate                 |
      | isp reviewer                 |
      | isp quality assurance        |
      | it administrator monitoring  |
      | it administrator dispositive |