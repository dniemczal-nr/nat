#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CheckBatchAcquisitionAib

Feature: Check if initial CAT files Batch Acquisition was done after last NetReveal environment built to decide if run the acquisition

  Background:
    Given I set connection with UI server using proper method according to environment
    And I set SFTP Channel connection with connected REMOTE server
    And I get and store Client Version from UI server
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    Given I get and store in Scenario Container all currently NetReveal Version Details

  Scenario Outline: Check if initial CAT files Batch Acquisition was done after last NetReveal environment built to decide if run the acquisition
    When I delete file "initialCATBatchAcquisitionDONE.txt" from "Temporary data" test files directory
    And I delete file "initialCATBatchAcquisitionUNDONE.txt" from "Temporary data" test files directory
    When I find and store the date of the last QA build
    And I get file "lastCustomersPutDate.txt" from SVN "Batch Acquisition" folder and put it locally in "CUSTOMERS" test files
    And I get file "lastAccountsPutDate.txt" from SVN "Batch Acquisition" folder and put it locally in "ACCOUNTS" test files
    And I get file "lastTransactionPutDate.txt" from SVN "Batch Acquisition" folder and put it locally in "TRANSACTIONS" test files
    And I get file "lastCustomerAccountLinksPutDate.txt" from SVN "Batch Acquisition" folder and put it locally in "CUSTOMER_ACCOUNT_LINKS" test files
    Then I check if the initial CUSTOMER Batch Acquisition with date saved in "lastCustomersPutDate.txt" has already been done after the last QA build
    Then I check if the initial ACCOUNT Batch Acquisition with date saved in "lastAccountsPutDate.txt" has already been done after the last QA build
    Then I check if the initial TRANSACTION Batch Acquisition with date saved in "lastTransactionPutDate.txt" has already been done after the last QA build
    Then I check if the initial CUSTOMER_ACCOUNT_LINK Batch Acquisition with date saved in "lastCustomerAccountLinksPutDate.txt" has already been done after the last QA build
    When I create flag file "initialCATBatchAcquisitionDONE.txt" with content "CURRENT DB TIME" in "Temporary data" test files directory if scenarioDataContainer value "acquisitionDone" is "true"
    And I create flag file "initialCATBatchAcquisitionUNDONE.txt" with content "CURRENT DB TIME" in "Temporary data" test files directory if scenarioDataContainer value "acquisitionDone" is "false"

    Examples:
      | customersFileName      |
      | CUSTOMERS_20160201.txt |