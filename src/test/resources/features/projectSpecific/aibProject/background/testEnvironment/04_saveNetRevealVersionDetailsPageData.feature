#mvn clean verify -Dcucumber.filter.tags="@provideAutoTestFolderStructureInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@getAndStoreAllNetRevealVersionDetailsData

Feature: Background - 04 - Open NetReveal Version Details page and store the details locally in file

  Scenario: Open NetReveal Version Details page and store the details locally in file
    Given I set connection with UI server using proper method according to environment
    And I set SFTP Channel connection with connected REMOTE server
    And I get and store Client Version from UI server
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I get and store in Scenario Container all currently NetReveal Version Details
    When I save "NetRevealVersionDetails" HashMap from Scenario Container to file "NetRevealVersionDetails.json" and store in "Temporary data" test files directory