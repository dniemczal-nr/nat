#mvn clean verify -Dcucumber.filter.tags="@36busRelNumber" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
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
      | orgUnit | bRelNumber | expected      | value | Type | Segment           |
      | 80026   | 0          | KAFKA-REQUEST | 0     | C    | PUBLIC            |
      | 80026   | 2          | KAFKA-REQUEST | 0     | C    | INST              |
      | 80026   | 3          | KAFKA-REQUEST | 1     | C    | SME               |
      | 80026   | 6          | KAFKA-REQUEST | 1     | C    | PRIVBANK          |
      | 80026   | 10         | KAFKA-REQUEST | 3     | C    | PERS - Upper Mass |
      | 80007   | 0          | KAFKA-REQUEST | 0     | C    | PUBLIC            |
      | 80007   | 2          | KAFKA-REQUEST | 0     | C    | INST              |
      | 80007   | 3          | KAFKA-REQUEST | 1     | C    | SME               |
      | 80007   | 6          | KAFKA-REQUEST | 1     | C    | PRIVBANK          |
      | 80007   | 10         | KAFKA-REQUEST | 3     | C    | PERS - Upper Mass |
      | 80031   | 0          | KAFKA-REQUEST | 0     | C    | PUBLIC            |
      | 80031   | 2          | KAFKA-REQUEST | 0     | C    | INST              |
      | 80031   | 3          | KAFKA-REQUEST | 1     | C    | SME               |
      | 80031   | 6          | KAFKA-REQUEST | 1     | C    | PRIVBANK          |
      | 80031   | 10         | KAFKA-REQUEST | 3     | C    | PERS - Upper Mass |
      | 00038   | 0          | KAFKA-REQUEST | 0     | C    | PUBLIC            |
      | 00038   | 2          | KAFKA-REQUEST | 0     | C    | INST              |
      | 00038   | 3          | KAFKA-REQUEST | 1     | C    | SME               |
      | 00038   | 6          | KAFKA-REQUEST | 1     | C    | PRIVBANK          |
      | 00038   | 10         | KAFKA-REQUEST | 3     | C    | PERS - Upper Mass |
      | 80030   | 0          | KAFKA-REQUEST | 0     | C    | PUBLIC            |
      | 80030   | 3          | KAFKA-REQUEST | 1     | C    | INST              |
      | 80030   | 3          | KAFKA-REQUEST | 1     | C    | SME               |
      | 80030   | 6          | KAFKA-REQUEST | 1     | C    | PRIVBANK          |
      | 80030   | 10         | KAFKA-REQUEST | 3     | C    | PERS - Upper Mass |
      | 00037   | 0          | KAFKA-REQUEST | 0     | C    | PUBLIC            |
      | 00037   | 3          | KAFKA-REQUEST | 1     | C    | INST              |
      | 00037   | 3          | KAFKA-REQUEST | 1     | C    | SME               |
      | 00037   | 7          | KAFKA-REQUEST | 2     | C    | PRIVBANK          |
      | 00037   | 10         | KAFKA-REQUEST | 3     | C    | PERS - Upper Mass |
      | 80061   | 0          | KAFKA-REQUEST | 0     | C    | PUBLIC            |
      | 80061   | 3          | KAFKA-REQUEST | 1     | C    | INST              |
      | 80061   | 3          | KAFKA-REQUEST | 1     | C    | SME               |
      | 80061   | 7          | KAFKA-REQUEST | 2     | C    | PRIVBANK          |
      | 80061   | 10         | KAFKA-REQUEST | 3     | C    | PERS - Upper Mass |
