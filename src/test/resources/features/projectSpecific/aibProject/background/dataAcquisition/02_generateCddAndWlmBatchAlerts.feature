#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_GenerateAlerts

Feature: Data Acquisition - 01 - Put CUSTOMERS to be processed by Batch to generate WLM and CDD alerts

  Scenario Outline: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    Given I set connection with 1 BATCH server using proper method according to environment
    And I set SFTP Channel connection with connected REMOTE server

    And I get file "<customersFileName>" from SVN "Batch Acquisition" folder and put it locally in "CUSTOMERS" test files
    And I replace "" with "|" in file "<customersFileName>" from local "CUSTOMERS" test files directory
    And I remember string value as "<customersFileName>" with key "newTestFileName"
    And I change SubjectIds values in remembered CUSTOMERS file
    And I replace "|" with "" in file "<customersFileName>" from local "CUSTOMERS" test files directory
    And I put file "<customersFileName>" from "CUSTOMERS" local test files to SVN "Batch Acquisition" folder replacing it if exists

    And I check last date of "WLM Full" process in CALENDAR_SIGNAL table NetReveal DB & store it
    And I check ENDOFDAY date in NetReveal DB & store it
    And I check CURRENTDAY date in NetReveal DB & store it
    And I change endofday value based on the stored ENDOFDAY, CURRENTDAY and date from CALENDAR_SIGNAL and store it
    And I copy file "<customersFileName>" with EntityType CUSTOMER, name it using stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I store current datetime in file "WLM_lastCustomersPutDate.txt" in "CUSTOMERS" test files directory
    And I put file "WLM_lastCustomersPutDate.txt" from "CUSTOMERS" local test files to SVN "Batch Acquisition" folder replacing it if exists
    And I store current datetime in file "CDD_lastCustomersPutDate.txt" in "CUSTOMERS" test files directory
    And I put file "CDD_lastCustomersPutDate.txt" from "CUSTOMERS" local test files to SVN "Batch Acquisition" folder replacing it if exists
    And I put new date in endofday file on BATCH server
    And I wait 1500 seconds for remembered EntityType CUSTOMER test file in Acquisition Done folder

    When I get file "<customersFileName>" from SVN "Batch Acquisition" folder, put it locally in "CUSTOMERS" test files and store its name
    And I replace "" with "|" in file "<customersFileName>" from local "CUSTOMERS" test files directory
    And I get from DB and store "full" WLM alerts generated from remembered CUSTOMERS file after date from "WLM_lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    Then I wait up to 1500 seconds for alerts to appear in the DB - if the initial Batch Acquisition has completed
    And I clear any alert data previously retrieved from the DB
    When I get from DB and store CDD alerts generated from remembered CUSTOMERS file after date from "CDD_lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    Then I wait up to 1500 seconds for alerts to appear in the DB - if the initial Batch Acquisition has completed
    And I clear any alert data previously retrieved from the DB

    And I disconnect from REMOTE server

    Examples:
      | customersFileName      |
      | CUSTOMERS_11111111.txt |