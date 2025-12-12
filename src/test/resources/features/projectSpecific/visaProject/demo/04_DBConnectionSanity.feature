#mvn clean verify -Dcucumber.filter.tags="@Visa_CaaS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Visa_DB
@Visa_Sanity
Feature: Test for DBSanity

  # TODO:
  # Test data:

  # DB Message

  Scenario Outline: Sanity test to check DB Connection for Payments
    When I get and store payment data from DB for "<query>"

    Examples:
      | query                  |
      | select * from payments |
