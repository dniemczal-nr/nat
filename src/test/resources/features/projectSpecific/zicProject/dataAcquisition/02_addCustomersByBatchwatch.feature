#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@NetRevealCustomersBatchwatchAcquisition

Feature: Put Batchwatch data to be processed to give an alert as a result

  Scenario Outline: Put Batchwatch files to be processed to give an alert as a result
    Given I set connection with 3 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    When I get file "zic_orgunits_flags.txt" from SVN "CUSTOMERS" folder and put it locally in "SQL queries" test files
    And I run an sql script to change some flags for the purposes of screening process
    Then I assert that zurich OrgUnit flags are properly changed in DB
    
    And I get file "{string}" from "{string}" REMOTE server directory and save it in local "{string}" test files directory

    When I create test file "<lastPutDateFile>" with content "CURRENT DB TIME" in "Batchwatch CUSTOMERS" test files directory
    And I get file "<file>" from SVN "Batchwatch CUSTOMERS" folder and put it locally in "Batchwatch CUSTOMERS" test files
    And I get and store Batchwatch CUSTOMERS data from file "<file>"
    Then I assert that CUSTOMERS required for BATCHWATCH processing exist in DB
    When I get file "<flagFile>" from SVN "Batchwatch CUSTOMERS" folder and put it locally in "Batchwatch CUSTOMERS" test files
    And I put file "<file>" from "Batchwatch CUSTOMERS" local test files into "Batchwatch" remote server folder
    And I put file "<flagFile>" from "Batchwatch CUSTOMERS" local test files into "Batchwatch" remote server folder
    And I put file "<lastPutDateFile>" from "Batchwatch CUSTOMERS" local test files to SVN automationTestsWorkspace folder

    Examples:
      | file                     | flagFile                      | lastPutDateFile                    |
      | BATCHWATCH_DETECTION.txt | BATCHWATCH_DETECTION.txt.flag | lastBatchwatchCustomersPutDate.txt |