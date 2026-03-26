#mvn clean verify -Dcucumber.filter.tags="@45pepType" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@45pepType

Feature: Testing WLM PEP Type risk scenario

  Scenario Outline: I onboard customer, then verify WLM PEP type risk scenario through ODD RT request
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with saved ID
    And I select the first available Customer on Customers Page
    And I adjust PEP flag with "Yes"
    And I adjust PEP type flag with "<pepType>"
    And I adjust "RequestType" factor with "ODD"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "WLM PEP Type Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | expected      | value | Type | pepType       |
      | 80026   | KAFKA-REQUEST | 55000 | P    | International |
      | 80026   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 80026   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 80007   | KAFKA-REQUEST | 55000 | P    | International |
      | 80007   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 80007   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 80031   | KAFKA-REQUEST | 55000 | P    | International |
      | 80031   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 80031   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 00038   | KAFKA-REQUEST | 55000 | P    | International |
      | 00038   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 00038   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 80030   | KAFKA-REQUEST | 55000 | P    | International |
      | 80030   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 80030   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 00037   | KAFKA-REQUEST | 55000 | P    | International |
      | 00037   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 00037   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 80061   | KAFKA-REQUEST | 55000 | P    | International |
      | 80061   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 80061   | KAFKA-REQUEST | 55000 | P    | Domestic      |

  Scenario Outline: I send an OB message and verify On other watchlist scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with saved ID
    And I select the first available Customer on Customers Page
    And I adjust PEP flag with "Yes"
    And I adjust PEP type flag with "<pepType>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "WLM PEP Type Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | expected      | value | Type | pepType       |
      | 80026   | KAFKA-REQUEST | 55000 | P    | International |
      | 80026   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 80026   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 80007   | KAFKA-REQUEST | 55000 | P    | International |
      | 80007   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 80007   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 80031   | KAFKA-REQUEST | 55000 | P    | International |
      | 80031   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 80031   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 00038   | KAFKA-REQUEST | 55000 | P    | International |
      | 00038   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 00038   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 80030   | KAFKA-REQUEST | 55000 | P    | International |
      | 80030   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 80030   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 00037   | KAFKA-REQUEST | 55000 | P    | International |
      | 00037   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 00037   | KAFKA-REQUEST | 55000 | P    | Domestic      |
      | 80061   | KAFKA-REQUEST | 55000 | P    | International |
      | 80061   | KAFKA-REQUEST | 0     | C    | Domestic      |
      | 80061   | KAFKA-REQUEST | 55000 | P    | Domestic      |
