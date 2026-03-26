#mvn clean verify -Dcucumber.filter.tags=@DS01_SBD -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspAmlTestsPrereq80023
@02_smbdFileProcessing

Feature: 02 SMBD files processing

  Background:
    Given I set connection with SMBD server
    And I open NetReveal Environment
    And I set SFTP Channel connection with SMBD server

  Scenario Outline: I put all of the transaction files and CRR needed for processing into the transactions directory
    When I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" SMBD directory


    Examples:
      | filename                           | filepath                                     | orgunit |
      | CUSTOMER_ACCOUNT_LINK_20191130.txt | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20191130.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20191130.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20191231.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20191231.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200229.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200229.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200331.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200331.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200428.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200428.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200430.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200430.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200524.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200524.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200525.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200525.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200531.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200531.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200601.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200601.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200602.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200602.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200603.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200603.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200604.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200604.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200606.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200606.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200607.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200607.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200608.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200608.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200614.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200614.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200621.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200621.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200625.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200625.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200628.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200628.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200630.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200630.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200701.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200701.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200702.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200702.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200705.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200705.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200712.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200712.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200719.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200719.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200726.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200726.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200730.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200730.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200731.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200731.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200802.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200802.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200809.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200809.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200816.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200816.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200823.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200823.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200830.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200830.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200831.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200831.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20200930.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20200930.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20201031.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20201031.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | CUSTOMERS_DATA_20201130.txt        | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
      | TRANSACTIONS_20201130.txt          | ./testFiles/isp/aml/TRANSACTIONS/DS01/80023/ | 80023   |
