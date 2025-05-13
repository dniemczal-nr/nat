#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_AML
@Metro_AML
  # Grouping tickets
@MBv9-886
@MBv9-1144
@MBv9-1366
  # Regression AML tickets
@MBv9-932
@MBV9-1148
@MBv9-1371

Feature: Regression testing AML

  Background:
    Given I open NetReveal Environment

    # NOTE on DEV2: Before running a batch loading data, make sure that partition for transactions
    # are added. Otherwise it will be aquisition error.

  @MetroBaseRegression_AML_Action
    @MetroAML_Stage1
    @MetroBatchLoading_AML
    @MetroBatchLoading_AML_BaseRegression
  Scenario Outline: Loading AML test data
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
      | MBv9-932  |

  @MetroAML_Stage1
  Scenario: Check METRO_HRKEYWORDS table and insert rows if it's empty
    When I insert values into METRO_HRKEYWORDS table if it is empty

  # Scenario DS02a
  # Needs to be launched when batch data is loaded, otherwise it throws constraint violation error
  @MetroAML_Stage2
  Scenario: Check ACCOUNT_MONITORING_LIST table and insert row if it's empty
    When I insert value into ACCOUNT_MONITORING_LIST table if it is empty

  @MetroBaseRegression_AML_Action
    @MetroAML_Stage2
  Scenario Outline: Check if AML configuration is accessible
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I click on the Configuration in Production on AML Scenario Manager Page
    Then I assert that error message is not displayed on AML Scenario Manager Page
    And I see page with title: "Configuration"
    And I logout

    Examples:
      | user  |
      | admin |


  @MetroBaseRegression_AML_Action
    @MetroAML_Stage3
    @Metro_RunSmbd
  Scenario Outline: Run SMBD
    When I run smbd using database with start timestamp "<date> 00:00:00" and end timestamp "<date> 23:59:59" and processName "<processName>"

    Examples:
      | date       | processName   |
      | 2023-06-30 | AML_Profiling |
      | 2023-07-31 | AML_Profiling |
      | 2023-09-30 | AML_Profiling |
      | 2023-11-30 | AML_Profiling |
      | 2024-01-31 | AML_Profiling |
      | 2024-02-25 | AML_Profiling |
      | 2024-03-31 | AML_Profiling |
      | 2024-04-30 | AML_Profiling |
      | 2024-05-31 | AML_Profiling |
      | 2024-06-02 | AML_Profiling |
      | 2024-06-09 | AML_Profiling |
      | 2024-06-16 | AML_Profiling |
      | 2024-06-19 | AML_Profiling |
      | 2024-06-23 | AML_Profiling |
      | 2024-06-24 | AML_Profiling |
      | 2024-06-26 | AML_Profiling |
      | 2024-06-30 | AML_Profiling |
      | 2024-06-30 | AML_Detection |
      | 2024-06-30 | AML_Tagging   |


  @MetroBaseRegression_AML_Validation
  @MetroAML_Stage4
  Scenario: Validation of SMBD run
    Then I assert that smbd run without any errors

  @MetroBaseRegression_AML_Validation
  @MetroAML_Stage4
  Scenario: Verify if there is at least one SMBD Detection
    Then I assert that there is at least one SMBD detection