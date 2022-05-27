#mvn clean verify -Dtags="@75" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@75
@BasePlat
@NetReveal
@LockManagerScreen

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
      | field                  | value                  |
      | Created Between (From) | 01/01/2010             |
      | Organization Unit      | <Org unit>             |
      | Type/Sub-Type          | Filtering Transactions |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I delete all cookies from browser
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

    @75-1-1
    @EBE000320-2277
    Examples:
      | User  | Org unit            |
      | Admin | Nordea Bank Denmark |

    @EBE000320-1630
    Examples:
      | User               | Org unit            |
      | L1 Supervisor Role | Nordea Bank Denmark |
      | L2 Supervisor Role | Nordea Bank Denmark |
      | L3 Supervisor Role | Nordea Bank Denmark |

    @EBE000320-1652
    @EBE000320-2277
    Examples:
      | User                                             | Org unit             |
      | L1 TSS Supervisor DK group                       | Nordea Bank Denmark  |
      | L2 TSS Supervisor DK group                       | Nordea Bank Denmark  |
      | L3 TSS Supervisor DK group                       | Nordea Bank Denmark  |
      | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai |
      | L3 TSS International Units Investigator GB group | Nordea Bank London   |

  @75-2
    @ignore
    @Functional
    @Positive
    @Permissions
    @FilterLockedEntities
    @UnlockEntities
  Scenario Outline: 75-2 Verify that the "<User>" user can filter locked entities by user login value, and perform the "Unlock Entities" action on selected entities
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I filter locked entities by user login: "<User Login>" on the Lock Manager screen
    Then I assert that all locked entities contain the "<User Login>" value in the Locked by User column on the Lock Manager screen
    When I select all locked entities on the Lock Manager screen
    And I provide and submit a workflow on Lock Manager screen:
      | field            | value           |
      | Workflow Action  | Unlock Entities |
      | Workflow Comment | Test Comment    |
    Then I assert that I see "CFG-20009 - Workflow action completed." success message
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3672
    Examples:
      | User               | User Login                     |
      | L1 Supervisor Role | qa_wf_l1_investigator          |
      | L2 Supervisor Role | qa_wf_l2_investigator          |
      | L3 Supervisor Role | qa_wf_l3_sanction_investigator |