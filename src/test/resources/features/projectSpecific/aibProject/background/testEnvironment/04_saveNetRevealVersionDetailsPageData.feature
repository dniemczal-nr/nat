#mvn clean verify -Dcucumber.filter.tags="@provideAutoTestFolderStructureInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@getAndStoreAllNetRevealVersionDetailsData

Feature: Background - 04 - Open NetReveal Version Details page and store the details locally in file

  Scenario: Open NetReveal Version Details page and store the details locally in file
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I get and store in Scenario Container all currently NetReveal Version Details
    When I save "NetRevealVersionDetails" HashMap from Scenario Container to file "NetRevealVersionDetails.json" and store in "Temporary data" test files directory