#mvn clean verify -Dcucumber.filter.tags="@000_Aml_LoadingData" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Detection_Aml
@000_Aml_LoadingData

Feature: Loading test data for AML detection

  # Remark for creating of test data: customers id have to consist of number of scenario and number of testing variant
  # i.e. SS001_P1, DS01a_N2 etc.

  Scenario Outline: Loading AML test data
    # Prerequirements
    When I rename all files in "<directory>" local batch directory by removing incremented endofday
    And I remove envelope file from "<directory>" local batch directory
    And I remove envelope flag file from "<directory>" local batch directory
    And I check if there are no undeleted calendar signals to proceed batch processing
    And I am changing ids in batch files for incrementing one in directory "<directory>"
    # Test
    And I check & store CURRENTDAY date in NetReveal DB
    And I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    And I increment the latest endofday from Acquisition Progress page by one
    And I rename all files in "<directory>" local batch directory by adding incremented endofday
    And I pack all files in "<directory>" local batch directory into Envelope Zip File
    And I put test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.log file is created on waiting folder
    When I create flag test file in directory "<directory>"
    And I put flag test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory     |
      | detection/aml |
