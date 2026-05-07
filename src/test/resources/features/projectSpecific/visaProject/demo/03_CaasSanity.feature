#mvn clean verify -Dcucumber.filter.tags="@Visa_CaaS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Visa_CaaS
@Visa_Sanity
Feature: Test for CaaSSanity

  # TODO:
  # Test data:

  # Caas Message

  Scenario Outline: Sanity test to check Caas Process Message
    When I send json Caas messages via REST API from file "<fileName>" and validate success Response
    And  I get and validate payment data from DB for "<tableName>" and "<columnName>" with "<filterColumn>" "<filterColumnValue>" is "<expectedValue>"

    Examples:
      | fileName              | tableName        | columnName        | expectedValue | filterColumn   | filterColumnValue |
      | CaasSanityRequest.txt | Payments         | ORG_UNIT_CODE     | VBC           | CAAS_REF_ID    | [RND]_3025120414  |
      |                       | Payments         | PAYMENT_TYPE_CODE | P2B           | CAAS_REF_ID    | [RND]_3025120414  |
      |                       | PAYMENT_INVOICES | INVOICE_DETAILS   | twst          | INVOICE_NUMBER | 3123i             |