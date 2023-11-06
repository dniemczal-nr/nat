#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromRtMessage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealAlertFromBatchwatch

Feature: Check if Batchwatch alerts were generated as expected

  Scenario Outline: A test to check if batchwatch CUSTOMERS "<file>" are properly processed to generate alerts
    When I get file "<file>" from SVN "Batchwatch CUSTOMERS" folder and put it locally in "Batchwatch CUSTOMERS" test files
    And I get and store Batchwatch CUSTOMERS data from file "<file>"
    And I get file "lastBatchwatchCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "Batchwatch CUSTOMERS" test files
    And I get from DB and store list of alerts that have just been generated from stored batchwatch CUSTOMERS file data
    Then I assert that data for generated Batchwatch alerts from stored file data is correct in DB

    Examples:
      | file                     |
      | BATCHWATCH_DETECTION.txt |
