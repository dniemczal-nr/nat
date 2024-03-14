#mvn clean verify -Dcucumber.filter.tags=@DS01_SBD -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspAmlTests
@DS01_FULL
@DS01_SMBD

Feature: 02 Testing scenario DS01 - SMBD processing

  Background:
    Given I set connection with SMBD server
    And I open NetReveal Environment
    And I set SFTP Channel connection with SMBD server

  Scenario Outline: I put all of the transaction files and CRR needed for processing into the transactions directory
    When I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" SMBD directory


    Examples:
      | filename                         | filepath                                     | orgunit |
      | CUSTOMERS_RISK_DATA_20200531.txt | ./testFiles/isp/aml/TRANSACTIONS/DS01/80026/ | 80026   |
      | TRANSACTIONS_20200531.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80026/ | 80026   |