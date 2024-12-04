#mvn clean verify -Dcucumber.filter.tags=@T3_01_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background

Feature: 01 Background - 01 - Create Alerts

  Background:
    Given I open NetReveal Environment

    @ISPT3_branch_FR_IMI_CIB_01_background
    @ISPT3_branch_FR_IMI_CIB_01_background_01_01
  Scenario Outline: I put CUSTOMERS files into the acquisition directory to generate alerts by BATCH
    Given I increment endofday by one for orgUnit code: "0306900871"
    And I open NetReveal Environment
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I check the number of full screening signals today and store it
    When I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filename               | filepath                               | orgunit    |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/ispt3/background/workflow_IMICIB/ | 0306900871 |

    @ISPT3_branch_FR_IMI_CIB_01_background
    @ISPT3_branch_FR_IMI_CIB_01_background_01_01
  Scenario: I trigger WLM by CCL trigger and wait for finish
    Given I check the number of delta screening signals from last 12 hours and store it
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I create empty CCL file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" and save it
    And I increment endofday by one for orgUnit code: "0306900871"
    And I read and store date from endofday file from BATCH server for orgUnit code: "0306900871"
    And I insert file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./" with correct end of day into "0306900871" orgunit directory
    And I delete the file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted delta signals increased by "1" than stored for "1800" seconds

@ISPT3_branch_FR_IMI_CIB_01_background_OOSH
  Scenario Outline: I put CUSTOMERS files into the acquisition directory to generate alerts by BATCH
    Given I increment endofday by one for orgUnit code: "0306900871"
    And I open NetReveal Environment
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I check the number of full screening signals today and store it
    When I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filename               | filepath                               | orgunit    |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/ispt3/background/workflow_IMICIB/ | 0306900871 |

@ISPT3_branch_FR_IMI_CIB_01_background_OOSH
  Scenario: I trigger WLM by CCL trigger and wait for finish
    Given I check the number of delta screening signals from last 12 hours and store it
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I create empty CCL file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" and save it
    And I increment endofday by one for orgUnit code: "0306900871"
    And I read and store date from endofday file from BATCH server for orgUnit code: "0306900871"
    And I insert file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./" with correct end of day into "0306900871" orgunit directory
    And I delete the file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted delta signals increased by "1" than stored for "1800" seconds

