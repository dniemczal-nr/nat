#mvn clean verify -Dtags="@131" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@131
@NetReveal
@AmlAlertNetworkScreen
@AML

Feature: 131 AML Alert Network Screen

  Background:
    Given I open NetReveal Environment

  @131-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 131-1 Verify that the "<User>" user can access the AML Alert Network screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Network"
    Then I assert that screen ID of the page contains: "EIM__Alert_KeyLines"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |