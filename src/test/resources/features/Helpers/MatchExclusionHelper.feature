#mvn clean verify -Dtags="@DisclosureHelper" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Feature file to create match exclusion rules

Feature: Match exclusion rules helper

  @MEHelperCreateSetAndRule
  Scenario Outline: Create match exclusion set and add rule
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I create match exclusion rule set and save its name on Match Exclusion Rules screen:
      | field       | value         |
      | Name        | <ME set name> |
      | Description | test          |
      | Org Unit    | <Org unit>    |
      | Domain      | <Domain>      |
      | Enabled     | Yes           |
    And I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:
      | field                | value                  |
      | Name                 | <ME rule name>         |
      | Match Exclusion Term | <Match Exclusion Term> |
      | List                 | <List>                 |
      | List Index           | <List Index>           |
      | List Entity ID       | <List Entity ID>       |
      | Watchlist Expression | <Watchlist Expression> |
      | Data Source          | <Data Source>          |
      | Data Source Field    | <Data Source Field>    |
    And I am on Main Menu
    And I log out

    Examples:
      | ME set name             | Org unit | Domain                 | ME rule name          | Match Exclusion Term | List        | Data Source | Data Source Field | List Index                    | List Entity ID | Watchlist Expression |
      | Set for: EBE000320-3244 | Shared   | Filtering Transactions | EBE000320-3244 Rule 1 | Vojislav Seselj      | FACTIVA PFA | SWIFT_MX    | creditor_name     | tss_global_sanctions_ind_name | *              | Vojislav Seselj      |

  @MEHelperAddRuleToSet
  Scenario Outline: Add rule to existing match exclusion set
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I open match exclusion rule set with name "<ME rule set name>" on Match Exclusion Rules screen
    And I add new rule to selected match exclusion rule set on Match Exclusion Rules screen:
      | field                | value                  |
      | Name                 | <ME rule name>         |
      | Match Exclusion Term | <Match Exclusion Term> |
      | List                 | <List>                 |
      | List Index           | <List Index>           |
      | List Entity ID       | <List Entity ID>       |
      | Watchlist Expression | <Watchlist Expression> |
    And I am on Main Menu
    And I log out

    Examples:
      | ME rule set name        | ME rule name          | Match Exclusion Term | List        | List Index                    | List Entity ID | Watchlist Expression |
      | Set for: EBE000320-3244 | EBE000320-3244 Rule 2 | Milorad Dodik        | FACTIVA PFA | tss_global_sanctions_ind_name | *              | Milorad Dodik        |
      | Set for: EBE000320-3244 | EBE000320-3244 Rule 3 | Spiro Butka          | FACTIVA PFA | tss_global_sanctions_ind_name | *              | Spiro Butka          |

  @MEHelperEditRule
  Scenario Outline: Edit rule in existing match exclusion set
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I open match exclusion rule set with name "<ME rule set name>" on Match Exclusion Rules screen
    And I open match exclusion rule with name "<Rule name>" on Match Exclusion Rules screen
    Then I edit rule in match exclusion rule set on Match Exclusion Rules screen:
      | field       | value         |
      | Save action | <Save action> |
    And I am on Main Menu
    And I log out

    Examples:
      | ME rule set name        | Rule name             | Save action                 |
      | Set for: EBE000320-3244 | EBE000320-3244 Rule 2 | Save Exclusion but no Alert |
      | Set for: EBE000320-3244 | EBE000320-3244 Rule 3 | Save Exclusion but no Alert |
