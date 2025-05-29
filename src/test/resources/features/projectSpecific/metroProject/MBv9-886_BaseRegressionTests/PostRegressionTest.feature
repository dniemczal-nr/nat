#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_PostAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Metro_PostAction

Feature: Post regression actions


  Scenario Outline: Checking if param value for AML is equal with endofday
    Then I assert that param value from batch process with name "<process>" is equal to endofday

    Examples:
      | process                       |
      | AML Batch Processing Response |

  Scenario: Checking calendar signals
    Then I check if there are no undeleted calendar signals to proceed batch processing
