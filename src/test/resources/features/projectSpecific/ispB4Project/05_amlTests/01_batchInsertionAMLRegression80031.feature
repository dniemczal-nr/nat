#mvn clean verify -Dcucumber.filter.tags=@DS01_BB -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspAmlTestsPrereq80031
@01_batchInsertionAMLRegression80031

Feature: 01 Processing batch files for AML regression set

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I increment endofday by one for orgUnit code: "<orgunit>"
    And I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filename                           | filepath                        | orgunit |
      | CUSTOMERS_YYYYMMDD.txt             | ./testFiles/isp/aml/DS01/80031/ | 80031   |
      | ACCOUNTS_YYYYMMDD.txt              | ./testFiles/isp/aml/DS01/80031/ | 80031   |
      | CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt | ./testFiles/isp/aml/DS01/80031/ | 80031   |
      | TRANSACTIONS_YYYYMMDD.txt          | ./testFiles/isp/aml/DS01/80031/ | 80031   |
      | COUNTRY_ORG_YYYYMMDD.txt           | ./testFiles/isp/aml/DS01/80031/ | 80031   |
      | TRANSACTION_TYPE_YYYYMMDD.txt      | ./testFiles/isp/aml/DS01/80031/ | 80031   |
