#mvn clean verify -Dcucumber.filter.tags="@001_QueuingAndRouting" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@screen
@P2
@001_QueuingAndRouting
@DNBPLATMIG-4625

Feature: Queuing and Routing

  Background:
    Given I open NetReveal Environment

  @DNBPLATMIG-4625
      # validation part
  Scenario Outline: Manage Queues
    When I log into NetReveal as "<user>"
    Then I am on Main Menu
    When I open menu item: "Administration->Queuing and Routing->Manage Queues"
    And I select value: "WL Trx Alert" from dropdown list with name: "CM_ENTITY_ID"
    And I click button with label: "Search"
    And I click on link with text: "Real Time Investigator Cut Off Queue"
    Then I validate Define Sort Order Table on Queue Definition Page
      | FIELD               | ASCENDING-DESCENDING | ORDER |
      | CurrencyCutOffScore | Ascending            | 1     |
      | TxnAmount           | Descending           | 2     |

    Examples:
      | user  |
      | admin |