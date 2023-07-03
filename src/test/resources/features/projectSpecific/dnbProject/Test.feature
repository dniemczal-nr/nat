#mvn clean verify -Dcucumber.filter.tags="@Test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# DRAFT FOR FEATURE FILES

@Test

Feature: Template feature

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    And I get and store NetReveal users data from DB
    Examples:
      | user  |
      | admin |

    @DNBPLATMIG-4625
      # not ready
  Scenario Outline: -
    When I log into NetReveal as "<user>"
    Then I am on Main Menu
    When I open menu item: "Administration->Queuing and Routing->Manage Queues"
    And I select value: "WL Trx Alert" from dropdown list with name: "CM_ENTITY_ID"
    And I click button with label: "Search"
    And I click on link with text: "Real Time Investigator Cut Off Queue"
    Then I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | VALUE | CM_ENTITY_FIELD_ID |
    Examples:
      | user  |
      | admin |