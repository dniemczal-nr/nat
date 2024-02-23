#mvn clean verify -Dtags="@139" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@139
@NetReveal
@AmlCaseNetworkScreen
@AML

Feature: 139 AML Case Network Screen

  Background:
    Given I open NetReveal Environment

  @139-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 139-1 Verify that the "<User>" user can access the AML Case Network screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Network"
    Then I assert that screen ID of the page contains: "EIM__Case_KeyLines"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |