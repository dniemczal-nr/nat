#@all
#@bau
#@P2
#@SequencesAndWorkflowActionsBAU

Feature: [BAU][P2][DNBES-178] BAU - Sequences And Workflow Actions - Defect ISO3 code in sequences and workflows actions

    ####### Turn off Altinn related test cases

#  Background:
#    Given I open environment
#    And I log into application by login: "admin" and password: "password"
#
#  @DNBES-178
#  Scenario Outline: Corporate Customer
#    When I go to Case with alternate identifier: "DNBES-178-1"
#    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
#    And I hove over element with title: "Create Customer"
#    And I click element with label: "Corporate"
#    And I enter value: "<value>" to text field: "COMPANY_NAME" in popup section
#    And I select value: "Norway" from dropdown list with name: "COUNTRY_OF_RESIDENCE" in popup section
#    And I click button with label: "Submit" in popup section
#    And I create Altinn Report with caseReasons: "Annet"
#    And I Submit to Altinn
#    And I go to Altinn Form
#    Then I see value: "NO" in Altinn Form
#    And I logout from application
#
#    Examples:
#      | value         |
#      | Test Company1 |
#
#  @DNBES-178
#  Scenario: Personal Customer
#    When I go to Case with alternate identifier: "DNBES-178-2"
#    When I link Case to New Customer as Main Subject with customerId: "10801050000"
#    And I create Altinn Report with caseReasons: "Annet"
#    And I Submit to Altinn
#    And I go to Altinn Form
#    Then I see value: "AE" in Altinn Form
#    And I logout from application
