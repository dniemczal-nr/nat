#mvn clean verify -Dcucumber.filter.tags="@15noSafeDepositBoxes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@15noSafeDepositBoxes

Feature: Testing Number of safe deposit boxes risk scenario

  Scenario Outline: I send an OB message and verify Number of safe deposit boxes risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "NoSafeDepositBoxes" factor with "<safeDepositBoxes>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Number of safe deposit boxes Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | safeDepositBoxes | expected      | value | Type |
      | ALEXBANKCB | 0                | KAFKA-REQUEST | 0     | P    |
      | ALEXBANKCB | 1                | KAFKA-REQUEST | 1     | P    |
      | ALEXBANKCB | 1                | KAFKA-REQUEST | 1     | C    |




