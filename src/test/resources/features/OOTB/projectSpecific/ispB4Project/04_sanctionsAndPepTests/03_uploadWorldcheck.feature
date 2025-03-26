#clean verify -Dcucumber.filter.tags=@03IspWlmSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspWlmSP
@03IspWlmSP

Feature: 03 WLM Import Worldcheck list

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    
  Scenario: WLM S&P 03 - I upload delta Worldcheck list
    Given I check the number of full screening signals today and store it
    When I copy file "./testFiles/isp/wlmsp/worldcheck/wc.csv" into remote directory "/opt/netreveal_batch/conf/wlm/worldcheck/"
    And I copy file "./testFiles/isp/wlmsp/worldcheck/flag.txt" into remote directory "/opt/netreveal_batch/conf/wlm/worldcheck/"
    Then I wait to have increased number of deleted full screening signals than stored for "1800" seconds
