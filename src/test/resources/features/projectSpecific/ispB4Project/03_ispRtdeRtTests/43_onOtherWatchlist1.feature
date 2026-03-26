#mvn clean verify -Dcucumber.filter.tags="@43onOtherWatchlist" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@43onOtherWatchlist

Feature: Testing On other watchlist risk scenario

  Scenario Outline: I onboard customer, then verify On other watchlist scenario through ODD RT request
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with saved ID
    And I select the first available Customer on Customers Page
    And I adjust On Other Watchlist flag with "<oowFlag>"
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I adjust "RequestType" factor with "ODD"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "On Other Watch List 1 Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | expected      | value  | Type | oowFlag |
      | 80026   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80026   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80026   | KAFKA-REQUEST | 0      | C    | No      |
      | 80026   | KAFKA-REQUEST | 0      | P    | No      |
      | 80007   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80007   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80007   | KAFKA-REQUEST | 0      | C    | No      |
      | 80007   | KAFKA-REQUEST | 0      | P    | No      |
      | 80031   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80031   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80031   | KAFKA-REQUEST | 0      | C    | No      |
      | 80031   | KAFKA-REQUEST | 0      | P    | No      |
#      | 00038   | KAFKA-REQUEST | 55000 | C    | Yes     |
#      | 00038   | KAFKA-REQUEST | 55000 | P    | Yes     |
#      | 00038   | KAFKA-REQUEST | 0     | C    | No      |
#      | 00038   | KAFKA-REQUEST | 0     | P    | No      |
      | 80030   | KAFKA-REQUEST | 0      | C    | Yes     |
      | 80030   | KAFKA-REQUEST | 0      | P    | Yes     |
      | 80030   | KAFKA-REQUEST | 0      | C    | No      |
      | 80030   | KAFKA-REQUEST | 0      | P    | No      |
#      | 00037   | KAFKA-REQUEST | 55000 | C    | Yes     |
#      | 00037   | KAFKA-REQUEST | 55000 | P    | Yes     |
#      | 00037   | KAFKA-REQUEST | 0     | C    | No      |
#      | 00037   | KAFKA-REQUEST | 0     | P    | No      |
      | 80061   | KAFKA-REQUEST | 150000 | C    | Yes     |
      | 80061   | KAFKA-REQUEST | 150000 | P    | Yes     |
      | 80061   | KAFKA-REQUEST | 0      | C    | No      |
      | 80061   | KAFKA-REQUEST | 0      | P    | No      |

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
    And I adjust On Other Watchlist flag with "<oowFlag>"
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "On Other Watch List 1 Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | expected      | value  | Type | oowFlag |
      | 80026   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80026   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80026   | KAFKA-REQUEST | 0      | C    | No      |
      | 80026   | KAFKA-REQUEST | 0      | P    | No      |
      | 80007   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80007   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80007   | KAFKA-REQUEST | 0      | C    | No      |
      | 80007   | KAFKA-REQUEST | 0      | P    | No      |
      | 80031   | KAFKA-REQUEST | 55000  | C    | Yes     |
      | 80031   | KAFKA-REQUEST | 55000  | P    | Yes     |
      | 80031   | KAFKA-REQUEST | 0      | C    | No      |
      | 80031   | KAFKA-REQUEST | 0      | P    | No      |
      | 00038   | KAFKA-REQUEST | 150000 | C    | Yes     |
      | 00038   | KAFKA-REQUEST | 150000 | P    | Yes     |
      | 00038   | KAFKA-REQUEST | 0      | C    | No      |
      | 00038   | KAFKA-REQUEST | 0      | P    | No      |
      | 80030   | KAFKA-REQUEST | 0      | C    | Yes     |
      | 80030   | KAFKA-REQUEST | 0      | P    | Yes     |
      | 80030   | KAFKA-REQUEST | 0      | C    | No      |
      | 80030   | KAFKA-REQUEST | 0      | P    | No      |
#      | 00037   | KAFKA-REQUEST | 55000 | C    | Yes     |
#      | 00037   | KAFKA-REQUEST | 55000 | P    | Yes     |
#      | 00037   | KAFKA-REQUEST | 0     | C    | No      |
#      | 00037   | KAFKA-REQUEST | 0     | P    | No      |
#      | 80061   | KAFKA-REQUEST | 55000 | C    | Yes     |
#      | 80061   | KAFKA-REQUEST | 55000 | P    | Yes     |
#      | 80061   | KAFKA-REQUEST | 0     | C    | No      |
#      | 80061   | KAFKA-REQUEST | 0     | P    | No      |