#mvn clean verify -Dcucumber.filter.tags="@Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity

Feature: Check if Batch alerts were generated as expected

  Background:
    Given I open NetReveal Environment

  @NetRevealAlertFromBatch
  Scenario Outline: A test to check if Batch alerts are properly generated
    When I log into NetReveal as "<user>"
    And I test
    #I ll get data from CUSTOMER file to check alerts in DB
    Examples:
      | user  |
      | admin |
