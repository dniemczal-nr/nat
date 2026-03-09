#mvn clean verify -Dcucumber.filter.tags="@42activeWLMAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@42activeWLMAlert

Feature: Testing Active WLM alert risk scenario

  Scenario Outline: I send an OB message and verify Active WLM alert risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerName" factor with "<csName>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Active WLM Alert Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | expected      | value | Type | csName           |
      | 80026   | KAFKA-REQUEST | 0     | P    | BIN MARWAN BILAL |
      | 80026   | KAFKA-REQUEST | 0     | C    | BIN MARWAN BILAL |
      | 80026   | KAFKA-REQUEST | 0     | P    | John Doe         |
      | 80026   | KAFKA-REQUEST | 0     | C    | John Doe         |
      | 80007   | KAFKA-REQUEST | 0     | P    | BIN MARWAN BILAL |
      | 80007   | KAFKA-REQUEST | 0     | C    | BIN MARWAN BILAL |
      | 80007   | KAFKA-REQUEST | 0     | P    | John Doe         |
      | 80007   | KAFKA-REQUEST | 0     | C    | John Doe         |
      | 80031   | KAFKA-REQUEST | 0     | P    | BIN MARWAN BILAL |
      | 80031   | KAFKA-REQUEST | 0     | C    | BIN MARWAN BILAL |
      | 80031   | KAFKA-REQUEST | 0     | P    | John Doe         |
      | 80031   | KAFKA-REQUEST | 0     | C    | John Doe         |
      | 00038   | KAFKA-REQUEST | 0     | P    | BIN MARWAN BILAL |
      | 00038   | KAFKA-REQUEST | 0     | C    | BIN MARWAN BILAL |
      | 00038   | KAFKA-REQUEST | 0     | P    | John Doe         |
      | 00038   | KAFKA-REQUEST | 0     | C    | John Doe         |
      | 80030   | KAFKA-REQUEST | 0     | P    | BIN MARWAN BILAL |
      | 80030   | KAFKA-REQUEST | 0     | C    | BIN MARWAN BILAL |
      | 80030   | KAFKA-REQUEST | 0     | P    | John Doe         |
      | 80030   | KAFKA-REQUEST | 0     | C    | John Doe         |
      | 00037   | KAFKA-REQUEST | 0     | P    | BIN MARWAN BILAL |
      | 00037   | KAFKA-REQUEST | 0     | C    | BIN MARWAN BILAL |
      | 00037   | KAFKA-REQUEST | 0     | P    | John Doe         |
      | 00037   | KAFKA-REQUEST | 0     | C    | John Doe         |
      | 80061   | KAFKA-REQUEST | 0     | P    | BIN MARWAN BILAL |
      | 80061   | KAFKA-REQUEST | 0     | C    | BIN MARWAN BILAL |
      | 80061   | KAFKA-REQUEST | 0     | P    | John Doe         |
      | 80061   | KAFKA-REQUEST | 0     | C    | John Doe         |
