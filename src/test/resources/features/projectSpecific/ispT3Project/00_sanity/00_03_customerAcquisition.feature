#mvn clean verify -Dcucumber.filter.tags=@T3_00_03 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Sanity
@T3_00_03
  #Not ready yet - dependent on acquisition structure

Feature: 00 Sanity - 03 - Batch customer acquisition

  Background:
    Given I increment endofday by one for orgUnit code: "80026"
    And I open NetReveal Environment
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    When I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filename                           | filepath                         | orgunit |
