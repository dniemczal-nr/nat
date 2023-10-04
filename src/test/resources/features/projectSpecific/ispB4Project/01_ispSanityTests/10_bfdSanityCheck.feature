#mvn clean verify -Dcucumber.filter.tags="@IspBfd" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspBfd
@IspSanity

Feature: 10 BFD triggering for different orgunits

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: NetReveal BFD trigger and status check
    When I trigger BFD extraction for orgunit: "<orgunit>"
    And I wait here for: "<thatMany>" seconds
    Then I assert that that there are no failed exports for tested "<orgunit>"
    And I open NetReveal Environment

    Examples:
      | orgunit | thatMany |
      | 80026   | 600      |