@all
@wlm
@P1
@WLMRiskEvaluatedRelationships

Feature: [WLM_BATCH][P1][DNBPLATMIG-2161][DNBPLATMIG-2722] WLM - Risk Evaluated Relationships

  Background:
    Given I open environment
    And I log into application by login: "dnb_aml_analyst" and password: "Password1"
    
    # Preparing data - PEP Exclusion to make records visible under New Relationships To Evaluate
  @DNBPLATMIG-2161
    @DNBPLATMIG-2722
  Scenario Outline: PEP Exclusion
    When I go to Alert with id: "WCR%" relating customerId: "<custID>" with view: "Generic"
    And I assign to me the current Alert if it is not already assigned to me
    And I run PEP Exclusion with data: label: "PEP Matches", PEP Exclusion List: "Confirmed PEP list", Category: "International PEP" and Comment
    And I logout from application

    Examples:
      | custID         |
      | DNBPLATMIG2161 |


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