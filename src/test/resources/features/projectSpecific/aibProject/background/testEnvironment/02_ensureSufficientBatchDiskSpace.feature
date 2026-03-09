#mvn clean verify -Dcucumber.filter.tags="@provideAutoTestFolderStructureInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_Background
@ensureSufficientDiscSpace

Feature: Background - 02 - Ensure that there is sufficient free space on BATCH server

  Scenario: Check if there is sufficient free space on BATCH server
    When I set connection with 1 BATCH server using proper method according to environment
    And I send ssh command: "df -BM / | awk 'NR==2 {print $4}'" and store response as: "response"
    Then I assert that there is at least 3000 MB of free space on the root of the last connected server