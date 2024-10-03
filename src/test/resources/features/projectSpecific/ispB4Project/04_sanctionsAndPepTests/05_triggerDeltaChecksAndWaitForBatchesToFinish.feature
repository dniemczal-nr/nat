#clean verify -Dcucumber.filter.tags=@05WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspWlmSP
@05WLMSP

Feature: 05 WLM CCL trigger and wait for finish

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: I trigger WLM by CCL trigger and wait for finish
    Given I check the number of delta screening signals from last 12 hours and store it
    When I create empty CCL file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" and save it
    And I increment endofday by one for orgUnit code: "<orgunit>"
    And I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    And I insert file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./" with correct end of day into "<orgunit>" orgunit directory
    And I delete the file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted delta signals increased by "1" than stored for "1800" seconds

    Examples:
      | orgunit |
      | 00037   |
      | 00038   |
      | 80007   |
      | 80026   |
      | 80030   |
      | 80031   |
