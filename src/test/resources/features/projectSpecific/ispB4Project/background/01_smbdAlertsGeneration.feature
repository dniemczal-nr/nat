#mvn clean verify -Dcucumber.filter.tags=" @01_RescoreCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspAml
@IspBackground
@01_smbdAlerts

Feature: Watchlist Manager Standard List Rebuild indexes

  Background:
    Given I increment endofday by one for orgUnit code: "80026"
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I set connection with SMBD server
    And I set SFTP Channel connection with SMBD server

Scenario:
