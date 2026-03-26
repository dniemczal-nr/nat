#mvn clean verify -Dcucumber.filter.tags="@46sanctionedFlag" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@46sanctionedFlag

Feature: Testing Sanctioned risk scenario

  Scenario Outline: I onboard customer, then verify WLM Sanctioned risk scenario through ODD RT request
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with saved ID
    And I select the first available Customer on Customers Page
    And I adjust sanctioned flag with "<sncFlag>"
    And I adjust "RequestType" factor with "ODD"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "WLM Sanctioned Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | expected      | value  | Type | sncFlag |
      | 80026   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80026   | KAFKA-REQUEST | 0      | P    | No      |
      | 80026   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80026   | KAFKA-REQUEST | 0      | C    | No      |
      | 80007   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80007   | KAFKA-REQUEST | 0      | P    | No      |
      | 80007   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80007   | KAFKA-REQUEST | 0      | C    | No      |
      | 80031   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80031   | KAFKA-REQUEST | 0      | P    | No      |
      | 80031   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80031   | KAFKA-REQUEST | 0      | C    | No      |
      | 00038   | KAFKA-REQUEST | 150000 | P    | Yes     |
      | 00038   | KAFKA-REQUEST | 0      | P    | No      |
      | 00038   | KAFKA-REQUEST | 150000 | C    | Yes     |
      | 00038   | KAFKA-REQUEST | 0      | C    | No      |
      | 80030   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80030   | KAFKA-REQUEST | 0      | P    | No      |
      | 80030   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80030   | KAFKA-REQUEST | 0      | C    | No      |
      | 00037   | KAFKA-REQUEST | 150000 | P    | Yes     |
      | 00037   | KAFKA-REQUEST | 0      | P    | No      |
      | 00037   | KAFKA-REQUEST | 150000 | C    | Yes     |
      | 00037   | KAFKA-REQUEST | 0      | C    | No      |
      | 80061   | KAFKA-REQUEST | 150000 | P    | Yes     |
      | 80061   | KAFKA-REQUEST | 0      | P    | No      |
      | 80061   | KAFKA-REQUEST | 150000 | C    | Yes     |
      | 80061   | KAFKA-REQUEST | 0      | C    | No      |

  Scenario Outline: I onboard customer, then verify WLM Sanctioned risk scenario through ODD RT request
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with saved ID
    And I select the first available Customer on Customers Page
    And I adjust sanctioned flag with "<sncFlag>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "WLM Sanctioned Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | expected      | value  | Type | sncFlag |
      | 80026   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80026   | KAFKA-REQUEST | 0      | P    | No      |
      | 80026   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80026   | KAFKA-REQUEST | 0      | C    | No      |
      | 80007   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80007   | KAFKA-REQUEST | 0      | P    | No      |
      | 80007   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80007   | KAFKA-REQUEST | 0      | C    | No      |
      | 80031   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80031   | KAFKA-REQUEST | 0      | P    | No      |
      | 80031   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80031   | KAFKA-REQUEST | 0      | C    | No      |
      | 00038   | KAFKA-REQUEST | 150000 | P    | Yes     |
      | 00038   | KAFKA-REQUEST | 0      | P    | No      |
      | 00038   | KAFKA-REQUEST | 150000 | C    | Yes     |
      | 00038   | KAFKA-REQUEST | 0      | C    | No      |
      | 80030   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80030   | KAFKA-REQUEST | 0      | P    | No      |
      | 80030   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80030   | KAFKA-REQUEST | 0      | C    | No      |
      | 00037   | KAFKA-REQUEST | 150000 | P    | Yes     |
      | 00037   | KAFKA-REQUEST | 0      | P    | No      |
      | 00037   | KAFKA-REQUEST | 150000 | C    | Yes     |
      | 00037   | KAFKA-REQUEST | 0      | C    | No      |
      | 80061   | KAFKA-REQUEST | 150000 | P    | Yes     |
      | 80061   | KAFKA-REQUEST | 0      | P    | No      |
      | 80061   | KAFKA-REQUEST | 150000 | C    | Yes     |
      | 80061   | KAFKA-REQUEST | 0      | C    | No      |
