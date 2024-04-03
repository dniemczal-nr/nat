#mvn clean verify -Dcucumber.filter.tags=@T3_01_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Sanity
@T3_01_01

Feature: 05 Workflows - 01 - Assign a new S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario: Generate Single Lookup San & PEP Alerts for QA environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I select value: "Subject" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "BIN Marwan Bilal" to text field with Id: "sys_singlelookup_section_DSFields__subject_name_mvf_0"
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I enter value: "Al-Qaida" to text field with Id: "sys_singlelookup_section_DSFields__subject_name_mvf_0"
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
