#mvn clean verify -Dcucumber.filter.tags="@NetRevealCustomerAccountTransactionBatchAcquisition" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Author: Bartosz Galazka (Poznan Office) - steps needs to be taken from branch where were implemented
@Background
@NetReveal

@NetRevealSanity
@NetRevealCustomerAccountTransactionBatchAcquisition

Feature: Put CUSTOMERS ACCOUNTS and TRANSACTION files to be processed by BatchBridge Data Acquisition

  Scenario Outline: Put CUSTOMERS ACCOUNTS and TRANSACTION files to be processed by BatchBridge Data Acquisition
    Given I set connection with 1 BATCH server
    And I set SFTP Channel connection with BATCH server
    And I assert that file "TRANSACTIONS_YYYYMMDD.txt" with EntityType TRANSACTION has as many not empty rows as file "ACCOUNTS_YYYYMMDD.txt" with EntityType ACCOUNT
    And I assert that file "ACCOUNTS_YYYYMMDD.txt" with EntityType ACCOUNT has as many not empty rows as file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" with EntityType CUSTOMER_ACCOUNT_LINK
    And I assert that file "ACCOUNTS_YYYYMMDD.txt" with EntityType ACCOUNT has as many not empty rows as file "CUSTOMERS_YYYYMMDD.txt" with EntityType CUSTOMER

    When I get and store START_DATE of last AML detection entry from amlorch_job_run DB table
    And I set remembered date to "startDate"
    And I set date to 'remembered date + 1 days' in endofday file on BATCH server and remember new ENDOFDAY
    And I check & store CURRENTDAY date in NetReveal DB
    And I update CURRENTDAY value in calendar_state DB table if the date is earlier than ENDOFDAY date
    And I create as many random CUSTOMER IDs as rows in TRANSACTION file "TRANSACTIONS_YYYYMMDD.txt" and store them as list with name "newCustomerIdsList"
    And I create as many random ACCOUNT IDs as rows in TRANSACTION file "TRANSACTIONS_YYYYMMDD.txt" and store them as list with name "newAccountIdsList"
    And I create as many random TRANSACTION IDs as rows in TRANSACTION file "TRANSACTIONS_YYYYMMDD.txt" and store them as list with name "newTransactionIdsList"
    And I copy file "CUSTOMERS_YYYYMMDD.txt" with EntityType CUSTOMER, name it using stored endofday date and remember it
    And I copy file "ACCOUNTS_YYYYMMDD.txt" with EntityType ACCOUNT, name it using stored endofday date and remember it
    And I copy file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" with EntityType CUSTOMER_ACCOUNT_LINK, name it using stored endofday date and remember it
    And I copy file "TRANSACTIONS_YYYYMMDD.txt" with EntityType TRANSACTION, name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered EntityType TRANSACTION file
    
    And I set remembered list to "newCustomerIdsList"
    And I change all "CustomerSourceUniqueId" column values to those in remembered list in remembered EntityType CUSTOMER file
    And I change all "CustomerSourceRefId" column values to those in remembered list in remembered EntityType CUSTOMER file
    And I change all "CustomerSourceRefId" column values adding prefix "REF-" to them in remembered EntityType CUSTOMER file
    And I change all "CustomerSourceUniqueId" column values to those in remembered list in remembered EntityType CUSTOMER_ACCOUNT_LINK file
    And I change all "CustomerSourceUniqueId" column values to those in remembered list in remembered EntityType TRANSACTION file
    And I change all "PrimaryCustSrceRefId" column values to those in remembered list in remembered EntityType TRANSACTION file
    And I change all "PrimaryCustSrceRefId" column values adding prefix "REF-" to them in remembered EntityType TRANSACTION file
    And I change all "CustomerSourceUniqueId" column values to those in remembered list in remembered EntityType ACCOUNT file

    And I set remembered list to "newAccountIdsList"
    And I change all "AccountSourceUniqueId" column values to those in remembered list in remembered EntityType ACCOUNT file
    And I change all "AccountSourceRefId" column values to those in remembered list in remembered EntityType ACCOUNT file
    And I change all "AccountSourceRefId" column values adding prefix "REF-" to them in remembered EntityType ACCOUNT file
    And I change all "AccountSourceUniqueId" column values to those in remembered list in remembered EntityType CUSTOMER_ACCOUNT_LINK file
    And I change all "AccountSourceUniqueId" column values to those in remembered list in remembered EntityType TRANSACTION file
    And I change all "AccountSourceRefId" column values to those in remembered list in remembered EntityType TRANSACTION file
    And I change all "AccountSourceRefId" column values adding prefix "REF-" to them in remembered EntityType TRANSACTION file

    And I set remembered list to "newTransactionIdsList"
    And I change all "SourceTxnUniqueId" column values to those in remembered list in remembered EntityType TRANSACTION file
    And I change all "SourceTxnNum" column values to those in remembered list in remembered EntityType TRANSACTION file
    And I change all "SourceTxnNum" column values adding prefix "NUM-" to them in remembered EntityType TRANSACTION file

    And I add "_OLD" suffix to EntityType CUSTOMER file with remembered name in Done folder if exists
    And I add "_OLD" suffix to EntityType ACCOUNT file with remembered name in Done folder if exists
    And I add "_OLD" suffix to EntityType CUSTOMER_ACCOUNT_LINK file with remembered name in Done folder if exists
    And I add "_OLD" suffix to EntityType TRANSACTION file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I put remembered test file with ACCOUNT Entity Type into waiting folder if it does not exist in Done folder
    And I put remembered test file with CUSTOMER_ACCOUNT_LINK Entity Type into waiting folder if it does not exist in Done folder
    And I put remembered test file with TRANSACTION Entity Type into waiting folder if it does not exist in Done folder

    And I disconnect from BATCH server

    Examples:
      | user  |
      | admin |