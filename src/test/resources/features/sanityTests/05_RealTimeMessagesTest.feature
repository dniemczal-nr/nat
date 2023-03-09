#mvn clean verify -Dcucumber.filter.tags="@Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity

Feature: Send RT messages and check if alerts are generated as expected

  Background:
    Given I open NetReveal Environment

  @NetRevealAlertFromRtMessage
  Scenario Outline: A test for NetReveal Login and Logout
    When I log into NetReveal as "<user>"
    Then I send xml RT messages via REST API from file "./TestFiles/ExternalScripts/testMessages.txt" and I assert that response is as expected
    #When I am on Main Menu

    Examples:
      | user  |
      | admin |
