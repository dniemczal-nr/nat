#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@NetRevealCustomersBatchAcquisition

Feature: Put data to be processed by BatchBridge Data Acquisition

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    When I read and store date from endofday file from BATCH server for orgUnit code: "ARG"
    And I copy file "CUSTOMERS_ARG_YYYYMMDD.txt" and name it using stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file
    And I read and store date from endofday file from BATCH server for orgUnit code: "CAN"
    And I copy file "CUSTOMERS_CAN_YYYYMMDD.txt" and name it using stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file
    And I read and store date from endofday file from BATCH server for orgUnit code: "ITA"
    And I copy file "CUSTOMERS_ITA_YYYYMMDD.txt" and name it using stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file
    And I read and store date from endofday file from BATCH server for orgUnit code: "USA"
    And I copy file "CUSTOMERS_USA_YYYYMMDD.txt" and name it using stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file