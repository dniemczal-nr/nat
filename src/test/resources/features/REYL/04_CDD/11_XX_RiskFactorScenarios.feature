#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@REYL_CDD
@ISPREYLGEP-XX
Feature: 11 CDD - XX - Risk factor scenarios (REYL)
  Tests cover:
  - One-time loading and processing of dedicated CDD test customers
  - Verification of specific risk factor contributions via DB assertions
  - One scenario per risk factor (starting with PEP)

  ###########################################################################
  # SCENARIO 0 – LOAD AND PROCESS CUSTOMERS (SETS GLOBAL READY FLAG)
  ###########################################################################

  @TC-RISKFACTORS-LOAD
  Scenario: Load CDD risk-factor test customers and process them
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I save the current timestamp from the database
    When I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/11-XX/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish
    Then I mark CDD risk-factor scenarios as ready for testing

  ###########################################################################
  # SCENARIO 1 – PEP RISK FACTOR
  ###########################################################################

  @TC-PEP
  Scenario: PEP risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                 | riskFactorName           | expectedContribution |
      | 97B9C6E721CA3FA46FFD612AB4 | PEP Ingested Status Risk | 55000                |
      | EEB0B7F9B0177DC3F0309D265D | PEP Ingested Status Risk | 55000                |
