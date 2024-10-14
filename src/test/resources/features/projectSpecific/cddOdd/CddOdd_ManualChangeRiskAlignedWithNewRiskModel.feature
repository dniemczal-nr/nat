@all
@cdd_odd
@P1
@CddOdd_ManualChangeRiskForNewRiskModel
Feature: [DNBPLATMIG-6189][CRR 2024] Manual Change Risk function should be aligned with new Risk Model structure

  Background:
    Given I open environment

  @DNBPLATMIG-6189
  Scenario Outline: Send message
    When I log into application by login: "<login>" and password: "<password>"
    And I send "1" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | login | password | messageName                  |
      | admin | password | DNBPLATMIG-6189_Customer.xml |

  @DNBPLATMIG-6189
  Scenario: Change Risk combobox verification
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "DNBPLATMIG6189_SKT"
    And I click on tab with label: "CDD Risk"
    And I click button with text: "Change Risk"
    And I validate that values in dropdown with name: "NEW_ASSIGNED_RISK_LEVEL_ID" are not duplicated in popup section
    And I select value: "Low" from dropdown list with id: "CDD_ChangeRiskCustomerPopUp__NEW_ASSIGNED_RISK_LEVEL_ID"
    And I enter value: "Just some boring comment" to text field: "COMMENTS" in popup section
    And I click button with text: "Save"
    Then I see value: "Low" in column: "cell_CDD_AssignedRiskLevel_1" in row: "1" in section name: "Customer CDD Risk History"

  @DNBPLATMIG-6189
  Scenario: Change Risk combobox verification with dnb_customer_prospect set to null
    When I run DB update: "update customers set dnb_customer_prospect = null where customer_source_ref_id = 'DNBPLATMIG6189_SKT'"
    And I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "DNBPLATMIG6189_SKT"
    And I click on tab with label: "CDD Risk"
    And I click button with text: "Change Risk"
    And I validate that values in dropdown with name: "NEW_ASSIGNED_RISK_LEVEL_ID" are not duplicated in popup section
    And I select value: "Standard" from dropdown list with id: "CDD_ChangeRiskCustomerPopUp__NEW_ASSIGNED_RISK_LEVEL_ID"
    And I enter value: "And another boring comment" to text field: "COMMENTS" in popup section
    And I click button with text: "Save"
    Then I see value: "Standard" in column: "cell_CDD_AssignedRiskLevel_1" in row: "1" in section name: "Customer CDD Risk History"