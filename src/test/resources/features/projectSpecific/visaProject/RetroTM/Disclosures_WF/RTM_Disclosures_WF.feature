#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_RTM @Visa_RTM_Disclosure_WF @Visa_Workflows
Feature: Verify disclosures workflow for Retro TM

  Background:
    Given I open NetReveal Environment

#  @Outline_RtmDisclosureA
#  Scenario: VSAML-4719 Verify user is able to create a disclosure
#    Given I log into NetReveal as "test_b2bc_aml_co_01"
#    And I create a manual case for RTM if "true"
#      | field             | value                          |
#      | Case Name Prefix  | ManualCase                     |
#      | Type/Sub-Type     | AML - Suspicious Activity B2BC |
#      | Organization Unit | B2BC                           |
#      | Risk              | High                           |
#      | Case Reason       | Case created                   |
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Cases"
#    And I am searching for all cases created today
#    And I change case status to "SAR Required" if pre-requisite is "true" and logged in user "test_b2bc_aml_co_01"
#    And I filter case results by "Status" column with "SAR Required" value
#    And I Open the first non locked case with status "SAR Required" on All Cases Page
#    When I select key action "Create FinCEN Disclosure" on 'AML - Suspicious Activity B2BC' Case Details Page
#    Then I validate workflow action completion message is displayed
#    And I verify user is present on edit disclosure page

  @Outline_RtmDisclosureB
  Scenario: VSAML-4735 Verify user is able to preview a disclosure
    Given I log into NetReveal as "test_b2bc_aml_co_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "Generic" on All Disclosures Page
    And I click on search button on all disclosures page
    When I click on Preview button for the first disclosure in the list
    Then I Validate that report pdf is downloaded successfully
