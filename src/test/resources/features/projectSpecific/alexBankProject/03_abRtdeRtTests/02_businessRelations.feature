#mvn clean verify -Dcucumber.filter.tags="@02BusinessRelations" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@02BusinessRelations

Feature: Testing Business relations with main customers and providers scenario

  Scenario Outline: I send an OB message and verify Business relations cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "BusinessRelations" factor with "<brValue>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Business relations with main customers and providers Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | brValue  | expected      | value |
      | ALEXBANKCB | 01       | KAFKA-REQUEST | 3     |
      | ALEXBANKCB | 02       | KAFKA-REQUEST | 2     |
      | ALEXBANKCB | 00       | KAFKA-REQUEST | 0     |
      | ALEXBANKCB | 99       | KAFKA-REQUEST | 0     |
      | ALEXBANKCB | 99,01,02 | KAFKA-REQUEST | 3     |


