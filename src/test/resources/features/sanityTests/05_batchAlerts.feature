#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Author: Bartosz Galazka (Poznan Office)

@NetReveal
@NetRevealSanity
@NetRevealAlertFromBatch

Feature: Check if Batch alerts were generated as expected

  @NetRevealAlertFromBatch_DbCheck
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB using GenAI
    And I store CUSTOMERS file name: "CUSTOMERS_20160107.txt"
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    And I verify WLM alerts data in DB against expected results using GenAI
    And I save stored alerts in csv file with "deltaVsFullAlertsFromBatch" name, put it locally in "Batch Alerts History" test files and remember as "batchAlertsFile"

    Examples:
      | orgUnit |
      | TEST    |