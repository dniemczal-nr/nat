#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@AbSanity
@03customerInsBatchAb


Feature: 03 Put data to be processed by BatchBridge Data Acquisition

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    Given I insert file "<filename>" from "<filepath>" with correct end of day into directory
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Examples:
      | filename               | filepath                                      |
      | CUSTOMERS_YYYYMMDD.txt | .testFiles/alexbank/aml/BATCH/ALEXBANKsanity/ |
