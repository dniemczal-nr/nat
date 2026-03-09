#mvn clean verify -Dcucumber.filter.tags="@provideAutoTestFolderStructureInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_EnvAvailabilityCheck

Feature: Check if NetReveal environment is available

  Scenario: Check if NetReveal environment is available
    When I open NetReveal Environment
    Then I assert that I am on the NetReveal LoginPage