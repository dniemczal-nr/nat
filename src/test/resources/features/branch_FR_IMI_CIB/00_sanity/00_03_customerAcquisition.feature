#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_03 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_FR_IMI_CIB_00_sanity
@ISPT3_branch_FR_IMI_CIB_00_sanity_03
  #Not ready yet - dependent on acquisition structure

Feature: 00 Sanity - 03 - Batch customer acquisition

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    Given I create a customer with "SANITY_" from template, for "0306900871", edit it with "0:20220531000000,25:AF,26:AF,27:AF" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    When I increment endofday by one for orgUnit code: "0306900871"
    And I read and store date from endofday file from BATCH server for orgUnit code: "0306900871"
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into "0306900871" orgunit directory
    And I check the number of delta screening signals from last 12 hours and store it
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    When I create empty CCL file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" and save it
    And I increment endofday by one for orgUnit code: "0306900871"
    And I read and store date from endofday file from BATCH server for orgUnit code: "0306900871"
    And I insert file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./" with correct end of day into "0306900871" orgunit directory
    And I delete the file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted delta signals increased by "1" than stored for "1800" seconds
    And The remembered customer is present in Customers table
    And The remembered customer has an open alert
