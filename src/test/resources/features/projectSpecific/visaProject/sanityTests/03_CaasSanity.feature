#mvn clean verify -Dcucumber.filter.tags="@Visa_CaaS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Visa_CaaS
@Visa_Sanity
Feature: Test for CaaSSanity

  # TODO:
  # Test data:

  # Caas Message

  Scenario Outline: Sanity test to check Caas Process Message
    When I send json Caas messages via REST API from file "<fileName>" and validate success Respone

    Examples:
      | fileName              |
      | CaasSanityRequest.txt |