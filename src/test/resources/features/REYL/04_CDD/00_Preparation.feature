#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@REYL_PREPARATION
@REYL_CDD

Feature: Load all needed data for CDD tests

  Background:
    Given I open NetReveal Environment

  @ISPREYLGEP-30
  Scenario: I put all of the batch files needed for processing into the acquisition directory
    Given I increment endofday by one for default orgunit
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/IFS/CDD/02-30/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish
    Then I mark CDD risk-factor scenarios as ready for testing

  @ISPREYLGEP-29
  Scenario: I put all of the batch files needed for processing into the acquisition directory
    Given I increment endofday by one for default orgunit
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/IFS/CDD/01-29/CUSTOMERS_YYYYMMDD.txt              |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish
    Then I mark CDD risk-factor scenarios as ready for testing

   @ISPREYLGEP-38
   Scenario: I put all of the batch files needed for processing into the acquisition directory
     Given I increment endofday by one for default orgunit
     Given I set connection with BATCH server
     And I set SFTP Channel connection with BATCH server
     When I read and store date from endofday file from BATCH server for default orgunit
     And I insert files with correct end of day into default orgunit directory
       | ./testFiles/IFS/CDD/08-38/CUSTOMERS_YYYYMMDD.txt              |
       | ./testFiles/IFS/CDD/08-38/CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt |
     And I wait for the acquisition to finish
     And I wait for the scoring to finish
     Then I mark CDD risk-factor scenarios as ready for testing

   @ISPREYLGEP-32
   Scenario: I put initial customers for risk model and transitions into the acquisition directory
     Given I increment endofday by one for default orgunit
     Given I set connection with BATCH server
     And I set SFTP Channel connection with BATCH server
     When I read and store date from endofday file from BATCH server for default orgunit
     And I insert files with correct end of day into default orgunit directory
       | ./testFiles/IFS/CDD/04-32/initial/CUSTOMERS_YYYYMMDD.txt |
     And I wait for the acquisition to finish
     And I wait for the scoring to finish


