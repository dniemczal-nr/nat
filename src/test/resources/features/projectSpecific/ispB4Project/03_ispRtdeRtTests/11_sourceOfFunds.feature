#mvn clean verify -Dcucumber.filter.tags="@11sourceOfFunds" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@11sourceOfFunds

Feature: Testing Source of funds risk scenario

  Scenario Outline: I send an OB message and verify Source of funds risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "SourceOfFunds" factor with "<srcFunds>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Source Of Funds Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | srcFunds | expected      | value | Type |
      | 80026   | 001      | KAFKA-REQUEST | 1     | P    |
      | 80026   | 001      | KAFKA-REQUEST | 1     | C    |
      | 80026   | 003      | KAFKA-REQUEST | 0     | P    |
      | 80007   | 001      | KAFKA-REQUEST | 1     | P    |
      | 80007   | 001      | KAFKA-REQUEST | 1     | C    |
      | 80007   | 003      | KAFKA-REQUEST | 0     | P    |
      | 80031   | 001      | KAFKA-REQUEST | 1     | P    |
      | 80031   | 001      | KAFKA-REQUEST | 1     | C    |
      | 80031   | 003      | KAFKA-REQUEST | 0     | P    |
      | 00038   | 001      | KAFKA-REQUEST | 1     | P    |
      | 00038   | 001      | KAFKA-REQUEST | 1     | C    |
      | 00038   | 003      | KAFKA-REQUEST | 0     | P    |
      | 80030   | 001      | KAFKA-REQUEST | 1     | P    |
      | 80030   | 001      | KAFKA-REQUEST | 1     | C    |
      | 80030   | 003      | KAFKA-REQUEST | 0     | P    |
      | 00037   | 001      | KAFKA-REQUEST | 1     | P    |
      | 00037   | 001      | KAFKA-REQUEST | 1     | C    |
      | 00037   | 003      | KAFKA-REQUEST | 0     | P    |
      | 80061   | 001      | KAFKA-REQUEST | 1     | P    |
      | 80061   | 001      | KAFKA-REQUEST | 1     | C    |
      | 80061   | 003      | KAFKA-REQUEST | 0     | P    |



