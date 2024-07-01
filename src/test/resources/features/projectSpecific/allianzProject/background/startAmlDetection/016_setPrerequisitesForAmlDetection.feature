#mvn clean verify -Dcucumber.filter.tags="@NetRevealCustomerAccountTransactionBatchAcquisition" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_Background
@Allianz_SetPrerequisitesForAmlDetection

Feature: Check if SMBD detection process started for current ENDOFDAY date

  Scenario: Check if SMBD detection process started for current ENDOFDAY date
    Given I set connection with SMBD server
    And I set SFTP Channel connection with just connected server
    When I put file "" from "" local test files into "" remote server folder

    And I disconnect from remote server