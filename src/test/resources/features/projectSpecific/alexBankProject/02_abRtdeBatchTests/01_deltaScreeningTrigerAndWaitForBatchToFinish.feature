#clean verify -Dcucumber.filter.tags=@05WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCDDBatchRegression
@01deltaScreening

Feature: 01 WLM CCL trigger and wait for finish

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario: I trigger WLM by CCL trigger and wait for finish
    Given I check the number of delta screening signals from last 12 hours and store it
    When I create empty CCL file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" and save it
    And I increment endofday by one
    And I read and store date from endofday file from BATCH server
    And I insert file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted delta signals increased by "1" than stored for "1800" seconds


