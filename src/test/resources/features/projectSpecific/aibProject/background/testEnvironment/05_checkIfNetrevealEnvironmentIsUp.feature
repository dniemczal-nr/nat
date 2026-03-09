#mvn clean verify -Dcucumber.filter.tags="@provideAutoTestFolderStructureInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@TestBuildPreparing
@AIB_EnvAvailabilityCheck

Feature: Check if NetReveal environment is available

  Scenario: Check if NetReveal environment is available
    Given I set connection with 1 BATCH server using proper method according to environment
    And I set connection with RT server using proper method according to environment
    And I set connection with SMBD server using proper method according to environment
    When I store key "BATCH" with value "connection required" in Scenario Data Container
    And I store key "RT" with value "connection required" in Scenario Data Container
    And I store key "SMBD" with value "connection required" in Scenario Data Container
    Then I assert that all required server connections were established
    When I open NetReveal Environment
    Then I assert that I am on the NetReveal LoginPage