#mvn clean verify -Dcucumber.filter.tags="@IspCddCustomers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtde
@IspBackground
@IspCddCustomers

Feature: 04 Processing customers data for CDD testing

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    Given I increment endofday by one for orgUnit code: "<orgunit>"
    And I open NetReveal Environment
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filename               | filepath                   | orgunit |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/isp/cdd/00038/ | 00038   |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/isp/cdd/80031/ | 80031   |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/isp/cdd/80007/ | 80007   |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/isp/cdd/80026/ | 80026   |
