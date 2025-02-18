#mvn clean verify -Dcucumber.filter.tags="@Metro_Detection_CDD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Metro_Detection_CDD
@Metro_CDD
@MBV9-1769

Feature: Test for CDD detection

  # TODO:
  # - test steps to download current risk model
  # - test steps to download current configuration
  # - GenAI -  analyse risk model and configuration
  # - Check if detection is performed currently - db query?

  @MetroBatchLoading_Detection_CDD
    @MetroBatchLoading_CDD
    @MetroBatchLoading_CDD_Detection
  Scenario Outline: Loading data for detection CDD
    # Prerequirements
    When I rename all files in "<directory>" local batch directory by removing incremented endofday
    And I remove envelope file from "<directory>" local batch directory
    And I remove envelope flag file from "<directory>" local batch directory
    And I check if there are no undeleted calendar signals to proceed batch processing
    # Test
    And I check & store CURRENTDAY date in NetReveal DB
    And I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    And I increment the latest endofday from Acquisition Progress page by one
    And I change timestamp in CUSTOMER file in "<directory>" local batch directory for endofday plus one
    And I rename all files in "<directory>" local batch directory by adding incremented endofday
    And I pack all files in "<directory>" local batch directory into Envelope Zip File
    And I put test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.log file is created on waiting folder
    When I create flag test file in directory "<directory>"
    And I put flag test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory     |
      | detection/cdd |


  @Metro_Detection_CDD_Validation
  Scenario: Check if customer was hitted under correct check and contribution
    Then I check CDD detection using CddDetection.csv file

  @Metro_Detection_CDD_Validation
    @RiskModelValidation
  Scenario: Check if Risk was scored properly
    Then I check if risk was scored in accordance with Risk Model for customers from CddDetection.csv file

  @Metro_Detection_CDD_Validation
  @AlertGenerationValidation
  Scenario: Check alert generation
    Then I check if generation of CDD alerts is in accordance with Risk Model for customers from CddDetection.csv file