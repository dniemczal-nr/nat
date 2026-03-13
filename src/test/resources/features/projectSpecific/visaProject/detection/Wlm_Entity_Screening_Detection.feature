@Visa_WlmEntityScreeningDetection @Visa_Regression @Visa_Smoke
Feature: Validate Detection for wlm Entity screening

  Scenario Outline: Validate wlm Entity screening detection for fields "<inputName>", "<inputNationality>", "<inputCountry>" and "<inputIdNumber>" is working as expected for valid "<matchData>" for "<jiraId>"
    Given I created a entity alert using caas api with following details:
      | fieldName        | expectedValue      |
      | inputName        | <inputName>        |
      | inputCountry     | <inputCountry>     |
      | inputNationality | <inputNationality> |
      | inputIdNumber    | <inputIdNumber>    |
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_sm_01"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I filter results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
    Then I assert field values in score details on Alert Details Page:
      | fieldName        | expectedValue  |
      | Individual Score | <Score>        |
      | Match Against    | <matchAgainst> |
      | Check Name       | <checkName>    |
      | Match Data       | <matchData>    |
      | Match Reason     | <matchReason>  |
    And I verify all soft asserts

    Examples:
      | jiraId     | inputName          | inputCountry | inputNationality | inputIdNumber | Score | matchAgainst       | checkName                                  | matchData                                                                        | matchReason   |
      | VSAML-2461 | Michael DANILOVICH | ZZ           | ZZ               | 10000000000   | 100%  | B2BC ADVERSE MEDIA | Entity against IND WC Adverse Media - Full | subject_name = Michael DANILOVICH Weighted Fuzzy Match >= 90% Michael DANILOVICH | Adverse Media |