@all
@screen
@P1
@CustomerDetailsScreen
Feature: [BASE][P1][DNBPLATMIG-1781] Screen Common - Create new fields in Detica views from the IFS, additions from scorecard data

  Background:
    Given I open environment

  @DNBPLATMIG-1781
  @DNBPLATMIG-4486
  Scenario: [AC S7] Create new fields in Detica views from the IFS, additions from scorecard data
    When I log into application by login: "aml_dnb" and password: "Password1"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "760105000" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on first link in field "CUSTOMER_NAME" in section name: "Matching Customers"
    Then I see field with label: "COUNTRY_OF_ORIGIN" in section: "Company Overview"
    And I see field with label: "DNB_PUBLICLY_QUOTED_FLAG" in section: "Company Overview"
    And I see field with label: "DNB_LEGAL_ENTITY_TYPE" in section: "Company Overview"
    And I see field with label: "BANKRUPT_FLAG" in section: "Company Overview"
    And I see field with label: "DNB_NEGATIVE_MEDIA" in section: "Company Overview"
    And I click icon button with hint: "View Full Details"
    Then I see field with label: "COUNTRY_OF_ORIGIN" in section: "Full Customer Record"
    And I see field with label: "DNB_PUBLICLY_QUOTED_FLAG" in section: "Full Customer Record"
    And I see field with label: "DNB_LEGAL_ENTITY_TYPE" in section: "Full Customer Record"
    And I see field with label: "BANKRUPT_FLAG" in section: "Full Customer Record"
    And I see field with label: "DNB_NEGATIVE_MEDIA" in section: "Full Customer Record"
    And I see field with label: "DNB_SOURCE_OF_FUNDS" in section: "Full Customer Record"
    But I do not see field with label: "LINK_TYPE" in section: "Full Customer Record"
    And I see field with label: "DNB_NA_COUNTRY_CONCAT" in section: "Full Customer Record"
    And I see field with label: "DNB_TH_COUNTRY_CONCAT" in section: "Full Customer Record"
    And I see field with label: "DNB_SOURCE_OF_FUNDS_INFO" in section: "Full Customer Record"
    And I see field with label: "DNB_SOURCE_OF_FUNDS_SAT" in section: "Full Customer Record"
    And I see field with label: "DNB_SOURCE_OF_FUNDS_INFO" in section: "Full Customer Record"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "0101070007B" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on first link in field "CUSTOMER_NAME" in section name: "Matching Customers"
    Then I see field with label: "COUNTRY_OF_ORIGIN" in section: "Biographical Summary"
    And I see field with label: "BANKRUPT_FLAG" in section: "Biographical Summary"
    And I see field with label: "DNB_NEGATIVE_MEDIA" in section: "Biographical Summary"
    And I click icon button with hint: "View Full Details"
    Then I see field with label: "COUNTRY_OF_ORIGIN" in section: "Full Customer Record"
    And I see field with label: "BANKRUPT_FLAG" in section: "Full Customer Record"
    And I see field with label: "DNB_NEGATIVE_MEDIA" in section: "Full Customer Record"
    And I see field with label: "DNB_SOURCE_OF_FUNDS" in section: "Full Customer Record"
    But I do not see field with label: "LINK_TYPE" in section: "Full Customer Record"
    And I see field with label: "DNB_NA_COUNTRY_CONCAT" in section: "Full Customer Record"
    And I see field with label: "DNB_TH_COUNTRY_CONCAT" in section: "Full Customer Record"
    And I see field with label: "DNB_SOURCE_OF_FUNDS_INFO" in section: "Full Customer Record"
    And I see field with label: "DNB_SOURCE_OF_FUNDS_SAT" in section: "Full Customer Record"
    And I see field with label: "DNB_SOURCE_OF_FUNDS_INFO" in section: "Full Customer Record"
    And I logout from application
