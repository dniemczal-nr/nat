#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_04 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_FR_IMI_CIB_00_sanity
@ISPT3_branch_FR_IMI_CIB_00_sanity_04

Feature: 00 Sanity - 04 - Generate an S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario: Checking if user can Generate an Alert through ad-hoc lookup
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I select value: "Subject" from dropdown list with name: "DS_ID"
    And I select value: "WLM Processing Group" from dropdown list with name: "PG_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "JOINT STOCK COMPANY ALFA-BANK" to text field with Id: "sys_singlelookup_section_DSFields__subject_name_mvf_0"
    And I enter value: "P" to text field with Id: "sys_singlelookup_section_DSFields__subject_type_code_mvf_0"
    And I select value: "ISP-Madrid" from dropdown list with name: "organization"
    And I click button with label: "Perform"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | New             |
      | Type/Sub-Type   | Sanctions & PEP |
    And I wait here for: "5" seconds
    And I filter results by "Description" column with "JOINT STOCK COMPANY ALFA-BANK" value
    And I select the first available alert on All Alerts Page
    Then I assert that Alert status is "New"