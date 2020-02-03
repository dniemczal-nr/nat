#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_05_WITHOUT_PERMISSION_BUSINESS_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3
@ignore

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
    And I access Alerts Tab on Customers Page
    And I access Open AML Alerts Tab in Alerts Tab on Customers Page
    And I assure that in Open AML Alerts Tab has at least one record on Customer Page
    And I select alert and choose icon Assign To Me (Mass Action) on Customers Page
    And I select the first available alert on Customer Page
    Then I assert that Alert status equals "Assigned" and Alert is assigned to "<user>"


    Examples:
      | user        |
      | admin       |
      | aml_officer |
      | aml_analyst |


  @AML_ALERT_WORKFLOW_ACTION_05
    @AML_ALERT_WORKFLOW_ACTION_05_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert status change after Assign To Me Mass Action for user without permissions accessed from Customer page - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I access Alerts Tab on Customers Page
    And I access Open AML Alerts Tab in Alerts Tab on Customers Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier on Customers Page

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
    And I access Alerts Tab on Customers Page
    Then I assert that I can not select icon Assign  To Me (Mass Action) on Customers Page

    Examples:
      | user                    |
      | aml_governance          |
      | aml_governance2         |
      | group_delegate          |
      | reviewer                |
      | quality_assurance       |
      | quality_assurance_local |