#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@NetRevealCustomersBatchAcquisition

Feature: Put data to be processed by BatchBridge Data Acquisition

  Scenario Outline: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    Given I set connection with 1 BATCH server
    And I set SFTP Channel connection with BATCH server
    When I run an sql script to change some flags for the purposes of batch processing
    Then I assert that zurich OrgUnit flags are properly changed in DB

    When I read and store date from endofday file from BATCH server for orgUnit code: "ARG"
    And I get CUSTOMERS file "CUSTOMERS_ARG_YYYYMMDD.txt" from SVN and put it on local machine to use it in next steps
    And I copy file "CUSTOMERS_ARG_YYYYMMDD.txt" and name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file

    And I read and store date from endofday file from BATCH server for orgUnit code: "CAN"
    And I get CUSTOMERS file "CUSTOMERS_CAN_YYYYMMDD.txt" from SVN and put it on local machine to use it in next steps
    And I copy file "CUSTOMERS_CAN_YYYYMMDD.txt" and name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file

    And I disconnect from BATCH server
    Given I set connection with 2 BATCH server
    And I set SFTP Channel connection with BATCH server

    When I read and store date from endofday file from BATCH server for orgUnit code: "ITA"
    And I get CUSTOMERS file "CUSTOMERS_ITA_YYYYMMDD.txt" from SVN and put it on local machine to use it in next steps
    And I copy file "CUSTOMERS_ITA_YYYYMMDD.txt" and name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file

    And I read and store date from endofday file from BATCH server for orgUnit code: "USA"
    And I get CUSTOMERS file "CUSTOMERS_USA_YYYYMMDD.txt" from SVN and put it on local machine to use it in next steps
    And I copy file "CUSTOMERS_USA_YYYYMMDD.txt" and name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file

    And I read and store date from endofday file from BATCH server for orgUnit code: "LUX"
    And I get CUSTOMERS file "CUSTOMERS_LUX_YYYYMMDD.txt" from SVN and put it on local machine to use it in next steps
    And I copy file "CUSTOMERS_LUX_YYYYMMDD.txt" and name it using stored endofday date and remember it
    And I change all RunTimestamp column values using stored endofday in remembered CUSTOMERS file
    And I add "_OLD" suffix to file with remembered name in Done folder if exists
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file

    And I disconnect from BATCH server

    Examples:
      | user  |
      | admin |