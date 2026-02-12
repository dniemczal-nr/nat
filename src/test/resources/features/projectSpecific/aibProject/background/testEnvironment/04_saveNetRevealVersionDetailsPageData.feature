#mvn clean verify -Dcucumber.filter.tags="@provideAutoTestFolderStructureInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@provideAutoTestFolderStructureInSvn

Feature: Open NetReveal Version Details page and store the details locally in file

  Scenario: Open NetReveal Version Details page and store the details locally in file
    Given I open NetReveal Environment Version Details page
    And