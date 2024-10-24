#mvn clean verify -Dcucumber.filter.tags="@NetRevealCustomerAccountTransactionBatchAcquisition" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@NetRevealSmbdDetectionVerification

Feature: Check if SMBD detection process started for current ENDOFDAY date

  Scenario: Check if SMBD detection process started for current ENDOFDAY date
    Given I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    When I read and store date from endofday file from BATCH server for orgUnit code: "SMBD"
#    Then I check if there exists new AML detection process for current ENDOFDAY in amlorch_job_run DB table
    And I disconnect from REMOTE server