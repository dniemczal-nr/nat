@all
@screen
@P1
@WLMRiskEvaluatedRelationships
Feature: [WLM_BATCH][P1][DNBPLATMIG-2161][DNBPLATMIG-2722] WLM Batch - Exclusions

  Background:
    Given I open environment

#  @DNBPLATMIG-2162
#  @DNBPLATMIG-2722
#  # broken for now
#  Scenario: Standard list of all non-evaluated relationships, where the person is added to Confirmed PEP list
#    #When I log into application by login: "dnb_aml_analyst" and password: "Password1"
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Back Office->Risk Non Evaluated Relationships" to call screen
#    And I click button with label: "Submit"
#    Then I see warning containing message: "You must enter a search criteria."
#    And I enter value: "* " to text field: "CUSTOMER_SOURCE_REF_ID"
#    And I click button with label: "Submit"
#    And I see at least: "1" rows in section: "Results"
#    And I see column: " CP_CUSTOMER_SOURCE_REF_ID" in section: "Results"
#    And I click on link in row: "1" in field " CP_CUSTOMER_SOURCE_REF_ID" in section name: "Results"
#    And I see section with name: "Related Party Information"
#    And I see section with name: "Active Relationships Evaluation"
#    And I logout from application
#    Then I am on login page


  @DNBPLATMIG-2161
  @DNBPLATMIG-2722
  Scenario: Standard list of all evaluated relationships, where the person is added to Confirmed PEP list
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I select menu option: "Back Office->Risk Evaluated Relationships" to call screen
    Then I see no rows in section name: "Results"
    And I click button with label: "Submit"
    Then I see warning containing message: "You must enter a search criteria."
    And I enter value: "* " to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Submit"
    And I see at least: "1" rows in section: "Results"
    And I see column: " CP_CUSTOMER_SOURCE_REF_ID" in section: "Results"
    And I click on link in row: "1" in field " CP_CUSTOMER_SOURCE_REF_ID" in section name: "Results"
    And I see section with name: "Related Party Information"
    And I see section with name: "Active Relationships Evaluation"
    And I logout from application



