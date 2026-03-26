#mvn clean verify -Dcucumber.filter.tags="@03ClassOfBeneficiaries" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@03ClassOfBeneficiaries

Feature: Testing Class of beneficiaries scenario

  Scenario Outline: I send an OB message and verify Class of beneficiaries cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "Classofbeneficiaries" factor with "<clBene>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Class of beneficiaries Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | clBene | expected      | value | Type |
      | 80026   | 01     | KAFKA-REQUEST | 2     | C    |
      | 80026   | 15     | KAFKA-REQUEST | 0     | C    |
      | 80026   | 01     | KAFKA-REQUEST | 0     | P    |
      | 80007   | 01     | KAFKA-REQUEST | 2     | C    |
      | 80007   | 15     | KAFKA-REQUEST | 0     | C    |
      | 80007   | 01     | KAFKA-REQUEST | 0     | P    |
      | 80031   | 01     | KAFKA-REQUEST | 2     | C    |
      | 80031   | 15     | KAFKA-REQUEST | 0     | C    |
      | 80031   | 01     | KAFKA-REQUEST | 0     | P    |
      | 00038   | 01     | KAFKA-REQUEST | 2     | C    |
      | 00038   | 15     | KAFKA-REQUEST | 0     | C    |
      | 00038   | 01     | KAFKA-REQUEST | 0     | P    |
      | 80030   | 01     | KAFKA-REQUEST | 2     | C    |
      | 80030   | 15     | KAFKA-REQUEST | 0     | C    |
      | 80030   | 01     | KAFKA-REQUEST | 0     | P    |
      | 00037   | 01     | KAFKA-REQUEST | 2     | C    |
      | 00037   | 15     | KAFKA-REQUEST | 0     | C    |
      | 00037   | 01     | KAFKA-REQUEST | 0     | P    |
      | 80061   | 01     | KAFKA-REQUEST | 2     | C    |
      | 80061   | 15     | KAFKA-REQUEST | 0     | C    |
      | 80061   | 01     | KAFKA-REQUEST | 0     | P    |



