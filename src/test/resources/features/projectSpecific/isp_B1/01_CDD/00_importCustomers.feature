#clean verify -Dcucumber.filter.tags=@01WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCDDBatchRegression
@00importCustomers
@CDD_Example_001

Feature: 00 Importing customers for testing CDD Scenarios via Batch

  Background:
    Given I open NetReveal Environment
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    When I increment endofday by one for orgUnit code: "<orgunit>"
    And I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    Then I insert file "CUSTOMERS_YYYYMMDD.txt" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filepath                        | orgunit  |
      | ./testFiles/01_CDD_testdata/01/ | 01-00000 |
      | ./testFiles/01_CDD_testdata/35/ | 35-00000 |
  #     | ./testFiles/isp/cdd/80030/ | 80030   |

#      | ./testFiles/isp/cdd/80007/ | 80007   |
#      | ./testFiles/isp/cdd/80026/ | 80026   |
#      | ./testFiles/isp/cdd/80031/ | 80031   |
