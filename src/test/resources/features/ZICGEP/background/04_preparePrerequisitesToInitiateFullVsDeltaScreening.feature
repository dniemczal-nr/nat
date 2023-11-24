#mvn clean verify -Dcucumber.filter.tags="@ImportTestUsers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ZurichBackground
@InitFullVsDeltaScreening

Feature: Prepare the prerequisites to initiate the Full vs Delta screening process

  Scenario Outline: Prepare the prerequisites to initiate the Full vs Delta screening process
    Given I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server

    When I get file "<acquisitionScheduleFile>" from "Acquisition schedule" REMOTE server directory and save it in local "WATCHLIST" test files directory
    And I get file "<cronScheduleConfigFile>" from "Cron schedule" REMOTE server directory and save it in local "WATCHLIST" test files directory
    And I set time in "<cronScheduleConfigFile>" file that CRON detection job should start in 10 minutes
    And I replace "<!--  <import>/opt/netreveal/ZURICH_BATCH/conf/acquisition/WLM/scheduleconfig_wlm(zic_crontrigger).xml</import> -->" with "<import>/opt/netreveal/ZURICH_BATCH/conf/acquisition/WLM/scheduleconfig_wlm(zic_crontrigger).xml</import>" in file "<acquisitionScheduleFile>" from local "WATCHLIST" test files directory
    And I put file "<acquisitionScheduleFile>" from "WATCHLIST" local test files into "Acquisition schedule" remote server folder
    And I put file "<cronScheduleConfigFile>" from "WATCHLIST" local test files into "Cron schedule" remote server folder
    Then I assert that file "<acquisitionScheduleFile>" appeared in "Acquisition schedule" remote server directory waiting up to 5 seconds
    And I assert that file "<cronScheduleConfigFile>" appeared in "Cron schedule" remote server directory waiting up to 5 seconds
    When I reboot BATCH 1 server and wait up to 600 attempts until it starts working again

    Then I disconnect from REMOTE server

    Examples:
      | acquisitionScheduleFile                  | cronScheduleConfigFile                  |
      | scheduleconfig_compliance_standalone.xml | scheduleconfig_wlm(zic_crontrigger).xml |
