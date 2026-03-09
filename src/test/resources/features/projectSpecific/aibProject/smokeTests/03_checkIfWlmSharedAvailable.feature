#mvn clean verify -Dcucumber.filter.tags="@AIB_SmokeTests" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_SmokeTests
@wlmShared

Feature: Smoke - 03 - Check if "/opt/wlm24_7_shared" is available on all servers

  Scenario Outline: Check WLM-Shared on all relevant nodes
    Then I check WLM Shared mount on "UI" host
    And I check WLM Shared mount on "BATCH" host
    And I check WLM Shared mount on "RT" host
    And I check WLM Shared mount on "SMBD" host

    Examples:
      | users     |
      | admin     |