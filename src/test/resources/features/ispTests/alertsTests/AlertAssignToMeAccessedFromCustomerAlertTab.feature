#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_05_WITHOUT_PERMISSION_BUSINESS_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Alert Status - Assign  from Customer page MA - Workflow 05

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_05
  @AML_ALERT_WORKFLOW_ACTION_05_WITH_PERMISSION
  Scenario Outline: Checking if Alert status change after Assign To Me Mass Action for user with permissions accessed from Customer page
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "Open AML Alerts" tab on Customer Details Page
    And I assure that in Open AML Alerts Tab has at least one record on Customer Page
    And I select alert and choose icon Assign To Me (Mass Action) on Customers Page
    Then I assert that Alert status equals "Assigned" and Alert is assigned to "<user>" in Open AML Alerts Tab on Customer Page
    And I log out using browser

    Examples:
      | user        |
      | admin       |
      | aml_officer |


  @AML_ALERT_WORKFLOW_ACTION_05
  @AML_ALERT_WORKFLOW_ACTION_05_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert status change after Assign To Me Mass Action for user without permissions accessed from Customer page - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "Open AML Alerts" tab on Customer Details Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier on Customers Page
    And I log out using browser

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_ALERT_WORKFLOW_ACTION_05
  @AML_ALERT_WORKFLOW_ACTION_05_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert status change after Assign To Me Mass Action for user without permissions accessed from Customer page
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    Then I assert that I can not select icon Assign To Me (Mass Action) on Customers Page
    And I log out using browser

    Examples:
      | user                    |
      | aml_analyst             |
      | aml_governance          |
      | aml_governance2         |
      | group_delegate          |
      | reviewer                |
      | quality_assurance       |
      | quality_assurance_local |