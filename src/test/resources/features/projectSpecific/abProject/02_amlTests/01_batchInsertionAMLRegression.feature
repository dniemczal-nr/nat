#mvn clean verify -Dcucumber.filter.tags=@DS01_BB -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.alexbankfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AlexBankAmlTestsPrereq
@01_batchInsertionAMLRegressionAB

Feature: 01 Processing batch files for AML regression set

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    And I insert file "<filename>" from "<filepath>" with correct end of day into directory

    Examples:
      | filename                           | filepath                                |
      | CUSTOMERS_YYYYMMDD.txt             | ./testFiles/alexbank/aml/scenarios/GRO/ |
      | ACCOUNTS_YYYYMMDD.txt              | ./testFiles/alexbank/aml/scenarios/GRO/ |
      | CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt | ./testFiles/alexbank/aml/scenarios/GRO/ |
      | TRANSACTIONS_YYYYMMDD.txt          | ./testFiles/alexbank/aml/scenarios/GRO/ |
      | COUNTRY_ORG_YYYYMMDD.txt           | ./testFiles/alexbank/aml/scenarios/GRO/ |
      | TRANSACTION_TYPE_YYYYMMDD.txt      | ./testFiles/alexbank/aml/scenarios/GRO/ |
