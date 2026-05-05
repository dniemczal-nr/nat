#mvn clean verify -Dcucumber.filter.tags=@T3_01_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_HO_02_background_by_datasource
@ISPT3_branch_HO_02_background_by_datasource_02_01

Feature: 02 Background - 01 - Create Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    Given I increment endofday by one for orgUnit code: "0306900000"
    And I open NetReveal Environment
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I check the number of full screening signals today and store it
    When I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filename               | filepath                                  | orgunit    |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/ispt3/background/workflow_HO/ | 0306900000 |

  Scenario: I trigger WLM by CCL trigger and wait for finish
    Given I check the number of delta screening signals from last 12 hours and store it
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I create empty CCL file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" and save it
    And I increment endofday by one for orgUnit code: "0306900000"
    And I read and store date from endofday file from BATCH server for orgUnit code: "0306900000"
    And I insert file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./" with correct end of day into "0306900000" orgunit directory
    And I delete the file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted delta signals increased by "1" than stored for "1800" seconds


  @T3_02_01_Adhoc
  @ignore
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
