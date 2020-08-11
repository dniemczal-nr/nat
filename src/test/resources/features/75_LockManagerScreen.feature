#mvn clean verify -Dtags="@75" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@75
@BasePlat
@NetReveal

Feature: 75 Lock Manager Screen

  Background:
    Given I open NetReveal Environment

  @75-1
  @ignore
  @NetReveal
  @P1
  @Permissions
  @Positive
  Scenario Outline: 75-1 Verify that "<User>" can unlock entity
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I open new browser tab
    And I switch to "1" browser tab
    And I open NetReveal Environment
    And I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I check first checkbox on Lock Manager screen
    And I provide and submit a workflow on Lock Manager screen:
      | field            | value           |
      | Workflow Action  | Unlock Entities |
      | Workflow Comment | Test Comment    |
    Then I assert that I see "CFG-20009 - Workflow action completed." success message
    And I am on Main Menu
    And I log out
    And I close browser tab
    And I switch to "0" browser tab
    And I am on Main Menu
    And I log out

  @75-1-1
    Examples:
      | User  |
      | Admin |

  @EBE000320-1630
    Examples:
      | User              |
      | TSS L1 Supervisor |
      | TSS L2 Supervisor |
      | TSS L3 Supervisor |

  @EBE000320-1652
    Examples:
      | User                                      |
      | TSS L1 Supervisor DK group                |
      | TSS L2 Supervisor DK group                |
      | TSS L3 Supervisor DK group                |
      | International Units Investigator CN group |
      | International Units Investigator GB group |
