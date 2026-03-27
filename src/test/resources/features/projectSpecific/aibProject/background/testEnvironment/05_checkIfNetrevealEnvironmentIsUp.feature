#mvn clean verify -Dcucumber.filter.tags="@provideAutoTestFolderStructureInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_EnvAvailabilityCheck

Feature: Background - 00 - Check if NetReveal environment is available

  Scenario: Check if NetReveal environment is available
    Given I set connection with 1 BATCH server using proper method according to environment
    And I set connection with RT server using proper method according to environment
    And I set connection with SMBD server using proper method according to environment
    When I store key "BATCH" with value "connection required" in Scenario Data Container
    And I store key "RT" with value "connection required" in Scenario Data Container
    And I store key "SMBD" with value "connection required" in Scenario Data Container
    Then I assert that all required server connections were established
    When I check if SSO is enabled and store the info with 'ssoEnabled' key
    And I create flag file "ssoEnabled.txt" with content "true" in "Temporary data" test files directory if scenarioDataContainer value "ssoEnabled" is "true"
    When I open NetReveal Environment
    Then I assert that I am on the NetReveal LoginPage