#mvn clean verify -Dcucumber.filter.tags="@AML_ALERT_WORKFLOW_ACTION_13_WITHOUT_PERMISSION_BUSINESS_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderAlerts
@P3
@AML_ALERT_WORKFLOW_ACTION_13

Feature: Change Alert Status - Reopen KA - Workflow 13

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_13_WITH_PERMISSION
  Scenario Outline: Checking if Alert status change after Reopen Key Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Type/Sub-Type | AML   |
    And I am searching for alerts in status "<status>" and assignment "<assignment>" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Reopen"
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Assigned"

    Examples:
      | user            | status                  | assignment      |
      | admin           | To be Escalated to Case |                 |
      | admin           | Closed Non Suspicious   |                 |
      | isp aml analyst | To be Escalated to Case | ISP AML Analyst |
      | isp aml analyst | Closed Non Suspicious   | ISP AML Analyst |
      | isp aml officer | To be Escalated to Case |                 |
      | isp aml officer | Closed Non Suspicious   |                 |


  @AML_ALERT_WORKFLOW_ACTION_13_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert status change after Reopen Key Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "<status>", and type "AML" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that I am not able to select key action type: "Reopen" for Alert

    Examples:
      | user                        | status                  |
      | isp quality assurance       | To be Escalated to Case |
      | isp quality assurance       | Closed Non Suspicious   |
      | isp quality assurance local | To be Escalated to Case |
      | isp quality assurance local | Closed Non Suspicious   |
      | isp governance audit        | To be Escalated to Case |
      | isp governance audit        | Closed Non Suspicious   |
      | isp governance2             | To be Escalated to Case |
      | isp governance2             | Closed Non Suspicious   |
      | isp delegate                | To be Escalated to Case |
      | isp delegate                | Closed Non Suspicious   |
      | isp reviewer                | To be Escalated to Case |
      | isp reviewer                | Closed Non Suspicious   |


  @AML_ALERT_WORKFLOW_ACTION_13_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert status change after Reopen Key Action for user without permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Type/Sub-Type | AML   |
      | Alert Source  | SM    |
    And I am searching for all alerts in status "<status>" on All Alerts Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier

    Examples:
      | user                           | status                  |
      | assistant relationship manager | To be Escalated to Case |
      | isp relationship manager       | Closed Non Suspicious   |
      | isp general manager            | To be Escalated to Case |
      | assistant relationship manager | Closed Non Suspicious   |
      | isp relationship manager       | To be Escalated to Case |
      | isp general manager            | Closed Non Suspicious   |