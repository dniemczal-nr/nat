#mvn clean verify -Dcucumber.filter.tags="@provideAutoTestFolderStructureInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@getAndStoreAllNetRevealVersionDetailsData

Feature: Open NetReveal Version Details page and store the details locally in file

  Scenario: Open NetReveal Version Details page and store the details locally in file
    Given I open NetReveal Environment Version Details page
    When I get and store in Scenario Container all currently NetReveal Version Details
    And I save "NetRevealVersionDetails" HashMap from Scenario Container to file "NetRevealVersionData" and store in "Temporary data" test files directory
    And I read HashMap from file "NetRevealVersionData" in "Temporary data" test files directory and store as "NetRevealVersionDetails"