#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromRtMessage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealAlertFromBatchwatch

Feature: Check if Batchwatch alerts were generated as expected

  Scenario Outline: A test to check if batchwatch CUSTOMERS "<file>" are properly processed to generate alerts
    When I get file "<file>" from SVN "Batchwatch CUSTOMERS" folder and put it locally in "Batchwatch CUSTOMERS" test files
    And I get and store Batchwatch CUSTOMERS data from file "<file>"
    And I get file "lastBatchwatchCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "Batchwatch CUSTOMERS" test files
    And I get from DB and store alerts that have just been generated from stored batchwatch CUSTOMERS file data

    And I verify data in DB for generated Batchwatch alerts and store results
    And I save stored alerts in csv file with "deltaVsFullAlertsFromBatchwatch" name for historical purposes, arrange its columns and remember as "batchwatchAlertsFile"
    And I create new directory with "batchwatchAlertsHistory" as name in SVN "Automation Tests Workspace" folder
    And I create new directory with current Jenkins Build Info as name in SVN "Batchwatch Alerts History" folder
    And I put file "remembered:batchwatchAlertsFile" from "Batch Alerts History" local test files to SVN "inJenkinsBuildFolder:Batchwatch Alerts History" folder
    
    Then I assert that data for generated Batchwatch alerts from stored file data is correct in DB

    Examples:
      | file                     |
      | BATCHWATCH_DETECTION.txt |