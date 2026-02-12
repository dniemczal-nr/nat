#mvn clean verify -Dcucumber.filter.tags="@provideAutoTestFolderStructureInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@getAndStoreAllNetRevealVersionDetailsData

Feature: Open NetReveal Version Details page and store the details locally in file

  Scenario: Open NetReveal Version Details page and store the details locally in file
    Given I get and store in Scenario Container all currently NetReveal Version Details
    When I find and store the date of the last QA build