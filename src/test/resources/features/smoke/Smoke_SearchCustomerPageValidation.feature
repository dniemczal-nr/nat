@all
@smoke
@P2
@Smoke_SearchCustomerPageValidation
Feature: [CDD_ODD][P2] Smoke - Search Customer Page validation

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I open section with text: "Supplementary Attributes" if it is not opened

  @DNBPLATMIG-2733
  Scenario: [DNBPLATMIG-2733] Mismatch search field and Customer category and output category
    # TODO Provide data for the following categories
    Then I see following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME    |
      | Conductor       | CUSTOMER_CATEGORY_CODE |
      | Connected Party | CUSTOMER_CATEGORY_CODE |
      | Contact Person  | CUSTOMER_CATEGORY_CODE |
      | Customer        | CUSTOMER_CATEGORY_CODE |
      | Respondent      | CUSTOMER_CATEGORY_CODE |
      | Retail          | CUSTOMER_CATEGORY_CODE |
      | Sub-Customer    | CUSTOMER_CATEGORY_CODE |
      | Third Party     | CUSTOMER_CATEGORY_CODE |
      | Unknown         | CUSTOMER_CATEGORY_CODE |
    And I logout from application

  @DNBPLATMIG-1627
  Scenario: [DNBPLATMIG-1627] Display org. unit on a subject (customer) when searching for the subject
    When I select value: "Norway Eiendom" from dropdown list with name: "ORGUNIT_ID"
    And I click button with label: "Search"
    Then I see column: "Organization Unit" in section: "Matching Customers"
    And I see value: "Norway Eiendom" in field: " ORGUNIT_CODE" in row: "1" in section name: "Matching Customers"
    And I logout from application

  @DNBPLATMIG-1739
  Scenario: [DNBPLATMIG-1739] Phase 3: Medium is showing wrongly in the drop down list of CDD Risk field in customer search screen.
    Then I see following values in dropdown field
      | VALUE     | DROPDOWN FIELD NAME |
      | High      | RISK_SCORE_NAME     |
      | Increased | RISK_SCORE_NAME     |
      | Low       | RISK_SCORE_NAME     |
      | Standard  | RISK_SCORE_NAME     |
    But I do not see value: "Medium" in dropdown field: "RISK_SCORE_NAME"
    And I logout from application
