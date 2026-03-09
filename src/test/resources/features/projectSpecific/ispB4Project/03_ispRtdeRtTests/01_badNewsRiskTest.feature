#mvn clean verify -Dcucumber.filter.tags="@01BadNewsRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@01BadNewsRisk

Feature: Testing Bad news Risk scenario

  Scenario Outline: I send an OB message and verify Bad News Risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "Crime" factor with "<cVal>"
    And I adjust "NegativeNews" factor with "<nnVal>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Bad News Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | cVal | nnVal | expected      | value  |
      | 80026   | Y    | Y     | KAFKA-REQUEST | 55000  |
      | 80026   | Y    | N     | KAFKA-REQUEST | 55000  |
      | 80026   | N    | Y     | KAFKA-REQUEST | 5000   |
      | 80026   | N    | N     | KAFKA-REQUEST | 0      |
      | 80007   | Y    | Y     | KAFKA-REQUEST | 55000  |
      | 80007   | Y    | N     | KAFKA-REQUEST | 55000  |
      | 80007   | N    | Y     | KAFKA-REQUEST | 5000   |
      | 80007   | N    | N     | KAFKA-REQUEST | 0      |
      | 80031   | Y    | Y     | KAFKA-REQUEST | 55000  |
      | 80031   | Y    | N     | KAFKA-REQUEST | 55000  |
      | 80031   | N    | Y     | KAFKA-REQUEST | 5000   |
      | 80031   | N    | N     | KAFKA-REQUEST | 0      |
      | 00038   | Y    | Y     | KAFKA-REQUEST | 150000 |
      | 00038   | Y    | N     | KAFKA-REQUEST | 150000 |
      | 00038   | N    | Y     | KAFKA-REQUEST | 5000   |
      | 00038   | N    | N     | KAFKA-REQUEST | 0      |
      | 00037   | Y    | Y     | KAFKA-REQUEST | 150000 |
      | 00037   | Y    | N     | KAFKA-REQUEST | 150000 |
      | 00037   | N    | Y     | KAFKA-REQUEST | 5000   |
      | 00037   | N    | N     | KAFKA-REQUEST | 0      |
      | 80030   | Y    | Y     | KAFKA-REQUEST | 55000  |
      | 80030   | Y    | N     | KAFKA-REQUEST | 55000  |
      | 80030   | N    | Y     | KAFKA-REQUEST | 5000   |
      | 80030   | N    | N     | KAFKA-REQUEST | 0      |
      | 80061   | Y    | Y     | KAFKA-REQUEST | 5000   |
      | 80061   | Y    | N     | KAFKA-REQUEST | 5000   |
      | 80061   | N    | Y     | KAFKA-REQUEST | 5000   |
      | 80061   | N    | N     | KAFKA-REQUEST | 0      |

