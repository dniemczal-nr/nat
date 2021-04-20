#mvn clean verify -Dcucumber.filter.tags="@AML_ALERT_WORKFLOW_ACTION_04" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderAlerts
@P3
@AML_ALERT_WORKFLOW_ACTION_04

Feature: Change Alert Status - Assign to Me - Workflow 04

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_04_WITH_PERMISSION
  Scenario Outline: Check if specified user is allowed to Assign an alert to himself on All Alerts screen for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts in status "New" on All Alerts Page
    And I assign one of alerts to me on All Alerts screen
    And I see successfully created or assigned Manual Alert with alert ID, status: "Assigned" and description on Manual Alert Details screen

    Examples:
      | user            |
      | admin           |
      | isp aml officer |
      | isp aml analyst |


  @AML_ALERT_WORKFLOW_ACTION_04_WITHOUT_PERMISSION
  Scenario Outline: Check if specified user is not allowed to Assign an alert to himself on All Alerts screen for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts in status "New" on All Alerts Page
    And I am not able to assign one of alerts to me on All Alerts screen
    And I am on Main Menu

    Examples:
      | user                           |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |
      | isp governance audit           |
      | isp governance2                |
      | isp delegate                   |
      | isp reviewer                   |
      | isp quality assurance          |