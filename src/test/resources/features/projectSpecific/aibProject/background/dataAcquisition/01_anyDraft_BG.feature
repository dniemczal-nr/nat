#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@anytest

Feature: Put data to be processed by BatchBridge Data Acquisition

  Scenario Outline: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
#    Given I set connection with 1 BATCH server using proper method according to environment
#    And I set SFTP Channel connection with connected REMOTE server
#    And I check CURRENTDAY date in NetReveal DB & store it

    And I put file "CUSTOMERS_11111111.txt" from "CUSTOMERS" local test files to SVN "Batch Acquisition" folder if it does not exist there

#    And I disconnect from REMOTE server

    Examples:
      | user  |
      | admin |