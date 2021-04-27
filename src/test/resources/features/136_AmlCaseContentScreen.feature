#mvn clean verify -Dtags="@136" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@136
@NetReveal
@AmlCaseContentScreen
@AML

Feature: 136 AML Case Content Screen

  Background:
    Given I open NetReveal Environment

  @136-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 136-1 Verify that the "<User>" user can access the AML Case Content screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Content"
    Then I assert that screen ID of the page contains: "NORD_EIM_Case_Content"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @136-2
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 136-2 Verify that the "<User>" user can access the "<Tab>" tab on the AML Case Content screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Content"
    Then I assert that screen ID of the page contains: "NORD_EIM_Case_Content"
    When I click on tab with label: "<Tab>"
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab            |
      | AML Read-Only Nordea Bank group | Disclosures    |
      | AML Read-Only Nordea Bank group | Attached Files |
      | AML Read-Only Nordea Bank group | Notes          |
      | AML Read-Only Nordea Bank group | Email          |
      | AML Read-Only Nordea Bank group | Correspondence |
      | AML Read-Only Nordea Bank group | Commentary     |

  @136-3
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 136-3 Verify that the "<User>" user cannot see the "<Action>" action button under the "<Tab>" tab on the AML Case Content screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Content"
    And I click on tab with label: "<Tab>"
    Then I assert that I cannot see the "<Action>" action button on the AML Case Content screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab            | Action                     |
      | AML Read-Only Nordea Bank group | Attached Files | Attach File                |
      | AML Read-Only Nordea Bank group | Notes          | Add a New Note to the Case |
      | AML Read-Only Nordea Bank group | Correspondence | Send to Associated Party   |
      | AML Read-Only Nordea Bank group | Correspondence | Send to Customer           |
      | AML Read-Only Nordea Bank group | Commentary     | Add a New Note to the Case |
      | AML Read-Only Nordea Bank group | Commentary     | Send Notification          |
      | AML Read-Only Nordea Bank group | Commentary     | Send Email                 |

  @136-4
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @SendEmailAction
    @ActionUnavailable
  Scenario Outline: 136-4 Verify that the "<User>" user cannot perform the "Send email" action under the "Email" tab on the AML Case Content screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Content"
    And I click on tab with label: "Email"
    And I click on the "Send email" action button on the AML Case Content screen
    Then I assert that I cannot see the "Send" action button on the AML Case Content screen
    And I click on the "Close" action button on the AML Case Content screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |