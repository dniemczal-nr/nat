#mvn clean verify -Dcucumber.filter.tags=" @IspAmlCat" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspAml
@IspBackground
@IspAmlCat

Feature: 01 Processing CAT data for SMBD

  Background:
    Given I increment endofday by one for orgUnit code: "80026"
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    When I read and store date from endofday file from BATCH server for orgUnit code: "80026"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory


    Examples:
      | filename                           | filepath                                                         | orgunit |
      | CUSTOMERS_YYYYMMDD.txt             | ./testFiles/watchlist/testDataAcquisition/CUSTOMERS/ISPB4/BATCH/ | 80026   |
      | ACCOUNTS_YYYYMMDD.txt              | ./testFiles/watchlist/testDataAcquisition/CUSTOMERS/ISPB4/BATCH/ | 80026   |
      | CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt | ./testFiles/watchlist/testDataAcquisition/CUSTOMERS/ISPB4/BATCH/ | 80026   |
      | TRANSACTIONS_YYYYMMDD.txt          | ./testFiles/watchlist/testDataAcquisition/CUSTOMERS/ISPB4/BATCH/ | 80026   |
