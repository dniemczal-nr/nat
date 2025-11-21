#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_PostAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Metro_PostAction

Feature: Post regression actions

  # DB steps commented until connection with Adminervo prepared

#  Scenario Outline: Checking if param value for AML is equal with endofday
#    Then I assert that param value from batch process with name "<process>" is equal to endofday
#
#    Examples:
#      | process                       |
#      | AML Batch Processing Response |
#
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
