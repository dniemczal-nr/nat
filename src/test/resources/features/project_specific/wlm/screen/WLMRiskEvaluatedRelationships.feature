@all
@screen
@P1
@WLMRiskEvaluatedRelationships
Feature: [WLM_BATCH][P1][DNBPLATMIG-2161][DNBPLATMIG-2722] WLM Batch - Exclusions

  Background:
    Given I open environment
    And I log into application by login: "dnb_aml_analyst" and password: "Password1"

  @DNBPLATMIG-2161
  @DNBPLATMIG-2722
  Scenario: Standard list of all evaluated relationships, where the person is added to Confirmed PEP list - preparing data - PEP Exclusion
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Assignment Attributes" if it is not opened
    And I click radio button with value : "U" on field name: "ASSIGNMENT_STATUS"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I enter value: "PEP" to filter field: "Description"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I run PEP Exclusion with data: label: "PEP Matches", PEP Exclusion List: "Confirmed PEP list", Category: "International PEP" and Comment
    And I logout from application

  @DNBPLATMIG-2161
  @DNBPLATMIG-2722
  Scenario: Standard list of all evaluated relationships, where the person is added to Confirmed PEP list - preparing data - Evaluate Relationship
    When I click on tab with label: "New Relationships To Evaluate"
    And I click on first link in field "CP_CUSTOMER_SOURCE_REF_ID" in section name: "New Relationships To Evaluate"
    And I select value: "LOW RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I enter value: "AT COMMENT" to text field: "COMMENT_TEXT"
    And I click button with label: "Update"
    And I logout from application

  @DNBPLATMIG-2161
  @DNBPLATMIG-2722
  Scenario: Standard list of all evaluated relationships, where the person is added to Confirmed PEP list
    When I select menu option: "Back Office->Risk Evaluated Relationships" to call screen
    Then I see no rows in section name: "Results"
    When I click button with label: "Submit"
    Then I see warning containing message: "You must enter a search criteria."
    When I enter value: "* " to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Submit"
    Then I see at least: "1" rows in section: "Results"
    And I see column: "Main Customer ID" in section: "Results"
    When I click on link in row: "1" in field " CP_CUSTOMER_SOURCE_REF_ID" in section name: "Results"
    Then I see section with name: "Related Party Information"
    And I see section with name: "Active Relationships Evaluation"
    And I logout from application



