#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@NetRevealCustomersBatchAcquisition

Feature: Put data to be processed by BatchBridge Data Acquisition

  Scenario Outline: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    Given I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    When I get file "<sqlThatSetsFlags>" from SVN "CUSTOMERS" folder and put it locally in "SQL queries" test files
    And I run an sql script to change some flags for the purposes of screening process
    And I get file "filespec_CUSTOMERS.xml" from "Filespecs path 1" REMOTE server directory and save it in local "CUSTOMERS" test files directory
    Then I assert that zurich OrgUnit flags are properly changed in DB

    When I create test file "<lastPutDateFile>" with content "1999-09-09 00:00" in "CUSTOMERS" test files directory
    And I create test file "<subjectIdPutHistoryFile>" with content "" in "CUSTOMERS" test files directory
    And I put file "<subjectIdPutHistoryFile>" from "CUSTOMERS" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there
    And I put file "<lastPutDateFile>" from "CUSTOMERS" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there
    And I get file "<subjectIdPutHistoryFile>" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get file "<lastPutDateFile>" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get and store the date of the last QA build from the DB
    And I get and store as list rows of "<subjectIdPutHistoryFile>" file from local "CUSTOMERS" test files directory
    And I check if any alerts associated with remembered CustomersIds list still exist in DB
    And I clear file that stores CustomersIDs already entered by batch, if it is just after new QA build and old alerts do not exist in DB
    And I delete all CUSTOMERS files from SVN automationTestsWorkspace folder
    And I create test file "<lastPutDateFile>" with content "CURRENT DB TIME" in "CUSTOMERS" test files directory

    And I read and store date from endofday file from BATCH server for orgUnit code: "ARG"
    And I get file "CUSTOMERS_ARG_YYYYMMDD.txt" from SVN CUSTOMERS directory and put it locally
    And I copy file "CUSTOMERS_ARG_YYYYMMDD.txt", name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I save used SubjectIds from remembered CUSTOMERS file to remember them until next QA environment cleaning rebuild
    And I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder
    And I remove new created EntityType CUSTOMER test file

    And I read and store date from endofday file from BATCH server for orgUnit code: "CAN"
    And I get file "CUSTOMERS_CAN_YYYYMMDD.txt" from SVN CUSTOMERS directory and put it locally
    And I copy file "CUSTOMERS_CAN_YYYYMMDD.txt", name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I save used SubjectIds from remembered CUSTOMERS file to remember them until next QA environment cleaning rebuild
    And I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder
    And I remove new created EntityType CUSTOMER test file

    And I disconnect from REMOTE server
    Given I set connection with 2 BATCH server
    And I set SFTP Channel connection with connected REMOTE server

    When I read and store date from endofday file from BATCH server for orgUnit code: "ITA"
    And I get file "CUSTOMERS_ITA_YYYYMMDD.txt" from SVN CUSTOMERS directory and put it locally
    And I copy file "CUSTOMERS_ITA_YYYYMMDD.txt", name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I save used SubjectIds from remembered CUSTOMERS file to remember them until next QA environment cleaning rebuild
    And I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder
    And I remove new created EntityType CUSTOMER test file

    And I read and store date from endofday file from BATCH server for orgUnit code: "USA"
    And I get file "CUSTOMERS_USA_YYYYMMDD.txt" from SVN CUSTOMERS directory and put it locally
    And I copy file "CUSTOMERS_USA_YYYYMMDD.txt", name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I save used SubjectIds from remembered CUSTOMERS file to remember them until next QA environment cleaning rebuild
    And I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder
    And I remove new created EntityType CUSTOMER test file

    And I read and store date from endofday file from BATCH server for orgUnit code: "LUX"
    And I get file "CUSTOMERS_LUX_YYYYMMDD.txt" from SVN CUSTOMERS directory and put it locally
    And I copy file "CUSTOMERS_LUX_YYYYMMDD.txt", name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I change SubjectIds values in remembered CUSTOMERS file if were already entered by Batch Process
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I save used SubjectIds from remembered CUSTOMERS file to remember them until next QA environment cleaning rebuild
    And I put remembered CUSTOMERS file to SVN automationTestsWorkspace folder
    And I remove new created EntityType CUSTOMER test file

    And I put file "<lastPutDateFile>" from "CUSTOMERS" local test files to SVN automationTestsWorkspace folder
    And I put file "<subjectIdPutHistoryFile>" from "CUSTOMERS" local test files to SVN automationTestsWorkspace folder
    And I disconnect from REMOTE server

    Examples:
      | user  | lastPutDateFile          | subjectIdPutHistoryFile              | sqlThatSetsFlags       |
      | admin | lastCustomersPutDate.txt | subjectsIdsAlreadyEnteredByBatch.txt | zic_orgunits_flags.txt |