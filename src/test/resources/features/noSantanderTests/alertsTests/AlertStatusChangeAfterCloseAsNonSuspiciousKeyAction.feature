#mvn clean verify -Dcucumber.filter.tags="@AML_ALERT_WORKFLOW_ACTION_11_WITHOUT_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderAlerts
@P3
@AML_ALERT_WORKFLOW_ACTION_11

Feature: Change Alert Status - Close as Non Suspicious KA - Workflow 11

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_11_WITH_PERMISSION
  Scenario Outline: Checking if Alert status change after Close As Non Suspicious Key Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value        |
      | Alert Source  | SM           |
      | Type/Sub-Type | AML          |
      | Assigned to   | <assignment> |
    And I am searching for all alerts in status "<status>" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Close as Non Suspicious"
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Closed Non Suspicious"

    Examples:
      | user            | status   | assignment      |
      | admin           | New      |                 |
      | admin           | Assigned |                 |
      | isp aml analyst | Assigned | ISP AML Analyst |
      | isp aml officer | New      |                 |
      | isp aml officer | Assigned |                 |


  @AML_ALERT_WORKFLOW_ACTION_11_WITHOUT_PERMISSION_MANUAL_ALERTS
  Scenario Outline: Checking if Alert status change after Close As Non Suspicious Key Action for user without permissions - manual alerts
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value  |
      | Alert Source  | MANUAL |
      | Type/Sub-Type | AML    |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Close as Non Suspicious"
    Then I assert that warning is displayed and Alert status is still "Assigned"

    Examples:
      | user            |
      | admin           |
      | isp aml analyst |
      | isp aml officer |


  @AML_ALERT_WORKFLOW_ACTION_11_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert status change after Close As Non Suspicious Key Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "Assigned", and type "AML" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that I am not able to select key action type: "Close as Non Suspicious" for Alert

    Examples:
      | user                        |
      | isp governance audit        |
      | isp governance2             |
      | isp delegate                |
      | isp reviewer                |
      | isp quality assurance       |
      | isp quality assurance local |


  @AML_ALERT_WORKFLOW_ACTION_11_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert status change after Close As Non Suspicious Key Action for user without permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Alert Source  | SM    |
      | Type/Sub-Type | AML   |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value  |
      | Alert Source  | MANUAL |
      | Type/Sub-Type | AML    |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that I am not able to select key action type: "Close as Non Suspicious" for Alert

    Examples:
      | user                           |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |