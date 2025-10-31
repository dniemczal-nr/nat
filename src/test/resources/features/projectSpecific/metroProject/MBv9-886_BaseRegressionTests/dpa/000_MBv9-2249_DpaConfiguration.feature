#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_CDD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_DPA
@Metro_DPA
  # Ticket
@MBv9-2249

Feature: DPA configuration testing

  Background:
    Given I open NetReveal Environment

  @MetroBaseRegression_DPA_Action
    @MetroBatchLoading_DPA_BaseRegression
    @MetroBaseRegression_DPA_CustLoading
  Scenario Outline: Batch Rescore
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
    And I change timestamp in "<fileName>" file in "<directory>" local batch directory for endofday plus one
    And I rename all files in "<directory>" local batch directory by adding incremented endofday
    And I pack all files in "<directory>" local batch directory into Envelope Zip File
    And I put test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.log file is created on waiting folder
    When I create flag test file in directory "<directory>"
    And I put flag test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory | fileName  |
      | MBv9-2249 | CUSTOMERS |

  @MetroBaseRegression_DPA_Action
    @MetroBaseRegression_DPA_CustLoading
  Scenario Outline: Running RT message with High risk PROSPECT data
    When I am changing customer id in xml message for incrementing one in file "<messageName>"
    And I send xml RT messages via REST API from file "<messageName>" and store Response Info

    Examples:
      | messageName                        |
      | Test_MBv9_2249_AssociatedParty.txt |

  @MetroBaseRegression_DPA_PreValidation_Batch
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

  @MetroBaseRegression_DPA_PreValidation_Batch
  Scenario: Check if proper signals were started in Calendar signal table
    When I check & store CURRENTDAY date in NetReveal DB
    And I assert that calendar_signal with name "WLM Full" has started for the currentday
    And I assert that calendar_signal with name "AMLDET_SmbdProcessing" has started for the currentday
    But I assert that calendar_signal with name "SUSPICIOUS_ACTIVITY_AGS_READY" has not started for the currentday
    And I assert that calendar_signal with name "AMLIET_SmbdProcessing" has not started for the currentday
    And I assert that calendar_signal with name "AMLIET_AGS" has not started for the currentday
