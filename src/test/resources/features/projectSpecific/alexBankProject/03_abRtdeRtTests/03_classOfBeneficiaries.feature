#mvn clean verify -Dcucumber.filter.tags="@03ClassOfBeneficiaries" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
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
      | orgUnit    | clBene | expected      | value | Type |
      | ALEXBANKCB | 01     | KAFKA-REQUEST | 2     | C    |
      | ALEXBANKCB | 15     | KAFKA-REQUEST | 0     | C    |
      | ALEXBANKCB | 01     | KAFKA-REQUEST | 0     | P    |



