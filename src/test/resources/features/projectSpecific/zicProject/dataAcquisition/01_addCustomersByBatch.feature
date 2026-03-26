#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@NetRevealCustomersBatchAcquisition

Feature: Put data to be processed by BatchBridge Data Acquisition

  Background:
    Given I set connection with UI server using proper method according to environment
    And I set SFTP Channel connection with connected REMOTE server
    And I get and store Client Version from UI server
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    Given I get and store in Scenario Container all currently NetReveal Version Details

  Scenario Outline: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    Given I set connection with 1 BATCH server
    And I set SFTP Channel connection with just connected server
    When I get file "zic_orgunits_flags.txt" from SVN "CUSTOMERS" folder and put it locally in "SQL queries" test files
    And I run an sql script to change some flags for the purposes of batch processing
    Then I assert that zurich OrgUnit flags are properly changed in DB

    When I create test file "lastCustomersPutDate.txt" with content "1999-09-09 00:00" in CUSTOMERS test files directory
    And I create test file "subjectsIdsAlreadyEnteredByBatch.txt" with content "" in CUSTOMERS test files directory
    And I put file "subjectsIdsAlreadyEnteredByBatch.txt" from "CUSTOMERS" local test files to SVN automationTestsWorkspace folder if it does not exist there
    And I put file "lastCustomersPutDate.txt" from "CUSTOMERS" local test files to SVN automationTestsWorkspace folder if it does not exist there
    And I get file "subjectsIdsAlreadyEnteredByBatch.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I find and store the date of the last QA build
    And I get and store as list rows of "subjectsIdsAlreadyEnteredByBatch.txt" file from local "CUSTOMERS" test files directory
    And I check if any alerts associated with remembered CustomersIds list still exist in DB
    And I clear file that stores CustomersIDs already entered by batch, if it is just after new QA build and old alerts do not exist in DB
    And I delete all CUSTOMERS files from SVN automationTestsWorkspace folder

    And I read and store date from endofday file from BATCH server for orgUnit code: "ARG"
    And I get file "CUSTOMERS_ARG_YYYYMMDD.txt" from SVN CUSTOMERS directory and put it locally
    And I copy file "CUSTOMERS_ARG_YYYYMMDD.txt" with EntityType CUSTOMER, name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I put file "lastCustomersPutDate.txt" from "CUSTOMERS" local test files to SVN automationTestsWorkspace folder
    And I save used SubjectIds from remembered CUSTOMERS file to remember them until next QA environment cleaning rebuild
    And I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder
    And I remove new created EntityType CUSTOMER test file

    And I read and store date from endofday file from BATCH server for orgUnit code: "CAN"
    And I get file "CUSTOMERS_CAN_YYYYMMDD.txt" from SVN CUSTOMERS directory and put it locally
    And I copy file "CUSTOMERS_CAN_YYYYMMDD.txt" with EntityType CUSTOMER, name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I put file "lastCustomersPutDate.txt" from "CUSTOMERS" local test files to SVN automationTestsWorkspace folder
    And I save used SubjectIds from remembered CUSTOMERS file to remember them until next QA environment cleaning rebuild
    And I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder
    And I remove new created EntityType CUSTOMER test file

    And I disconnect from remote server
    Given I set connection with 2 BATCH server
    And I set SFTP Channel connection with just connected server

    When I read and store date from endofday file from BATCH server for orgUnit code: "ITA"
    And I get file "CUSTOMERS_ITA_YYYYMMDD.txt" from SVN CUSTOMERS directory and put it locally
    And I copy file "CUSTOMERS_ITA_YYYYMMDD.txt" with EntityType CUSTOMER, name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I put file "lastCustomersPutDate.txt" from "CUSTOMERS" local test files to SVN automationTestsWorkspace folder
    And I save used SubjectIds from remembered CUSTOMERS file to remember them until next QA environment cleaning rebuild
    And I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder
    And I remove new created EntityType CUSTOMER test file

    And I read and store date from endofday file from BATCH server for orgUnit code: "USA"
    And I get file "CUSTOMERS_USA_YYYYMMDD.txt" from SVN CUSTOMERS directory and put it locally
    And I copy file "CUSTOMERS_USA_YYYYMMDD.txt" with EntityType CUSTOMER, name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I put file "lastCustomersPutDate.txt" from "CUSTOMERS" local test files to SVN automationTestsWorkspace folder
    And I save used SubjectIds from remembered CUSTOMERS file to remember them until next QA environment cleaning rebuild
    And I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder
    And I remove new created EntityType CUSTOMER test file

    And I read and store date from endofday file from BATCH server for orgUnit code: "LUX"
    And I get file "CUSTOMERS_LUX_YYYYMMDD.txt" from SVN CUSTOMERS directory and put it locally
    And I copy file "CUSTOMERS_LUX_YYYYMMDD.txt" with EntityType CUSTOMER, name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I put file "lastCustomersPutDate.txt" from "CUSTOMERS" local test files to SVN automationTestsWorkspace folder
    And I save used SubjectIds from remembered CUSTOMERS file to remember them until next QA environment cleaning rebuild
    And I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder
    And I remove new created EntityType CUSTOMER test file

    And I put file "subjectsIdsAlreadyEnteredByBatch.txt" from "CUSTOMERS" local test files to SVN automationTestsWorkspace folder
    And I disconnect from remote server

    Examples:
      | user  |
      | admin |