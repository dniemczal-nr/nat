#mvn clean verify -Dcucumber.filter.tags="@31companyForm" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@31companyForm

Feature: Testing Company form risk scenario

  Scenario Outline: I send an OB message and verify Company form risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CompanyForm" factor with "<cmpForm>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Company Form Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | cmpForm | expected      | value | Type |
      | 80026   | 401     | KAFKA-REQUEST | 5000  | C    |
      | 80026   | 402     | KAFKA-REQUEST | 0     | C    |
      | 80026   | 401     | KAFKA-REQUEST | 0     | P    |
      | 80007   | 401     | KAFKA-REQUEST | 5000  | C    |
      | 80007   | 402     | KAFKA-REQUEST | 1     | C    |
      | 80007   | 401     | KAFKA-REQUEST | 0     | P    |
      | 80031   | 401     | KAFKA-REQUEST | 5000  | C    |
      | 80031   | 402     | KAFKA-REQUEST | 0     | C    |
      | 80031   | 401     | KAFKA-REQUEST | 0     | P    |
      | 00038   | 401     | KAFKA-REQUEST | 5000  | C    |
      | 00038   | 402     | KAFKA-REQUEST | 1     | C    |
      | 00038   | 401     | KAFKA-REQUEST | 0     | P    |
      | 80030   | 401     | KAFKA-REQUEST | 5000  | C    |
      | 80030   | 402     | KAFKA-REQUEST | 0     | C    |
      | 80030   | 401     | KAFKA-REQUEST | 0     | P    |
      | 00037   | 401     | KAFKA-REQUEST | 5000  | C    |
      | 00037   | 402     | KAFKA-REQUEST | 1     | C    |
      | 00037   | 401     | KAFKA-REQUEST | 0     | P    |
      | 80061   | 401     | KAFKA-REQUEST | 5000  | C    |
      | 80061   | 402     | KAFKA-REQUEST | 1     | C    |
      | 80061   | 401     | KAFKA-REQUEST | 0     | P    |




