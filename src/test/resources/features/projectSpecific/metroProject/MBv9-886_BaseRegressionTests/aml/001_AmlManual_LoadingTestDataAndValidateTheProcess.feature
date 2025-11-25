#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_AML
@Metro_AML

Feature: Regression testing AML

  Background:
    Given I open NetReveal Environment

    # README:

    # Bear in mind when running test after Full Build:
    # Before running a batch loading data, make sure that partition for transactions are added.
    # Otherwise it will be aquisition error.

    # Todo: Use Blazej's queries for partitioning
    # See: https://netreveal.atlassian.net/wiki/spaces/CC/pages/840597508/SaaS+SMBD+test+data+processing

    # Query:
    # SELECT inhrelid::regclass AS partition FROM pg_catalog.pg_inherits WHERE inhparent = 'transactions'::regclass;

    # Partitions to add:
    # Name      | From         | To            |
    # txn201405 | '2014-05-01' | '2014-06-01' |
    # txn201409 | '2014-09-01' | '2014-10-01' |
    # txn201411 | '2014-11-01' | '2014-12-01' |
    # txn201502 | '2015-02-01' | '2015-03-01' |
    # txn201503 | '2015-03-01' | '2015-04-01' |
    # txn201504 | '2015-04-01' | '2015-05-01' |
    # txn201505 | '2015-05-01' | '2015-06-01' |
    # txn201508 | '2015-08-01' | '2015-09-01' |
    # txn201509 | '2015-09-01' | '2015-10-01' |

  # This scenario comprise of 3 stages:
  # Prerequirements:
  #   1. Loading batch data
  #   2. Inserting into DB: Metro_HRKEYWORDS, Transaction type table
  #   3. Validation of batch processing: calendar_signals, processes in AML Orch Job Run table, flags
  # Test:
  #   1. Starting SMBD process from AML Operations Screen
  #   2. Validation of AML Operations process in AML Orch Job Run table

  # DB steps commented until connection with Adminervo prepared

  @AmlMan_LoadingData_Stage1
    @MetroBatchLoading_AML_BaseRegression
  Scenario Outline: Loading AML test data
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
#    And I rename all files in "<directory>" local batch directory by adding incremented endofday
#    And I pack all files in "<directory>" local batch directory into Envelope Zip File
#    And I put test file from directory "<directory>" into a waiting folder
#    Then I assert that envelope_.zip.log file is created on waiting folder
    When I create flag test file in directory "<directory>"
#    And I put flag test file from directory "<directory>" into a waiting folder
#    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory |
      | MBv9-932  |


#  @AmlMan_LoadingData_Stage1
#  Scenario: Check METRO_HRKEYWORDS table and insert rows if it's empty
#    When I insert values into METRO_HRKEYWORDS table if it is empty
#    Then I assert that METRO_HRKEYWORDS table is not empty

#  @AmlMan_LoadingData_Stage1
#  Scenario Outline: Adding necessary transaction types if there are no already added
    #When I insert txnTypeCode: "<txnTypeCode>", txnTypeDesc: "<txnTypeDesc>", scope: "<scope>", instrument: "<instrument>", region: "<region>" into Transaction type table if there is no such txnTypeCode
#    Then I assert that txnTypeCode: "<txnTypeCode>" was added to Transaction Type table
#
#    Examples:
#      | txnTypeCode | txnTypeDesc         | scope    | instrument | region   |
#      | SDBV        | SDBV                | EXTERNAL | WIRE       | DOMESTIC |
#      | 52          | 52                  | EXTERNAL | WIRE       | DOMESTIC |
#      | 272         | Agency Cash Service | EXTERNAL | CASH       | DOMESTIC |
#      | 898         | ATM WITHDRAWAL      | EXTERNAL | CASH       | DOMESTIC |

