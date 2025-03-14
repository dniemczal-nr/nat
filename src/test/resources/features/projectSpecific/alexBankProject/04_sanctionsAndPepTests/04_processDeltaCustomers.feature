#clean verify -Dcucumber.filter.tags=@04WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspWlmSP
@04WLMSP

Feature: Importing customers for delta checks

  Background:
    Given I open NetReveal Environment
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    When I increment endofday by one for orgUnit code: "<orgunit>"
    And I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    Then I insert file "CUSTOMERS_YYYYMMDD.txt" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filepath                                           | orgunit |
      | ./testFiles/isp/wlmsp/customers/deltaChecks/00037/ | 00037   |
      | ./testFiles/isp/wlmsp/customers/deltaChecks/00038/ | 00038   |
      | ./testFiles/isp/wlmsp/customers/deltaChecks/80007/ | 80007   |
      | ./testFiles/isp/wlmsp/customers/deltaChecks/80026/ | 80026   |
      | ./testFiles/isp/wlmsp/customers/deltaChecks/80030/ | 80030   |
      | ./testFiles/isp/wlmsp/customers/deltaChecks/80031/ | 80031   |
