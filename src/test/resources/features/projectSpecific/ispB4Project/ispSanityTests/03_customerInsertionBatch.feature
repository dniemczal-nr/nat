#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@IspSanity
@IspBatch

Feature: 03 Put data to be processed by BatchBridge Data Acquisition

  Background:
    Given I increment endofday by one for orgUnit code: "80026"
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    When I read and store date from endofday file from BATCH server for orgUnit code: "80026"
    And I copy file "CUSTOMERS_YYYYMMDD.txt" and name it using stored endofday date and remember it
    Then I put remembered test file with CUSTOMER Entity Type into waiting folder
    And I assert that remembered test file with CUSTOMER Entity Type is in done folder
    And I assert that remembered test file with CUSTOMER Entity Type is not in bad folder
    And I remove new created EntityType CUSTOMER test file

