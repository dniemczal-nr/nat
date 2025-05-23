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

  @MetroBatchLoading_AMLManual
    @AMLManual_Stage1
  Scenario Outline: Loading test data for AML Manual
    # Prerequirements
    When I rename all files in "<directory>" local batch directory by removing incremented endofday
    And I remove envelope file from "<directory>" local batch directory
    And I remove envelope flag file from "<directory>" local batch directory
    And I am changing ids in batch files for incrementing one in directory "<directory>"
    And I check if there are no undeleted calendar signals to proceed batch processing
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
      | directory |
      | MBv9-1955 |

  @AMLManual_Stage2
  Scenario Outline: AML Manual - starting a process on UI
    Then I check if there are no undeleted calendar signals to proceed batch processing
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->AML Operations"
    And I click button with label: "New AML Operation"
    And I click radio button with label: "Detection"
    And I enter value: "<date>" to text field: "PROCESSING_DATE"
    And I enter value: "<saveAs>" to text field: "OPERATION_NAME"
    And I enter value: "<notes>" to text field: "NOTES"
    And I click button with label: "Start"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  | date       | saveAs           | notes              |
      | admin | 15/05/2016 | Regression check | Regression testing |


  @AMLManual_Stage2
  Scenario Outline: AML Manual - process validation: AML_Detection
    Then I assert that AML Operations process with name "<processName>" for date "<date>" in format YYYY-MM-DD and notes "<notes>" has started
    And I assert that AML Operations process with name "<processName>" for date "<date>" in format YYYY-MM-DD and notes "<notes>" has finished successfully

    Examples:
      | processName   | date       | notes              |
      | AML_Detection | 2016-05-15 | Regression testing |

  @AMLManual_Stage3
  Scenario Outline: AML Manual - process ending validation
    Then I assert that AML Orch process with name "<processName>" for date "<date>" in format YYYY-MM-DD has started
    And I assert that AML Orch process with name "<processName>" for date "<date>" in format YYYY-MM-DD has finished successfully

    Examples:
      | processName          | date       |
      | AMLMANIET_Processing | 2016-05-15 |

  @AMLManual_Stage3
  Scenario: Set ready_to_output flag to W for last smbd detection
    When I change ready_to_output flag to W for last smbd run

  @AMLManual_Stage3
    # TO DO: prepare file and change its name
  Scenario Outline: Checking detections
    Then I check AML detections amount with file "AmlDetection_<fileName>.csv"

    Examples:
      | fileName |
      | positive |

  @AMLManual_Stage4
  Scenario: Checking if ready_to_output flag is set for all detections from last smbd run
    Then I assert that ready_to_output flag is set to D for all records in last smdb run

  @AMLManual_Stage5
    # TO DO: change file name and parametrize it in the method
  Scenario: Checking alert generation - positive
    Then I assert that alert is generated based on file AmlDetection_positive.csv



