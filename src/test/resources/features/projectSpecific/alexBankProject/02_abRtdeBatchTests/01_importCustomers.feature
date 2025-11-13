#clean verify -Dcucumber.filter.tags=@01WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCDDBatchRegression
@01importCustomersCddBatchAB


Feature: 00 Importing customers for testing CDD Scenarios via Batch

  Background:
    Given I open NetReveal Environment
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    And I insert file "<filename>" from "<filepath>" with correct end of day into directory
    And I wait here for: "<300>" seconds
    Examples:
      | filename               | filepath                             |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/alexbank/cdd/ALEXBANKCB/ |




