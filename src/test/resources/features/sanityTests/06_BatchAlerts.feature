#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity

Feature: Check if Batch alerts were generated as expected

  Background:
    Given I open NetReveal Environment

  @NetRevealAlertFromBatch
  Scenario Outline: A test to check if Batch alerts are properly generated
    When I log into NetReveal as "<user>"
    And I assert that selected data for generated Batch alert in the DB is the same as that in the XML CUSTOMER file "01_CUSTOMERS_$CountryCode$_YYYYMMDD.txt"

    Examples:
      | user  |
      | admin |
