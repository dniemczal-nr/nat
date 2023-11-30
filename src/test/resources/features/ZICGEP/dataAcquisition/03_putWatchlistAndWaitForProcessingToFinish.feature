#mvn clean verify -Dcucumber.filter.tags="@ImportTestUsers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ZurichBackground
@PutWatchlistToBatchServer

Feature: Put WATCHLIST to BATCH server and wait for it to be processed by IGS server

  Background:
    #step needed just for temporary solution to keep the remote driver session alive while waiting in waitForFileInRemoteDirectory()
    Given I open NetReveal Environment

  Scenario Outline: Put WATCHLIST to BATCH server and wait for it to be processed by IGS server
    Given I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    When I get file "<sqlThatSetsFlags>" from SVN "CUSTOMERS" folder and put it locally in "SQL queries" test files
    And I run an sql script to change some flags for the purposes of screening process
    Then I assert that zurich OrgUnit flags are properly changed in DB

    When I assert that WORLDCHECK WATCHLIST has already been imported after the last QA build
    When I get file "<watchlistName1>" from SVN "WATCHLIST" folder and put it locally in "WATCHLIST" test files
    And I get file "<watchlistName2>" from SVN "WATCHLIST" folder and put it locally in "WATCHLIST" test files
    And I get file "<aliasesFile>" from SVN "WATCHLIST" folder and put it locally in "WATCHLIST" test files
    And I create test file "<saveLastWatchlistNameFile>" with content "<watchlistName2>" in "WATCHLIST" test files directory
    And I put file "<saveLastWatchlistNameFile>" from "WATCHLIST" local test files to SVN automationTestsWorkspace folder if it does not exist there
    And I get file "<saveLastWatchlistNameFile>" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I read "<saveLastWatchlistNameFile>" file to decide whether "<watchlistName1>" list or "<watchlistName2>" list should be put in the system
    And I create flag file needed for watchlist files to be processed using "<aliasesFile>" aliases file
    And I put file "rememberedWatchlist" from "WATCHLIST" local test files into "WATCHLIST" remote server folder
    And I put file "<aliasesFile>" from "WATCHLIST" local test files into "WATCHLIST" remote server folder
    And I put file "flag.txt" from "WATCHLIST" local test files into "WATCHLIST" remote server folder
    Then I assert that file "rememberedWatchlist" appeared in "WATCHLIST" remote server directory waiting up to 1 seconds
    And I assert that file "<aliasesFile>" appeared in "WATCHLIST" remote server directory waiting up to 1 seconds
    And I assert that file "flag.txt" appeared in "WATCHLIST" remote server directory waiting up to 1 seconds
    And I assert that file "rememberedWatchlist" disappeared in "WATCHLIST" remote server directory waiting up to 3000 seconds
    And I assert that file "<aliasesFile>" disappeared in "WATCHLIST" remote server directory waiting up to 3000 seconds
    And I assert that file "flag.txt" disappeared in "WATCHLIST" remote server directory waiting up to 3000 seconds
    When I save remembered watchlist name to "<saveLastWatchlistNameFile>" file
    And I put file "<saveLastWatchlistNameFile>" from "WATCHLIST" local test files to SVN automationTestsWorkspace folder

    Given I set connection with IGS server
    And I set SFTP Channel connection with connected REMOTE server
    Then I assert that file "igs.lock" appeared in "Currently used Model Id" remote server directory waiting up to 3000 seconds
    And I assert that file "igs.lock" disappeared in "Currently used Model Id" remote server directory waiting up to 3000 seconds
    Then I disconnect from REMOTE server

    Examples:
      | saveLastWatchlistNameFile               | watchlistName1                            | watchlistName2                            | aliasesFile                                        | sqlThatSetsFlags       |
      | lastImportedDeltaWorldcheckListName.txt | premium-world-check-week_sfp-update-1.csv | premium-world-check-week_sfp-update-2.csv | world-check-native-character-names-week-update.csv | zic_orgunits_flags.txt |