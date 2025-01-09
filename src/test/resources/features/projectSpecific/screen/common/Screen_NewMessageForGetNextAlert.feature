@all
@screen
@P2
@Common_NewMessageForGetNextAlert
Feature: [Queuing and Routing] New message for Get Next Alert if User is not subscribed to any Queue.

  Background:
    Given I open environment

  @DNBPLATMIG-6614
  Scenario Outline: Check for warning message
    When I log into application by login: "<user>" and password: "<password>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    And I see message with text: "CFG-71537 - User not subscribed to any Alert queues."

    Examples:
      | user  | password |
      | admin | password |