#mvn clean verify -Dcucumber.filter.tags="@04CustomerBehaviour" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@04CustomerBehaviour

Feature: Testing Customer behaviour scenario

  Scenario Outline: I send an OB message and verify Customer behaviour cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerBehaviour" factor with "<cBeh>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Customer behaviour risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | cBeh | expected      | value | Type |
      | ALEXBANKCB | 02   | KAFKA-REQUEST | 55000 | P    |
      | ALEXBANKCB | 02   | KAFKA-REQUEST | 55000 | C    |
      | ALEXBANKCB | 09   | KAFKA-REQUEST | 0     | P    |