#  @AmlMan_LoadingData_PreValidation_Batch_New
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
#  @AmlMan_LoadingData_PreValidation_Batch_New
#  Scenario: Check if proper signals were started in Calendar signal table
#    When I check & store CURRENTDAY date in NetReveal DB
#    And I assert that calendar_signal with name "WLM Full" has started for the currentday
#    And I assert that calendar_signal with name "AMLDET_SmbdProcessing" has started for the currentday
#
#  @AmlMan_LoadingData_Stage2
#  Scenario Outline: AML Manual - process ending validation
#    When I check & store CURRENTDAY date in NetReveal DB
#    Then I assert that AML Orch process with name "<processName>" for endofday has started
#    And I assert that AML Orch process with name "<processName>" for endofday has finished successfully
#
#    Examples:
#      | processName              |
#      | AML_ProcessingAndTagging |

  @AmlMan_LoadingData_Stage2
  Scenario Outline: AML Manual - starting a process on UI
    #Then I check if there are no undeleted calendar signals to proceed batch processing
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->AML Operations"
    And I click button with label: "New AML Operation"
    And I click radio button with label: "<process>"
    And I enter date "<date>" in format DD-MM-YYYY into processing input field on AML Operations Page
    And I enter value: "<saveAs>" to text field: "OPERATION_NAME"
    And I enter value: "<notes>" to text field: "NOTES"
    And I click button with label: "Start"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  | process              | date       | saveAs           | notes                     |
#      | admin | Profiling            | 31-05-2014 | Regression check | TA_Profiling_31/05/2014   |
#      | admin | Profiling            | 30-09-2014 | Regression check | TA_Profiling_30/09/2014   |
#      | admin | Profiling            | 30-11-2014 | Regression check | TA_Profiling_30/11/2014   |
#      | admin | Profiling            | 15-02-2015 | Regression check | TA_Profiling_15/02/2015   |
#      | admin | Profiling            | 22-02-2015 | Regression check | TA_Profiling_22/02/2015   |
#      | admin | Profiling            | 30-04-2015 | Regression check | TA_Profiling_30/04/2015   |
#      | admin | Profiling            | 13-05-2015 | Regression check | TA_Profiling_13/05/2015   |
#      | admin | Profiling            | 15-05-2015 | Regression check | TA_Profiling_15/05/2015   |
#      | admin | Profiling            | 24-05-2015 | Regression check | TA_Profiling_24/05/2015   |
#      | admin | Profiling            | 25-05-2015 | Regression check | TA_Profiling_25/05/2015   |
#      | admin | Profiling            | 27-05-2015 | Regression check | TA_Profiling_27/05/2015   |
#      | admin | Complete AML process | 31-05-2015 | Regression check | TA_CompleteAml_31/05/2015 |
      | admin | Complete AML process | 08-01-2016 | Regression check | TA_CompleteAml_08/01/2016 |
      | admin | Complete AML process | 10-01-2016 | Regression check | TA_CompleteAml_10/01/2016 |
      | admin | Complete AML process | 13-01-2016 | Regression check | TA_CompleteAml_13/01/2016 |
      | admin | Complete AML process | 17-01-2016 | Regression check | TA_CompleteAml_17/01/2016 |
      | admin | Complete AML process | 31-01-2016 | Regression check | TA_CompleteAml_31/01/2016 |

#  @AmlMan_LoadingData_Stage3
#  Scenario Outline: AML Manual - process validation: AML_Detection
#    Then I assert that AML Operations process with name "<processName>" and notes "<notes>" has started
#    And I assert that AML Operations process with name "<processName>" and notes "<notes>" has finished successfully
#
#    Examples:
#      | processName                     | notes                     |
#      | AML_Profiling                   | TA_Profiling_31/05/2014   |
#      | AML_Profiling                   | TA_Profiling_30/09/2014   |
#      | AML_Profiling                   | TA_Profiling_30/11/2014   |
#      | AML_Profiling                   | TA_Profiling_15/02/2015   |
#      | AML_Profiling                   | TA_Profiling_22/02/2015   |
#      | AML_Profiling                   | TA_Profiling_28/02/2015   |
#      | AML_Profiling                   | TA_Profiling_30/04/2015   |
#      | AML_Profiling                   | TA_Profiling_13/05/2015   |
#      | AML_Profiling                   | TA_Profiling_15/05/2015   |
#      | AML_Profiling                   | TA_Profiling_24/05/2015   |
#      | AML_Profiling                   | TA_Profiling_22/05/2015   |
#      | AML_Profiling                   | TA_Profiling_25/05/2015   |
#      | AML_Profiling                   | TA_Profiling_27/05/2015   |
#      | AML_ProcessingAndTagging_Manual | TA_CompleteAml_31/05/2015 |


#  @AmlMan_LoadingData_Stage3
#  Scenario Outline: AML Manual - process ending validation
#    Then I assert that AML Orch process with name "<processName>" and date in format YYYYMMDD "<date>" has started
#    And I assert that AML Orch process with name "<processName>" and date in format YYYYMMDD "<date>" has finished successfully
#
#    Examples:
#      | processName          | date     |
#      | AMLMANIET_Processing | 20150531 |