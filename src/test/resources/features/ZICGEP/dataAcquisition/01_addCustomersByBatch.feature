#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealBatchAcquisition

Feature: Put data to be processed by BatchBridge Data Acquisition

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    When I read and store date from endofday file from BATCH server for orgUnit code: "ARG"
    And I copy file "CUSTOMERS_ORGCODE_DATE.txt" and name it using orgUnit "ARG" and stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file
    And I read and store date from endofday file from BATCH server for orgUnit code: "CAN"
    And I copy file "CUSTOMERS_ORGCODE_DATE.txt" and name it using orgUnit "CAN" and stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file
    And I read and store date from endofday file from BATCH server for orgUnit code: "ITA"
    And I copy file "CUSTOMERS_ORGCODE_DATE.txt" and name it using orgUnit "ITA" and stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file
    And I read and store date from endofday file from BATCH server for orgUnit code: "USA"
    And I copy file "CUSTOMERS_ORGCODE_DATE.txt" and name it using orgUnit "USA" and stored endofday date and remember it
    And I put remembered test file with CUSTOMER Entity Type into waiting folder if it does not exist in Done folder
    And I remove new created EntityType CUSTOMER test file

    Examples:
      | user  |
      | admin |