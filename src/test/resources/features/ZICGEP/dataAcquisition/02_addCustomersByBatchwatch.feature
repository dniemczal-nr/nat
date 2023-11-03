#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@NetRevealCustomersBatchwatchAcquisition

Feature: Put Batchwatch data to be processed to give an alert as a result

  Scenario Outline: Put Batchwatch files to be processed to give an alert as a result
    Given I set connection with 1 BATCH server
    And I set SFTP Channel connection with BATCH server
    When I get file "zic_orgunits_flags.txt" from SVN "CUSTOMERS" folder and put it locally in "SQL queries" test files
    And I run an sql script to change some flags for the purposes of screening process
    Then I assert that zurich OrgUnit flags are properly changed in DB

    When I create test file "lastBatchwatchCustomersPutDate.txt" with content "CURRENT DB TIME" in "Batchwatch CUSTOMERS" test files directory
    And I get file "BATCHWATCH_DETECTION.txt" from SVN "Batchwatch CUSTOMERS" folder and put it locally in "Batchwatch CUSTOMERS" test files
    And I get file "BATCHWATCH_DETECTION.txt.flag" from SVN "Batchwatch CUSTOMERS" folder and put it locally in "Batchwatch CUSTOMERS" test files
    And I put file "BATCHWATCH_DETECTION.txt" from "Batchwatch CUSTOMERS" local test files into "Batchwatch" remote server folder
    And I put file "BATCHWATCH_DETECTION.txt.flag" from "Batchwatch CUSTOMERS" local test files into "Batchwatch" remote server folder
    And I put file "lastBatchwatchCustomersPutDate.txt" from "Batchwatch CUSTOMERS" local test files to SVN automationTestsWorkspace folder

    Examples:
      | user  |
      | admin |