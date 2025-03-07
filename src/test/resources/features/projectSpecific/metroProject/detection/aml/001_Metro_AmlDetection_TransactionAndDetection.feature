#mvn clean verify -Dcucumber.filter.tags="@Metro_Detection_AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Metro_Detection_AML
@Metro_AML
@MBV9-1640

Feature: Test for AML detection

  # To Do:
  # -SS001 N3-N8 - write test step to verify detection using OOTB data

  @AmlDetectionPrerequirements
  Scenario: Set ready_to_output flag to W for last smbd detection
    When I change ready_to_output flag to W for last smbd run

  Scenario Outline: Checking transactions
    Then I assert that there are at least one transaction in file "AmlDetection_<fileName>.csv"

    Examples:
      | fileName |
      | positive |
      | negative |

  Scenario Outline: Checking detections
    Then I check AML detections amount with file "AmlDetection_<fileName>.csv"

    Examples:
      | fileName |
      | positive |
      | negative |

  Scenario: Checking if ready_to_output flag is set for all detections from last smbd run
    Then I assert that ready_to_output flag is set to D for all records in last smdb run

  Scenario Outline: Checking detections
      Then I assert that alert is generated based on file "AmlDetection_<fileName>.csv"

    Examples:
      | fileName |
      | positive |
      | negative |