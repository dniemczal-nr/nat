#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_25_WITHOUT_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Alert Status - Close KA - Workflow 25

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_25
  @AML_ALERT_WORKFLOW_ACTION_25_WITH_PERMISSION
  Scenario Outline: Checking if Alert status change after Close Key Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Type/Sub-Type | AML   |
      | Alert Source  | SM    |
    And I am searching for all alerts in status "QA Review" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Close"
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Alert status is "Closed Non Suspicious"
    And I log out using browser

    Examples:
      | user                    |
      | admin                   |
      | aml_officer             |
      | quality_assurance       |
      | quality_assurance_local |

  @AML_ALERT_WORKFLOW_ACTION_25
  @AML_ALERT_WORKFLOW_ACTION_25_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert status change after Close Key Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "QA Review", and type "AML" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that I am not able to select key action type: "Close" for Alert
    And I log out using browser

    Examples:
      | user            |
      | aml_governance  |
      | aml_governance2 |
      | group_delegate  |
      | reviewer        |
      | aml_analyst     |


  @AML_ALERT_WORKFLOW_ACTION_25
  @AML_ALERT_WORKFLOW_ACTION_25_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert status change after Close Key Action for user without permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Alert Source  | SM    |
      | Type/Sub-Type | AML   |
    And I am searching for all alerts in status "QA Review" on All Alerts Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier
    And I log out using browser

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |