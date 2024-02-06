#mvn clean verify -Dcucumber.filter.tags="@Background05" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspBackground
@IspProduct
@Background05

Feature: 05 Processing Product data for rtde tests

  Background:
    Given I increment endofday by one for orgUnit code: "80026"
    And I open NetReveal Environment
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    When I read and store date from endofday file from BATCH server for orgUnit code: "80026"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filename                         | filepath                   | orgunit |
      | PRODUCT_YYYYMMDD.txt             | ./testFiles/isp/cdd/80026/ | 80026   |
      | PRODUCT_SOURCE_TYPE_YYYYMMDD.txt | ./testFiles/isp/cdd/80026/ | 80026   |
