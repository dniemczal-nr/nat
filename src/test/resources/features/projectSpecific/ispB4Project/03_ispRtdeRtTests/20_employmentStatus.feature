#mvn clean verify -Dcucumber.filter.tags="@20employmentStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@20employmentStatus

Feature: Testing Employment status risk scenario

  Scenario Outline: I send an OB message and verify Employment status risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "Occupation" factor with "<empStatus>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Employment Status Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | empStatus | expected      | value | Type |
      | 80026   | 005       | KAFKA-REQUEST | 0     | C    |
      | 80026   | 005       | KAFKA-REQUEST | 0     | P    |
      | 80026   | 107       | KAFKA-REQUEST | 1     | P    |
      | 80026   | 107       | KAFKA-REQUEST | 1     | C    |
      | 80007   | 005       | KAFKA-REQUEST | 1500  | C    |
      | 80007   | 005       | KAFKA-REQUEST | 1500  | P    |
      | 80007   | 107       | KAFKA-REQUEST | 2     | P    |
      | 80007   | 107       | KAFKA-REQUEST | 2     | C    |
      | 80031   | 005       | KAFKA-REQUEST | 0     | C    |
      | 80031   | 005       | KAFKA-REQUEST | 0     | P    |
      | 80031   | 107       | KAFKA-REQUEST | 1     | P    |
      | 80031   | 107       | KAFKA-REQUEST | 1     | C    |
      | 00038   | 005       | KAFKA-REQUEST | 1     | C    |
      | 00038   | 005       | KAFKA-REQUEST | 1     | P    |
      | 00038   | 107       | KAFKA-REQUEST | 2     | P    |
      | 00038   | 107       | KAFKA-REQUEST | 2     | C    |
      | 80030   | 005       | KAFKA-REQUEST | 0     | C    |
      | 80030   | 005       | KAFKA-REQUEST | 0     | P    |
      | 80030   | 107       | KAFKA-REQUEST | 1     | P    |
      | 80030   | 107       | KAFKA-REQUEST | 1     | C    |
      | 00037   | 005       | KAFKA-REQUEST | 0     | C    |
      | 00037   | 005       | KAFKA-REQUEST | 0     | P    |
      | 00037   | 107       | KAFKA-REQUEST | 1     | P    |
      | 00037   | 107       | KAFKA-REQUEST | 1     | C    |
      | 80061   | 005       | KAFKA-REQUEST | 0     | C    |
      | 80061   | 005       | KAFKA-REQUEST | 0     | P    |
      | 80061   | 107       | KAFKA-REQUEST | 1     | P    |
      | 80061   | 107       | KAFKA-REQUEST | 1     | C    |



