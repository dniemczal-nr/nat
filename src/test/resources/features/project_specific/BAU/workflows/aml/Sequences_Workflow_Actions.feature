@all
@common
@P2
@SequencesAndWorkflowActionsBAU
Feature: [BAU][P2] Sequences And Workflow Actions

  Background:
    Given I open environment

  @DNBES-178
  Scenario: Sequences And Workflow Actions - Defect ISO3 code in sequecnes and workflows actions (Corporate Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new AML Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom "
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I hove over element with title: "Create Customer"
    And I click element with label: "Corporate"
    And I enter value: "Test Company1" to text field: "COMPANY_NAME" in popup section
    And I select value: "Norway" from dropdown list with name: "COUNTRY_OF_RESIDENCE" in popup section
    And I click button with label: "Submit" in popup section
    And I click on link in row: "1" in field " CHANGE_IMPLICATED" in section name: "Customers"
    And I create Altinn Report with caseReasons: "Annet"
    And I Submit to Altinn
    And I go to Altinn Form
    And I see value: "NO (Norway)" in Altinn Form
    And I logout from application

  @DNBES-178
  Scenario: Sequences And Workflow Actions - Defect ISO3 code in sequecnes and workflows actions (Personal Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new AML Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom "
    And I link Case to New Customer as Main Subject with customerId: "10801050000"
    And I create Altinn Report with caseReasons: "Annet"
    And I Submit to Altinn
    And I go to Altinn Form
    And I see value: "AF (Afghanistan)" in Altinn Form
    And I logout from application
