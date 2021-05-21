#mvn clean verify -Dtags="@130" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@130
@NetReveal
@AmlAlertContentScreen
@AML

Feature: 130 AML Alert Content Screen

  Background:
    Given I open NetReveal Environment

  @130-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 130-1 Verify that the "<User>" user can access the AML Alert Content screen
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
    And I click button with label: "Content"
    Then I assert that screen ID of the page contains: "EIM_Alert_Content"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @130-2
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 130-2 Verify that the "<User>" user can access the "<Tab>" tab on the AML Alert Content screen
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
    And I click button with label: "Content"
    Then I assert that screen ID of the page contains: "EIM_Alert_Content"
    When I click on tab with label: "<Tab>"
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab            |
      | AML Read-Only Nordea Bank group | Attached Files |
      | AML Read-Only Nordea Bank group | Notes          |
      | AML Read-Only Nordea Bank group | Email          |
      | AML Read-Only Nordea Bank group | Commentary     |

  @130-3
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 130-3 Verify that the "<User>" user cannot see the "<Action>" action button under the "<Tab>" tab on the AML Alert Content screen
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
    And I click button with label: "Content"
    And I click on tab with label: "<Tab>"
    Then I assert that I cannot see the "<Action>" action button on the AML Alert Content screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab            | Action              |
      | AML Read-Only Nordea Bank group | Attached Files | Attach File         |
      | AML Read-Only Nordea Bank group | Notes          | Add a note to Alert |
      | AML Read-Only Nordea Bank group | Commentary     | Add a note to Alert |
      | AML Read-Only Nordea Bank group | Commentary     | Send Notification   |
      | AML Read-Only Nordea Bank group | Commentary     | Send Email          |

  @130-4
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @SendEmailAction
    @ActionUnavailable
  Scenario Outline: 130-4 Verify that the "<User>" user cannot perform the "Send email" action under the "Email" tab on the AML Alert Content screen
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
    And I click button with label: "Content"
    And I click on tab with label: "Email"
    And I click on the "Send email" action button on the AML Alert Content screen
    Then I assert that I cannot see the "Send" action button on the AML Alert Content screen
    And I click on the "Close" action button on the AML Alert Content screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |