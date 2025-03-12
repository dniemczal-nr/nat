#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@IspSanity
@IspBatch
@03Sanity

Feature: 03 Put data to be processed by BatchBridge Data Acquisition

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    Given I create a customer with "ODDKD" from template, for "80026", edit it with "0:20220531000000,25:AF,26:AF,27:AF" and put it into the file
    And I create a customer with "WRKFLW_" from template, for "80026", edit it with "0:20220531000000,25:AF,26:AF,27:AF" and put it into the file
    And I create a customer with "WRKFLW_" from template, for "80026", edit it with "0:20220531000000,25:AF,26:AF,27:AF" and put it into the file
    And I create a customer with "WRKFLW_" from template, for "80026", edit it with "0:20220531000000,25:AF,26:AF,27:AF" and put it into the file
    And I create a customer with "WRKFLW_" from template, for "80026", edit it with "0:20220531000000,25:AF,26:AF,27:AF" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    When I increment endofday by one for orgUnit code: "80026"
    And I read and store date from endofday file from BATCH server for orgUnit code: "80026"
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into "80026" orgunit directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
