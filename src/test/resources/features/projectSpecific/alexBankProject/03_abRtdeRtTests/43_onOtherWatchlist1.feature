#mvn clean verify -Dcucumber.filter.tags="@43onOtherWatchlist" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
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
      | orgUnit    | expected      | value | Type | oowFlag |
      | ALEXBANKCB | KAFKA-REQUEST | 55000 | C    | Yes     |
      | ALEXBANKCB | KAFKA-REQUEST | 55000 | P    | Yes     |
      | ALEXBANKCB | KAFKA-REQUEST | 0     | C    | No      |
      | ALEXBANKCB | KAFKA-REQUEST | 0     | P    | No      |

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
      | orgUnit    | expected      | value | Type | oowFlag |
      | ALEXBANKCB | KAFKA-REQUEST | 55000 | C    | Yes     |
      | ALEXBANKCB | KAFKA-REQUEST | 55000 | P    | Yes     |
      | ALEXBANKCB | KAFKA-REQUEST | 0     | C    | No      |
      | ALEXBANKCB | KAFKA-REQUEST | 0     | P    | No      |