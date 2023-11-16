#mvn clean verify -Dcucumber.filter.tags="@ImportTestUsers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ZurichBackground
@PublishModelRepositoryForMultinode

Feature: Put WATCHLIST on IGS server and wait for it to be processed

  Scenario Outline: Put WATCHLIST on IGS server and wait for it to be processed
    Given I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    And I assert that WORLDCHECK WATCHLIST has already been imported after the last QA build
    When I get file "<watchlistName1>" from SVN "WATCHLIST" folder and put it locally in "WATCHLIST" test files
    And I get file "<watchlistName2>" from SVN "WATCHLIST" folder and put it locally in "WATCHLIST" test files
    And I create test file "<saveFile>" with content "<watchlistName2>" in "WATCHLIST" test files directory
    And I put file "<saveFile>" from "WATCHLIST" local test files to SVN automationTestsWorkspace folder if it does not exist there
    And I get file "<saveFile>" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I read "<saveFile>" file to decide whether "<watchlistName1>" list or "<watchlistName2>" list should be put in the system
    And I put file "rememberedWatchlist" from "WATCHLIST" local test files into "WATCHLIST" remote server folder
    And I save remembered watchlist name to "<saveFile>" file
    And I put file "<saveFile>" from "WATCHLIST" local test files to SVN automationTestsWorkspace folder

    Given I set connection with IGS server
    And I set SFTP Channel connection with connected REMOTE server
    When I wait for 120 seconds until file "igs.lock" appears in "Currently used Model Id" remote server directory
    Then I assert that file "igs.lock" disappeared in "Currently used Model Id" remote server directory waiting up to 1100 seconds
    Then I disconnect from REMOTE server

    Examples:
      | saveFile                                | watchlistName1                            | watchlistName2                            |
      | lastImportedDeltaWorldcheckListName.txt | premium-world-check-week_sfp-update-1.txt | premium-world-check-week_sfp-update-2.txt |