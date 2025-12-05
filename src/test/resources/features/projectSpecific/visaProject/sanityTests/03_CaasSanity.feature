#mvn clean verify -Dcucumber.filter.tags="@Visa_CaaS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Visa_CaaS
@Visa_Sanity
Feature: Test for CaaSSanity

  # TODO:
  # Test data:

  # Caas Message

  Scenario Outline: Sanity test to check Caas Process Message
    When I send json Caas messages via REST API from file "<fileName>" and validate success Response
    When I get and validate payment data from DB for "<TableName>" and "<ColumnName>" with "<CaasRefId>" is "<ExpectedValue>"

    Examples:
      | fileName              | TableName | ColumnName        | ExpectedValue | CaasRefId        |
      | CaasSanityRequest.txt | Payments  | ORG_UNIT_CODE     | VBC           | [RND]_3025120414 |
      |                       | Payments  | PAYMENT_TYPE_CODE | P2B           | [RND]_3025120414 |