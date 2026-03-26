#mvn clean verify -Dcucumber.filter.tags="@44manualRiskAdjustment" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@44manualRiskAdjustment

Feature: Testing Manual risk  risk scenario

  Scenario Outline: I onboard customer, then verify Manual Risk Adjustment scenario through ODD RT request
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with saved ID
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I adjust the CDD Risk level for Customer with "Additional Information Received" reason on Customer Details Page
    And I adjust "RequestType" factor with "ODD"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Manual Risk Adjustment" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | expected      | value | Type |
      | 80026   | KAFKA-REQUEST | 150   | C    |
      | 80026   | KAFKA-REQUEST | 150   | P    |
      | 80007   | KAFKA-REQUEST | 150   | C    |
      | 80007   | KAFKA-REQUEST | 150   | P    |
      | 80031   | KAFKA-REQUEST | 150   | C    |
      | 80031   | KAFKA-REQUEST | 150   | P    |
      | 00038   | KAFKA-REQUEST | 150   | C    |
      | 00038   | KAFKA-REQUEST | 150   | P    |
      | 80030   | KAFKA-REQUEST | 150   | C    |
      | 80030   | KAFKA-REQUEST | 150   | P    |
      | 00037   | KAFKA-REQUEST | 150   | C    |
      | 00037   | KAFKA-REQUEST | 150   | P    |
      | 80061   | KAFKA-REQUEST | 150   | C    |
      | 80061   | KAFKA-REQUEST | 150   | P    |

  Scenario Outline: I send an OB message and verify Manual risk adjustment scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with saved ID
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I adjust the CDD Risk level for Customer with "Additional Information Received" reason on Customer Details Page
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Manual Risk Adjustment" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | expected      | value | Type |
      | 80026   | KAFKA-REQUEST | 150   | C    |
      | 80026   | KAFKA-REQUEST | 150   | P    |
      | 80007   | KAFKA-REQUEST | 150   | C    |
      | 80007   | KAFKA-REQUEST | 150   | P    |
      | 80031   | KAFKA-REQUEST | 150   | C    |
      | 80031   | KAFKA-REQUEST | 150   | P    |
      | 00038   | KAFKA-REQUEST | 150   | C    |
      | 00038   | KAFKA-REQUEST | 150   | P    |
      | 80030   | KAFKA-REQUEST | 150   | C    |
      | 80030   | KAFKA-REQUEST | 150   | P    |
      | 00037   | KAFKA-REQUEST | 150   | C    |
      | 00037   | KAFKA-REQUEST | 150   | P    |
      | 80061   | KAFKA-REQUEST | 150   | C    |
      | 80061   | KAFKA-REQUEST | 150   | P    |

  Scenario Outline: Negative - I send an OB message and verify Manual risk adjustment scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Manual Risk Adjustment" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | expected      | value | Type |
      | 80026   | KAFKA-REQUEST | 0     | C    |
      | 80026   | KAFKA-REQUEST | 0     | P    |
      | 80007   | KAFKA-REQUEST | 0     | C    |
      | 80007   | KAFKA-REQUEST | 0     | P    |
      | 80031   | KAFKA-REQUEST | 0     | C    |
      | 80031   | KAFKA-REQUEST | 0     | P    |
      | 00038   | KAFKA-REQUEST | 0     | C    |
      | 00038   | KAFKA-REQUEST | 0     | P    |
      | 80030   | KAFKA-REQUEST | 0     | C    |
      | 80030   | KAFKA-REQUEST | 0     | P    |
      | 00037   | KAFKA-REQUEST | 0     | C    |
      | 00037   | KAFKA-REQUEST | 0     | P    |
      | 80061   | KAFKA-REQUEST | 0     | C    |
      | 80061   | KAFKA-REQUEST | 0     | P    |