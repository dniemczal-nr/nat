#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@ManualBatchAcquisitionAib

Feature: Put data to be processed by BatchBridge Data Acquisition

  Scenario Outline: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    Given I set connection with 1 BATCH server using proper method according to environment
    And I set SFTP Channel connection with connected REMOTE server

    And I get file "CUSTOMERS_11111111.txt" from SVN "Batch Acquisition" folder and put it locally in "CUSTOMERS" test files
    And I replace "" with "|" in file "CUSTOMERS_11111111.txt" from local "CUSTOMERS" test files directory
    And I remember string value as "CUSTOMERS_11111111.txt" with key "newTestFileName"
    And I change SubjectIds values in remembered CUSTOMERS file
    And I replace "|" with "" in file "CUSTOMERS_11111111.txt" from local "CUSTOMERS" test files directory
    And I put file "CUSTOMERS_11111111.txt" from "CUSTOMERS" local test files to SVN "Batch Acquisition" folder replacing it if exists

    And I check last date of "WLM Full" process in CALENDAR_SIGNAL table NetReveal DB & store it
    And I check ENDOFDAY date in NetReveal DB & store it
    And I check CURRENTDAY date in NetReveal DB & store it
    #And I change endofday value to stored CURRENTDAY value, increment it by 2 days and store
    And I change endofday value based on the stored ENDOFDAY, CURRENTDAY and date from CALENDAR_SIGNAL and store it
    And I copy file "CUSTOMERS_11111111.txt" with EntityType CUSTOMER, name it using stored endofday date and remember it
#    And I copy file "ACCOUNTS_20160201.txt" with EntityType ACCOUNT, name it using stored endofday date and remember it
#    And I copy file "CUSTOMER_ACCOUNT_LINK_20160201.txt" with EntityType CUSTOMER_ACCOUNT_LINK, name it using stored endofday date and remember it
#    And I copy file "TRANSACTIONS_20160201.txt" with EntityType TRANSACTION, name it using stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder

    And I put new date in endofday file on BATCH server

    And I wait 600 seconds for remembered EntityType CUSTOMER test file in Acquisition Done folder
#    And I wait 600 seconds for remembered EntityType ACCOUNT test file in Acquisition Done folder
#    And I wait 600 seconds for remembered EntityType CUSTOMER_ACCOUNT_LINK test file in Acquisition Done folder
#    And I wait 600 seconds for remembered EntityType TRANSACTION test file in Acquisition Done folder


    And I disconnect from REMOTE server

    Examples:
      | user  |
      | admin |