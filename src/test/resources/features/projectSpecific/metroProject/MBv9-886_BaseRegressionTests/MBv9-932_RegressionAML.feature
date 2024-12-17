#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_AML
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

  @Metro_Background
    @Metro_CleaningBatchLocalDirectory
    @MetroBaseRegression_AML_Action
  Scenario Outline: Cleaning local batch directory
    When I rename all files in "<directory>" local batch directory by removing incremented endofday
    And I remove envelope file from "<directory>" local batch directory
    And I remove envelope flag file from "<directory>" local batch directory

    Examples:
      | directory |
      | MBv9-932  |

  @MetroBaseRegression_AML_Action
  Scenario Outline: Batch Rescore
    When I check if there are no undeleted calendar signals to proceed batch processing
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

  @MetroBaseRegression_AML_Action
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
      | 2024-06-30 | AML_Profiling |
      | 2024-06-30 | AML_Detection |
      | 2024-06-30 | AML_Tagging   |

  @MetroBaseRegression_AML_Validation
  Scenario: Verify if there is at least one SMBD Detection
    Then I assert that there is at least one SMBD detection