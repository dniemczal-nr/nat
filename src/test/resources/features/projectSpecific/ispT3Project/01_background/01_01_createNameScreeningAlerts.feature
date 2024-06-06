#mvn clean verify -Dcucumber.filter.tags=@T3_01_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@T3_01_01

Feature: 01 Background - 01 - Create Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    Given I increment endofday by one for orgUnit code: "0306900871"
    And I open NetReveal Environment
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I check the number of full screening signals today and store it
    When I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filename               | filepath                                        | orgunit    |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/projectSpecific/ispT3/02Background/ | 0306900871 |

@T3_01_01_Adhoc
  Scenario: Generate Single Lookup San & PEP Alerts for QA environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I select value: "Subject" from dropdown list with name: "DS_ID"
    And I select value: "WLM Processing Group" from dropdown list with name: "PG_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "ANJEM CHOUDARY" to text field with Id: "sys_singlelookup_section_DSFields__subject_name_mvf_0"
    And I enter value: "P" to text field with Id: "sys_singlelookup_section_DSFields__subject_type_code_mvf_0"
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
