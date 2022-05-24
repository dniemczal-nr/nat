#mvn clean verify -Dtags="@103" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@103
@NetReveal
@WLM
@TextNormalizationRuleSetsScreen

Feature: 103 Text Normalization Rule Sets Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @103-1
  @Permissions
  @RebuildIndexesAction
  @Positive
  @Functional
  @P3
  Scenario Outline: 103-1 Verify that a user with the <User Role> role can perform the Rebuild Indexes action on the Text Normalization Rule Sets screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Rule Sets"
    And I perform the Rebuild Indexes action on the Text Normalization Rule Sets screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @EBE000320-3429
    Examples:
      | User Role                     |
      | Match Exclusion Administrator |

  @ignore
  @103-2
  @Permissions
  @Visibility
  @Positive
  @Functional
  @P3
  Scenario Outline: 103-2 Verify that a user with the <User Role> role can see the <Action> action button on the Text Normalization Rule Sets screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Rule Sets"
    Then I assert that I see the "<Action>" action button on the Text Normalization Rule Sets screen
    And I am on Main Menu
    And I log out

  @EBE000320-3429
    Examples:
      | User Role                          | Action                |
      | Match Exclusion Administrator Role | Import Rule Sets      |
      | Match Exclusion Administrator Role | Export Rule Sets      |
      | Match Exclusion Administrator Role | Rebuild Indexes       |
      | Match Exclusion Administrator Role | Add Global Rule Set   |
      | Match Exclusion Administrator Role | Add Specific Rule Set |