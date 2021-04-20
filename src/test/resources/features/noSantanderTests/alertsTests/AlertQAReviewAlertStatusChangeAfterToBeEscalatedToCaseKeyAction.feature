#mvn clean verify -Dcucumber.filter.tags="@AML_ALERT_WORKFLOW_ACTION_10_WITHOUT_PERMISSION_BUSINESS_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderAlerts
@P3
@AML_ALERT_WORKFLOW_ACTION_10

Feature: Alert - To be Escalated To Case KA - Workflow 10

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_10_WITH_PERMISSION
  Scenario Outline: Checking if Alert status change after To Be Escalated To Case Kay Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Type/Sub-Type | AML   |
      | Alert Source  | SM    |
    And I am searching for all alerts in status "QA Review" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "To be Escalated to Case"
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "To be Escalated to Case"

    Examples:
      | user                        |
      | admin                       |
      | isp aml officer             |
      | isp quality assurance       |
      | isp quality assurance local |


  @AML_ALERT_WORKFLOW_ACTION_10_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert status change after To Be Escalated To Case Kay Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Type/Sub-Type | AML   |
      | Alert Source  | SM    |
    And I am searching for all alerts in status "QA Review" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that I am not able to select key action type: "To be Escalated to Case" for Alert

    Examples:
      | user                 |
      | isp aml analyst      |
      | isp governance audit |
      | isp governance2      |
      | isp delegate         |
      | isp reviewer         |


  @AML_ALERT_WORKFLOW_ACTION_10_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert status change after To Be Escalated To Case Kay Action for user without permissions - business role
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Type/Sub-Type | AML   |
      | Alert Source  | SM    |
    And I am searching for all alerts in status "QA Review" on All Alerts Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier

    Examples:
      | user                           |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |