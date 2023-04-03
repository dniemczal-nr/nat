@all
@common
@P2
@Common_CountryExemptionsFunctionality

Feature: [COMMON][P2][DNBPLATMIG-4604] Processing - Additional changes regarding Country Exemptions functionality

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4604
  Scenario Outline: [AC S13] Additional changes regarding Country Exemptions functionality
    When I go to Customer with id: "<custID>"
    And I click on tab with part of label: "Country Exemptions"
    And I fill required fields and save to update Customer Exemption status on Customer Details Page
    And I click on tab with part of label: "Audit Log"
    Then I see following values in table
      | VALUE                                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | Added/Updated country: BQ, Scenario: DS01 | CommentText | 1          | Audit Log    |
      | BEAST text                                | CommentText | 1          | Audit Log    |
    And I select value: "*" from "DNB_COUNTRY_EXEMPT_LIST" where "customer_source_ref_id='<custID>'"
    And I run DB update: "INSERT INTO dnb_country_exempt_list (customer_id, customer_source_ref_id, organisational_unit, country_code, country_name, scenario, datalabel, comments, username)VALUES ('Newonce001', '0101070000A', 'PNMO', 'BQ', '(Bonaire Saint Eustatius and Saba)', 'DS01', 'taxhaven', 'test', 'manual db insert')" and expect failure
    And I logout from application


    Examples:
      | custID      |
      | 0101070000A |



