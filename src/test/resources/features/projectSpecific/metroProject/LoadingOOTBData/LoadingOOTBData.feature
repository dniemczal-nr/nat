#mvn clean verify -Dcucumber.filter.tags="@LoadingOOTBTestData" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@LoadingOOTBData

Feature: Loading OOTB Data

  Scenario Outline: Loading OOTB Data
    # Prerequirements
    When I check if there are no undeleted calendar signals to proceed batch processing
    # Test
    And I check & store CURRENTDAY date in NetReveal DB
    And I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    And I increment the latest endofday from Acquisition Progress page by one
    And I put test file from directory "<directory>" into a waiting folder
    And I wait here for: "5" seconds
    Then I assert that envelope_.zip.log file is created on waiting folder
    And I put flag test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory |
      | OOTB      |