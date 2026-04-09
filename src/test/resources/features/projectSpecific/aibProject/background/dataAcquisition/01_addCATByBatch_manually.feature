#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@BatchAcquisitionAibManual

Feature: Data Acquisition - 02 - Put CAT files to be processed by BatchBridge Data Acquisition

  Scenario Outline: Put CAT files to be processed by BatchBridge Data Acquisition
    Given I set connection with UI server using proper method according to environment
    And I set SFTP Channel connection with connected REMOTE server
    And I get and store Client Version from UI server
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    Given I get and store in Scenario Container all currently NetReveal Version Details
    And I set connection with 1 BATCH server using proper method according to environment
    And I set SFTP Channel connection with connected REMOTE server

#    And I put file "CUSTOMERS_20160423.txt" from "CUSTOMERS" local test files to SVN "Batch Acquisition" folder if it does not exist there
#    And I put file "ACCOUNTS_20160423.txt" from "ACCOUNTS" local test files to SVN "Batch Acquisition" folder if it does not exist there
#    And I put file "CUSTOMER_ACCOUNT_LINK_20160423.txt" from "CUSTOMER_ACCOUNT_LINKS" local test files to SVN "Batch Acquisition" folder if it does not exist there
#    And I put file "TRANSACTIONS_20160423.txt" from "TRANSACTIONS" local test files to SVN "Batch Acquisition" folder if it does not exist there

    When I get file "CUSTOMERS_20160423.txt" from SVN "Batch Acquisition" folder and put it locally in "CUSTOMERS" test files
    And I get file "ACCOUNTS_20160423.txt" from SVN "Batch Acquisition" folder and put it locally in "ACCOUNTS" test files
    And I get file "CUSTOMER_ACCOUNT_LINK_20160423.txt" from SVN "Batch Acquisition" folder and put it locally in "CUSTOMER_ACCOUNT_LINKS" test files
    And I get file "TRANSACTIONS_20160423.txt" from SVN "Batch Acquisition" folder and put it locally in "TRANSACTIONS" test files
    And I check last date of "WLM Full" process in CALENDAR_SIGNAL table NetReveal DB & store it
    And I check ENDOFDAY date in NetReveal DB & store it
    And I check CURRENTDAY date in NetReveal DB & store it
    And I change endofday value based on the stored ENDOFDAY, CURRENTDAY and date from CALENDAR_SIGNAL and store it

    And I replace "20160423" with proper endofday in file "CUSTOMERS_20160423.txt" from local "CUSTOMERS" test files directory
    And I replace "20160423" with proper endofday in file "TRANSACTIONS_20160423.txt" from local "TRANSACTIONS" test files directory

    And I copy file "CUSTOMERS_20160423.txt" with EntityType CUSTOMER, name it using stored endofday date and remember it
    And I copy file "ACCOUNTS_20160423.txt" with EntityType ACCOUNT, name it using stored endofday date and remember it
    And I copy file "CUSTOMER_ACCOUNT_LINK_20160423.txt" with EntityType CUSTOMER_ACCOUNT_LINK, name it using stored endofday date and remember it
    And I copy file "TRANSACTIONS_20160423.txt" with EntityType TRANSACTION, name it using stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
#    And I store current UTC datetime in file "lastCustomersPutDate.txt" in "CUSTOMERS" test files directory
    And I put remembered test file with ACCOUNT Entity Type into waiting folder if it does not exist in Done folder
#    And I store current UTC datetime in file "lastAccountsPutDate.txt" in "ACCOUNTS" test files directory
    And I put remembered test file with CUSTOMER_ACCOUNT_LINK Entity Type into waiting folder if it does not exist in Done folder
#    And I store current UTC datetime in file "lastCustomerAccountLinksPutDate.txt" in "CUSTOMER_ACCOUNT_LINKS" test files directory
    And I put remembered test file with TRANSACTION Entity Type into waiting folder if it does not exist in Done folder
#    And I store current UTC datetime in file "lastTransactionPutDate.txt" in "TRANSACTIONS" test files directory

    And I put new date in endofday file on BATCH server

    And I wait 1500 seconds for remembered EntityType CUSTOMER test file in Acquisition Done folder
    And I wait 1500 seconds for remembered EntityType ACCOUNT test file in Acquisition Done folder
    And I wait 1500 seconds for remembered EntityType CUSTOMER_ACCOUNT_LINK test file in Acquisition Done folder
    And I wait 1500 seconds for remembered EntityType TRANSACTION test file in Acquisition Done folder
    #remove files if were not processed after assumed time
    And I remove remembered test file with TRANSACTION Entity Type from Waiting folder
    And I remove remembered test file with CUSTOMER_ACCOUNT_LINK Entity Type from Waiting folder
    And I remove remembered test file with ACCOUNT Entity Type from Waiting folder
    And I remove remembered test file with CUSTOMER Entity Type from Waiting folder

#    And If batch acquisition failed set file "lastCustomersPutDate.txt" with content "1999-09-09 00:00" in "CUSTOMERS" test files directory
#    And If batch acquisition failed set file "lastAccountsPutDate.txt" with content "1999-09-09 00:00" in "ACCOUNTS" test files directory
#    And If batch acquisition failed set file "lastCustomerAccountLinksPutDate.txt" with content "1999-09-09 00:00" in "CUSTOMER_ACCOUNT_LINKS" test files directory
#    And If batch acquisition failed set file "lastTransactionPutDate.txt" with content "1999-09-09 00:00" in "TRANSACTIONS" test files directory
#
#    And I put file "lastCustomersPutDate.txt" from "CUSTOMERS" local test files to SVN "Batch Acquisition" folder replacing it if exists
#    And I put file "lastAccountsPutDate.txt" from "ACCOUNTS" local test files to SVN "Batch Acquisition" folder replacing it if exists
#    And I put file "lastCustomerAccountLinksPutDate.txt" from "CUSTOMER_ACCOUNT_LINKS" local test files to SVN "Batch Acquisition" folder replacing it if exists
#    And I put file "lastTransactionPutDate.txt" from "TRANSACTIONS" local test files to SVN "Batch Acquisition" folder replacing it if exists

    And I disconnect from REMOTE server
    And I delete file "initialCATBatchAcquisitionDONE.txt" from "Temporary data" test files directory
    And I delete file "initialCATBatchAcquisitionUNDONE.txt" from "Temporary data" test files directory

    Then I assert that the CAT files batch acquisition process worked successfully

    Examples:
      | user  |
      | admin |