#mvn clean verify -Dcucumber.filter.tags="@IspAmlTxn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspAml
@IspBackground
@IspAmlTxn
@IspSanityHeadless
@0002

Feature: 02 Inserting transactions into SMBD

  Background:
    Given I set connection with SMBD server
    And I open NetReveal Environment
    And I set SFTP Channel connection with SMBD server

  Scenario Outline: I put all of the transaction files needed for processing into the transactions directory
    When I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" SMBD directory


    Examples:
      | filename                         | filepath                                      | orgunit |
      | TRANSACTIONS_20210131.txt        | ./testFiles/isp/aml/TRANSACTIONS/80026sanity/ | 80026   |
      | TRANSACTIONS_20210207.txt        | ./testFiles/isp/aml/TRANSACTIONS/80026sanity/ | 80026   |
      | CUSTOMERS_RISK_DATA_20210131.txt | ./testFiles/isp/aml/TRANSACTIONS/80026sanity/ | 80026   |
      | CUSTOMERS_RISK_DATA_20210207.txt | ./testFiles/isp/aml/TRANSACTIONS/80026sanity/ | 80026   |