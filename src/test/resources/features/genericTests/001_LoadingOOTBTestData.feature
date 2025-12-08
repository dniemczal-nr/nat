#mvn clean verify -Dcucumber.filter.tags="@LoadingOOTBTestData" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

Feature: Loading OOTB Data

  @LoadingOOTBData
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

  @Metro_OOTB_PreValidation_Batch
  Scenario: Check if batch data were load properly (check flags on Aquisition/Feedback directory)
    When I check & store CURRENTDAY date in NetReveal DB
    And I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    Then I assert that file with name "envelope_success" and format "zip.flag" is present on Feedback Batch Directory
    When I check if there are no undeleted calendar signals to proceed batch processing
    Then I assert that file with name "acq_success" and format "flag" is present on Feedback Batch Directory
    And I assert that file with name "wlm_success" and format "flag" is present on Feedback Batch Directory
    And I assert that file with name "cdd_success" and format "flag" is present on Feedback Batch Directory
    And I assert that file with name "aml_success" and format "flag" is present on Feedback Batch Directory
    But I assert that file with name "acq_bad" and format "zip" is not present on Feedback Batch Directory

  @Metro_OOTB_PreValidation_Batch
  Scenario: Check if proper signals were started in Calendar signal table
    When I check & store CURRENTDAY date in NetReveal DB
    And I assert that calendar_signal with name "WLM Full" has started for the currentday
    And I assert that calendar_signal with name "AMLDET_SmbdProcessing" has started for the currentday
    But I assert that calendar_signal with name "SUSPICIOUS_ACTIVITY_AGS_READY" has not started for the currentday
    And I assert that calendar_signal with name "AMLIET_SmbdProcessing" has not started for the currentday
    And I assert that calendar_signal with name "AMLIET_AGS" has not started for the currentday