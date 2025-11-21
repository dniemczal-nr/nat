#mvn clean verify -Dcucumber.filter.tags="@Metro_Detection_CDD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Metro_Detection_CDD
@Metro_CDD
@MBV9-1769

Feature: Test for CDD detection

  # DB steps commented until connection with Adminervo prepared

  # TODO:
  # Test data:
  # - GenAI -  analyse risk model and configuration
  # - Correct validation for checks info text - trimming is not readable and still throws error even if expected and
  # actual texts are the same
  # - do a mechanism for checking alerts if there are already created - lists throw null pointer

  # RT Message

  @DataLoading_CDD_Detection_Realtime
    @Metro_CDD_Detection_Realtime
  Scenario Outline: Loading data for detection CDD - RealTime
    When I am changing customer id in xml message for incrementing one in file "<fileName>"
    And I send xml RT messages via REST API from file "<fileName>" and store Response Info

    Examples:
      | fileName         |
      | CddDetection.txt |


  @Metro_Detection_CDD_Action
    @Metro_CDD_Detection_Realtime
    @DataLoading_CDD_Detection_Realtime
  Scenario Outline: Preparing CddDetection.csv file - incrementing customer id
    When I am changing customer id in "<inputType>" cdd detection file for incrementing one

    Examples:
      | inputType |
      | realtime  |
      | batch     |

#  @Metro_Detection_CDD_Validation_Realtime
#    @Metro_CDD_Detection_Realtime
#  Scenario Outline: Check if customer was hitted under correct check and contribution
#    Then I check contribution for given check using "<inputType>" CddDetection.csv file
#    And I check text for given check using "<inputType>" CddDetection.csv file
#    And I get list of customers with generated CDD alerts
#
#    Examples:
#      | inputType |
#      | realtime  |
#
#  @Metro_Detection_CDD_Validation_Realtime
#  @Metro_CDD_Detection_Realtime
#  @RiskModelValidation
#  Scenario: Check if Risk was scored properly
#    Then I check if risk was scored in accordance with Risk Model for customers from "realtime" CddDetection.csv file
#
#  @Metro_Detection_CDD_Validation_Realtime
#    @Metro_CDD_Detection_Realtime
#    @AlertGenerationValidation
#  Scenario Outline: Check alert generation
#    Then I check if generation of CDD alerts is in accordance with Risk Model for customers from "<inputType>" CddDetection.csv file
#
#    Examples:
#      | inputType |
#      | realtime  |
#
#     # Batch
#
#  @Metro_CDD_Detection_Action_Batch
#  Scenario Outline: Inserting product types for testing Customer Account Type check
#    When I insert values product_id: "<prodId>", version_id: <versProdId> and product_name: "<prodName>" for table Product if values are not already there
#    And I insert values prod_src_type_code: "<prodId>", prod_id: "<prodId>", vers_id: <versProdSrcTypeId> and prod_src_type_desc: "<prodSrcTypeDesc>" for table Prod_src_type if values are not already there
#
#    Examples:
#      | prodId | versProdId | prodName | versProdSrcTypeId | prodSrcTypeDesc |
#      | 100    | 1          | 100      | 0                 | Business        |
#      | 110    | 1          | 110      | 0                 | Business        |
#      | 105    | 1          | 105      | 0                 | Business        |

  @MetroBatchLoading_CDD
    @MetroBatchLoading_CDD_Detection
    @DataLoading_CDD_Detection_Batch
    @Metro_CDD_Detection_Action_Batch
  Scenario Outline: Loading data for detection CDD - Batch
    # Prerequirements
    When I rename all files in "<directory>" local batch directory by removing incremented endofday
    And I remove envelope file from "<directory>" local batch directory
    And I remove envelope flag file from "<directory>" local batch directory
    #And I check if there are no undeleted calendar signals to proceed batch processing
    And I am changing ids in batch files for incrementing one in directory "<directory>"
    # Test
#    And I check & store CURRENTDAY date in NetReveal DB
#    And I set connection with 1 BATCH server
#    And I set SFTP Channel connection with connected REMOTE server
#    And I increment the latest endofday from Acquisition Progress page by one
#    And I change timestamp in "<fileName>" file in "<directory>" local batch directory for endofday plus one
#    And I rename all files in "<directory>" local batch directory by adding incremented endofday
#    And I pack all files in "<directory>" local batch directory into Envelope Zip File
#    And I put test file from directory "<directory>" into a waiting folder
#    Then I assert that envelope_.zip.log file is created on waiting folder
    When I create flag test file in directory "<directory>"
#    And I put flag test file from directory "<directory>" into a waiting folder
#    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory     | fileName  |
      | detection/cdd | CUSTOMERS |

#  @Metro_Detection_CDD_PreValidation_Batch
#  Scenario: Check if batch data were load properly (check flags on Aquisition/Feedback directory)
#    When I check & store CURRENTDAY date in NetReveal DB
#    And I set connection with 1 BATCH server
#    And I set SFTP Channel connection with connected REMOTE server
#    Then I assert that file with name "envelope_success" and format "zip.flag" is present on Feedback Batch Directory
#    When I check if there are no undeleted calendar signals to proceed batch processing
#    Then I assert that file with name "acq_success" and format "flag" is present on Feedback Batch Directory
#    And I assert that file with name "wlm_success" and format "flag" is present on Feedback Batch Directory
#    And I assert that file with name "cdd_success" and format "flag" is present on Feedback Batch Directory
#    And I assert that file with name "aml_success" and format "flag" is present on Feedback Batch Directory
#    But I assert that file with name "acq_bad" and format "zip" is not present on Feedback Batch Directory
#
#  @Metro_Detection_CDD_PreValidation_Batch
#  Scenario: Check if proper signals were started in Calendar signal table
#    When I check & store CURRENTDAY date in NetReveal DB
#    And I assert that calendar_signal with name "WLM Full" has started for the currentday
#    And I assert that calendar_signal with name "AMLDET_SmbdProcessing" has started for the currentday
#    But I assert that calendar_signal with name "SUSPICIOUS_ACTIVITY_AGS_READY" has not started for the currentday
#    And I assert that calendar_signal with name "AMLIET_SmbdProcessing" has not started for the currentday
#    And I assert that calendar_signal with name "AMLIET_AGS" has not started for the currentday
#
#  @Metro_Detection_CDD_Validation_Batch
#  Scenario Outline: Check customer check
#    Then I check contribution for given check using "<inputType>" CddDetection.csv file
#    And I check text for given check using "<inputType>" CddDetection.csv file
#
#    Examples:
#      | inputType |
#      | batch     |
#
#  @Metro_Detection_CDD_Validation_Batch
#  @RiskModelValidation
#  Scenario: Check if Risk was scored properly
#    Then I check if risk was scored in accordance with Risk Model for customers from "batch" CddDetection.csv file
#
#  @Metro_Detection_CDD_Validation_Batch
#    @Metro_CDD_Detection_Batch
#    @AlertGenerationValidation
#  Scenario Outline: Check if alerts where generated
#    Then I check if generation of CDD alerts is in accordance with Risk Model for customers from "<inputType>" CddDetection.csv file
#
#    Examples:
#      | inputType |
#      | batch     |
