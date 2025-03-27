#mvn clean verify -Dcucumber.filter.tags="@Metro_Detection_AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Metro_Detection_AML
@Metro_AML
@MBV9-1640

Feature: Test for AML detection

  # Remark for creating of test data: customers id have to consist of number of scenario and number of testing variant
  # i.e. SS001_P1, DS01a_N2 etc. 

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


  Scenario Outline: Checking generation of alerts for detection
    Then I assert that alert is generated based on file "AmlDetection_<fileName>.csv"

    Examples:
      | fileName |
      | positive |
      | negative |

  Scenario: Checking if alert were generated with correct texts
    Then I assert that aml alerts have correct alert text
