#mvn clean verify -Dcucumber.filter.tags="@AIB_SmokeTests" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_SmokeTests
@AIB_nds_version

Feature: Smoke - 04 - Verify if configuration is deployed - compare version between "version.properties" and "nds_installer package"

  Scenario Outline: Check if file with proper version are existing on UI
    When I check and remember core version from SVN
    Then I check if configuration is deployed

    Examples:
      | users |
      | admin |