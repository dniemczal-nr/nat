#mvn clean verify -Dcucumber.filter.tags="@Metro_AmlManual" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_AML
@Metro_AML
@Metro_AmlManual
@MBV9-1955
@MBV9-2082
@MBV9-2069

Feature: Test for AML Manual Functionality

  Background:
    Given I open NetReveal Environment

  @AMLManual_Stage1
  Scenario: Storing number of detections and alerts before AML Manual launch
    When I store number of smbd detections in scenario data container
    And I store number of AML Alerts in scenario data container
    And I insert value into ACCOUNT_MONITORING_LIST table if it is empty

  @MetroBatchLoading_AMLManual
    @AMLManual_Stage1
  Scenario Outline: Loading test data for AML Manual
    # TO DO Add transaction which will have alert time base null detection (D)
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
    And I change timestamp in "TRANSACTIONS" file in "<directory>" local batch directory for endofday plus one
    And I change timestamp in "CUSTOMERS" file in "<directory>" local batch directory for endofday plus one
    And I rename all files in "<directory>" local batch directory by adding incremented endofday
    And I pack all files in "<directory>" local batch directory into Envelope Zip File
    And I put test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.log file is created on waiting folder
    When I create flag test file in directory "<directory>"
    And I put flag test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory |
      | MBv9-1955 |

  @Metro_AmlManual_PreValidation_Batch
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

  @Metro_AmlManual_PreValidation_Batch
  Scenario: Check if proper signals were started in Calendar signal table
    When I check & store CURRENTDAY date in NetReveal DB
    And I assert that calendar_signal with name "WLM Full" has started for the currentday
    And I assert that calendar_signal with name "AMLDET_SmbdProcessing" has started for the currentday
    And I assert that calendar_signal with name "SUSPICIOUS_ACTIVITY_AGS_READY" has started for the currentday
    And I assert that calendar_signal with name "AMLIET_SmbdProcessing" has started for the currentday
    And I assert that calendar_signal with name "AMLIET_AGS" has started for the currentday

#  @AMLManual_Stage2
#  Scenario: Storing number of detections and alerts before AML Manual launch
#    Then I assert that there are new detections to compare with number from container
#    And I assert that there are new aml alerts to compare with number from container
#    When I store number of smbd detections in scenario data container
#    And I store number of AML Alerts in scenario data container

  @AMLManual_Stage2
  Scenario Outline: AML Manual - starting a process on UI
    Then I check if there are no undeleted calendar signals to proceed batch processing
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->AML Operations"
    And I click button with label: "New AML Operation"
    And I click radio button with label: "Detection"
    And I enter value from last processing date into processing input field on AML Operations Page
    And I enter value: "<saveAs>" to text field: "OPERATION_NAME"
    And I enter value: "<notes>" to text field: "NOTES"
    And I click button with label: "Start"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  | saveAs           | notes              |
      | admin | Regression check | Regression testing |


  @AMLManual_Stage3
  Scenario Outline: AML Manual - process validation: AML_Detection
    When I check & store CURRENTDAY date in NetReveal DB
    Then I assert that AML Operations process with name "<processName>" for endofday and notes "<notes>" has started
    And I assert that AML Operations process with name "<processName>" for endofday and notes "<notes>" has finished successfully

    Examples:
      | processName   | notes              |
      | AML_Detection | Regression testing |

  @AMLManual_Stage3
  Scenario Outline: AML Manual - process ending validation
    When I check & store CURRENTDAY date in NetReveal DB
    Then I assert that AML Orch process with name "<processName>" for endofday has started
    And I assert that AML Orch process with name "<processName>" for endofday has finished successfully

    Examples:
      | processName          |
      | AMLMANIET_Processing |

  #@AMLManual_Stage4
  # Not applicable when AGS is working, leaving commented just in case
#  Scenario: Set ready_to_output flag to W for last smbd detection
#    When I change ready_to_output flag to W for last smbd run

  @AMLManual_Stage4
  Scenario: Checking if there are new smbd detection and alerts after launching AML Manual
    Then I assert that there are new detections to compare with number from container
    And I assert that there are new aml alerts to compare with number from container

  @AMLManual_Stage4
    # TO DO: think how to distinguish automatic and manual
  Scenario Outline: Checking detections
    Then I check AML detections amount with file "<fileName>"

    Examples:
      | fileName            |
      | AmlMan_positive.csv |

  @AMLManual_Stage5
  Scenario: Checking if ready_to_output flag is set for all detections from last smbd run
    Then I assert that ready_to_output flag is set to D or N for all records in last smdb run

  @AMLManual_Stage6
    # TO DO: think how to cover question of alert_reason
  Scenario Outline: Checking alert generation - positive
    Then I assert that alert is generated based on file "<fileName>" with positive cases

    Examples:
      | fileName            |
      | AmlMan_positive.csv |

  @AMLManual_Stage7
    # TO DO: think how to distinguish alerts generated by automatic detection and manual detection
  Scenario Outline: Checking alert visibility on the UI mechanism
    When I am getting first aml alert identifier which is visible on UI
    And I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I search first AML Alert which was on UI on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see page with title: "AML - Suspicious Activity Alert"
    And I logout

    Examples:
      | user  |
      | admin |