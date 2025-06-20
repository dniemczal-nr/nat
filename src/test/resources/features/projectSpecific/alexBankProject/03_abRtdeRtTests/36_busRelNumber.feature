#mvn clean verify -Dcucumber.filter.tags="@36busRelNumber" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@36busRelNumber

Feature: Testing Business relationship number risk scenario

  Scenario Outline: I send an OB message and verify Business relationship number risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "BusinessRelationshipNumber" factor with "<bRelNumber>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I adjust "CustomerSegment1" factor with "<Segment>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Business Relationship Number Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | bRelNumber | expected      | value | Type | Segment           |
      | ALEXBANKCB | 0          | KAFKA-REQUEST | 0     | C    | PUBLIC            |
      | ALEXBANKCB | 3          | KAFKA-REQUEST | 1     | C    | INST              |
      | ALEXBANKCB | 3          | KAFKA-REQUEST | 1     | C    | SME               |
      | ALEXBANKCB | 7          | KAFKA-REQUEST | 2     | C    | PRIVBANK          |
      | ALEXBANKCB | 10         | KAFKA-REQUEST | 3     | C    | PERS - Upper Mass |
