#mvn clean verify -Dcucumber.filter.tags="@AML_ALERT_WORKFLOW_ACTION_23_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderAlerts
@P3
@AML_ALERT_WORKFLOW_ACTION_23

Feature: Change Alert Status - Unlink KA - Workflow 23

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_23_WITH_PERMISSION
  Scenario Outline: Checking if Alert status change after Unlink Key Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value        |
      | Type/Sub-Type | AML          |
      | Alert Source  | SM           |
      | Assigned to   | <assignment> |
    And I am searching for all alerts in status "Linked" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Unlink"
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Alert status is "To be Escalated to Case"

    Examples:
      | user            | assignment      |
      | admin           |                 |
      | isp aml analyst | ISP AML Analyst |
      | isp aml officer |                 |


  @AML_ALERT_WORKFLOW_ACTION_23_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert status change after Unlink Key Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "Linked", and type "AML" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that I am not able to select key action type: "To be Escalated to Case" for Alert

    Examples:
      | user                        |
      | isp governance audit        |
      | isp governance2             |
      | isp delegate                |
      | isp reviewer                |
      | isp quality assurance       |
      | isp quality assurance local |


  @AML_ALERT_WORKFLOW_ACTION_23_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert status change after Unlink Key Action for user without permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Type/Sub-Type | AML   |
      | Alert Source  | SM    |
    And I am searching for all alerts in status "Linked" on All Alerts Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value  |
      | Type/Sub-Type | AML    |
      | Alert Source  | MANUAL |
    And I am searching for all alerts in status "Linked" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that I am not able to select key action type: "To be Escalated to Case" for Alert

    Examples:
      | user                           |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |