#mvn clean verify -Dcucumber.filter.tags="@Metro_Detection_CDD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Metro_Detection_CDD
@Metro_CDD
@MBV9-1769

Feature: Test for CDD detection

  # TODO:
  # Test data:
    # 1. Real time message: Customer prospect
    # 2. Batch: Customer retail - overwriting RT data
  # - Validation of check name text
  # - GenAI -  analyse risk model and configuration

  @DataLoading_CDD_Detection
    @DataLoading_CDD_Detection_Realtime
    @Metro_CDD_Detection_Action
  Scenario Outline: Loading data for detection CDD - RealTime
    When I am changing customer id in xml message for incrementing one in file "<fileName>"
    When I send xml RT messages via REST API from file "<fileName>" and store Response Info

    Examples:
      | fileName         |
      | CddDetection.txt |

  @Metro_Detection_CDD_Action
  Scenario: Preparing CddDetection.csv file - incrementing customer id
    When I am changing customer id in cdd detection file for incrementing one in directory

  @Metro_Detection_CDD_Validation
  Scenario: Check if customer was hitted under correct check and contribution
    Then I check CDD detection using CddDetection.csv file

    @MetroBatchLoading_CDD
    @MetroBatchLoading_CDD_Detection
    @DataLoading_CDD_Detection
    @DataLoading_CDD_Detection_Batch
      @Metro_CDD_Detection_Action
  Scenario Outline: Loading data for detection CDD - Batch
    # Prerequirements
    When I rename all files in "<directory>" local batch directory by removing incremented endofday
    And I remove envelope file from "<directory>" local batch directory
    And I remove envelope flag file from "<directory>" local batch directory
    And I am changing customer id in batch files for incrementing one in directory "<directory>"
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
  @test2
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