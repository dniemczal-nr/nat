#mvn clean verify -Dcucumber.filter.tags="@AmlAuto_Ds02a" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_AML
@Metro_AML
@Metro_AmlManual
@MBV9-1955
@MBV9-2082
@MBV9-2069

Feature: Test for AML Auto Functionality

  # README

  # This feature checks AML detection process after loading transactions on condition: transaction_date = CURRENTDAY
  # Because it's checked on DS02a scenario, where prerequirement should be presence of Account in Account Monitoring List,
  # then it has below order:
  # 1. Loading Customers and Accounts
  # 2. Validation of process: Calendar Signal, Aml Orch Job Run table, flags
  # 3. Inserting Account into Account Monitoring List
  # 4. Loading Transactions
  # 5. Repeating point 2.
  # 6. Checking V_SM_TRANSACTIONS table, detections and alerts

  # DB steps commented until connection with Adminervo prepared

  Background:
    Given I open NetReveal Environment

  @AMLAuto_Stage1
  Scenario Outline: Loading test data - Customers and Accounts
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
#    And I change timestamp in "CUSTOMERS" file in "<directory>" local batch directory for endofday plus one
#    And I rename all files in "<directory>" local batch directory by adding incremented endofday
#    And I pack all files in "<directory>" local batch directory into Envelope Zip File
#    And I put test file from directory "<directory>" into a waiting folder
#    Then I assert that envelope_.zip.log file is created on waiting folder
    When I create flag test file in directory "<directory>"
#    And I put flag test file from directory "<directory>" into a waiting folder
#    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory                     |
      | MBv9-1955_CustomerAndAccounts |


#  @Metro_AmlAuto_PreValidation_Batch_CustAndAcc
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
#  @Metro_AmlAuto_PreValidation_Batch_CustAndAcc
#  Scenario: Check if proper signals were started in Calendar signal table
#    When I check & store CURRENTDAY date in NetReveal DB
#    And I assert that calendar_signal with name "WLM Full" has started for the currentday
#    And I assert that calendar_signal with name "AMLDET_SmbdProcessing" has started for the currentday
#    But I assert that calendar_signal with name "SUSPICIOUS_ACTIVITY_AGS_READY" has not started for the currentday
#    And I assert that calendar_signal with name "AMLIET_SmbdProcessing" has not started for the currentday
#    And I assert that calendar_signal with name "AMLIET_AGS" has not started for the currentday
#
#  @AMLAuto_Stage2
#  Scenario Outline: Inserting account into Account Monitoring List table
#    When I store iteration number in batch file from directory "<directory>" in scenario data container
    #And I insert value into ACCOUNT_MONITORING_LIST table
#
#    Examples:
#      | directory                     |
#      | MBv9-1955_CustomerAndAccounts |

  @AMLAuto_Stage2
  Scenario Outline: Loading data with transactions
    # Prerequirements
    #When I assert that account from current iteration was successfully inserted into ACCOUNT_MONITORING_LIST table
    And I rename all files in "<directory>" local batch directory by removing incremented endofday
    And I remove envelope file from "<directory>" local batch directory
    And I remove envelope flag file from "<directory>" local batch directory
    #And I check if there are no undeleted calendar signals to proceed batch processing
    And I am changing ids in batch files for incrementing one in directory "<directory>"
    # Test
#    And I check & store CURRENTDAY date in NetReveal DB
#    And I set connection with 1 BATCH server
#    And I set SFTP Channel connection with connected REMOTE server
#    And I increment the latest endofday from Acquisition Progress page by one
#    And I change timestamp in "CUSTOMERS" file in "<directory>" local batch directory for endofday plus one
#    And I rename all files in "<directory>" local batch directory by adding incremented endofday
#    And I pack all files in "<directory>" local batch directory into Envelope Zip File
#    And I put test file from directory "<directory>" into a waiting folder
#    Then I assert that envelope_.zip.log file is created on waiting folder
    When I create flag test file in directory "<directory>"
#    And I put flag test file from directory "<directory>" into a waiting folder
#    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory              |
      | MBv9-1955_Transactions |

#  @Metro_AmlAuto_PreValidation_Batch_Transactions
#  Scenario: Check if batch data were load properly (check flags on Aquisition/Feedback directory)
#    When I check & store CURRENTDAY date in NetReveal DB
#    And I set connection with 1 BATCH server
#    And I set SFTP Channel connection with connected REMOTE server
#    Then I assert that file with name "envelope_success" and format "zip.flag" is present on Feedback Batch Directory
#    When I check if there are no undeleted calendar signals to proceed batch processing
#    Then I assert that file with name "acq_success" and format "flag" is present on Feedback Batch Directory
#    And I assert that file with name "cdd_success" and format "flag" is present on Feedback Batch Directory
#    And I assert that file with name "aml_success" and format "flag" is present on Feedback Batch Directory
#    But I assert that file with name "acq_bad" and format "zip" is not present on Feedback Batch Directory
#
#  @Metro_AmlAuto_PreValidation_Batch_Transactions
#  Scenario: Check if proper signals were started in Calendar signal table
#    When I check & store CURRENTDAY date in NetReveal DB
#    And I assert that calendar_signal with name "AMLDET_SmbdProcessing" has started for the currentday
#    And I assert that calendar_signal with name "SUSPICIOUS_ACTIVITY_AGS_READY" has started for the currentday
#    And I assert that calendar_signal with name "AMLIET_SmbdProcessing" has started for the currentday
#    And I assert that calendar_signal with name "AMLIET_AGS" has started for the currentday
#
#  @AMLAuto_Stage3
#  Scenario Outline: AML Manual - process ending validation
#    When I check & store CURRENTDAY date in NetReveal DB
#    Then I assert that AML Orch process with name "<processName>" for endofday has started
#    And I assert that AML Orch process with name "<processName>" for endofday has finished successfully
#
#    Examples:
#      | processName              |
#      | AMLMANIET_Processing     |
#      | AML_ProcessingAndTagging |
#      # ? - not sure about this, remove when unnecessary
#      | AML_Detection            |
#      | AMLIET_Processing        |

  @AMLAuto_Stage4
  Scenario Outline: Checking transactions
    When I store iteration number in batch file from directory "<directory>" in scenario data container
    Then I assert that there are at least one transaction in file "AmlAutoDs02a_<fileName>.csv"

    Examples:
      | fileName | directory              |
      | positive | MBv9-1955_Transactions |
      | negative | MBv9-1955_Transactions |

#  @AMLAuto_Stage4
#  Scenario Outline: Checking detections
#    Then I check AML detections amount with file "AmlAutoDs02a_<fileName>"
#
#    Examples:
#      | fileName     |
#      | positive.csv |
#      | negative.csv |
#
#  @AMLAuto_Stage5
#  Scenario: Checking if ready_to_output flag is set for all detections from last smbd run
#    Then I assert that ready_to_output flag is set to D or N for all records in last smdb run
#
#  @AMLAuto_Stage6
#  Scenario Outline: Checking alert generation - positive
#    Then I assert that alert is generated based on file "<fileName>" with positive cases
#
#    Examples:
#      | fileName                  |
#      | AmlAutoDs02a_positive.csv |

  @AMLAuto_Stage7
  Scenario Outline: Checking batch alerts generation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer from CUSTOMERS file in the directory "MBv9-1955_Temp_CustomersAndAccounts" in row <row> on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "Open AML Alerts" tab in Alerts tab on Customer Details Page
    And I wait here for: "5" seconds
    Then I assert that in Open AML Alerts Tab has at least one record on Customer Page
    And I logout

    Examples:
      | user  | row |
      | admin | 1   |