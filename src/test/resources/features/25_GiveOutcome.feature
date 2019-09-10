#mvn clean verify -Dtags="@25" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@25
@OutcomeSection
@WLM
@RealTime
@SWIFT
@Screens

Feature: 25 Give Outcome

  Background:
    Given I open NetReveal Environment

  @25-1
  @OutcomeDropdown
  @Positive
  @TssLevel1
  @ignore
  @NetReveal
  @P2
  @EBE000320-626
  Scenario Outline: 25-1 Verify that Outcome content for <User> contains ONLY required entries
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | New                    |
    And I open the first not locked alert from the search results list
    Then I can see Outcome section on Alert Details screen
    And I can see that outcome content contains only following entries:
      | NSI - Vessel not Individual   |
      | NSI - Individual mismatch     |
      | NSI - Location not individual |
      | NSI - Date of Birth Mismatch  |
      | NSE - Full name mismatch      |
      | NSE - Vessel not entity       |
      | NSE - Individual not entity   |
      | NSE - Location not entity     |
      | NSV - Individual not Vessel   |
      | NSV - Entity not Vessel       |
      | NSV - Location not Vessel     |
      | NSV - Vessel Mismatch         |
      | NSL - Individual not Location |
      | NSL - Location mismatch       |
      | Escalate to L2                |
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @25-2
  @WorkflowLevel1
  @Negative/Positive
  @ActionRelease
  @TssLevel1
  @ignore
  @NetReveal
  @P2
  @EBE000320-627
  Scenario Outline: Verify that Release action can be performed only when all outcomes are given
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | New                    |
      | Message ID             | EBE000320-626#4Matches |
    And I open the first not locked alert from the search results list
    Then I can see Outcome section on Alert Details screen
    And I provide following outcomes <Outcomes> and I assure that "<Action>" action cannot be performed for each outcome except the last:
    And I go to Audit Log tab
    And I can see following outcomes <Outcomes> in Reason column
    And I note down opened alertID
    When I go to EIM: screen by clicking on "<Action>" button
    And I select Get next alert Action on Save and save changes
    Then The alert I've changed the status for is in status "<Status After>"
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Action   | Status After     | Outcomes                                                                                                            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Release  | Review Requested | NSI - Vessel not Individual, NSI - Individual mismatch, NSI - Location not individual, NSI - Date of Birth Mismatch |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Release  | Review Requested | NSE - Full name mismatch, NSE - Vessel not entity, NSE - Individual not entity, NSE - Location not entity           |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Release  | Review Requested | NSV - Individual not Vessel, NSV - Entity not Vessel, NSV - Location not Vessel, NSV - Vessel Mismatch              |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Release  | Review Requested | NSL - Individual not Location, NSL - Location mismatch, NSL - Individual not Location, NSL - Location mismatch      |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2                                                      |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2                                                      |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2                                                      |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2                                                      |

      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Release  | Review Requested | NSI - Vessel not Individual, NSI - Individual mismatch, NSI - Location not individual, NSI - Date of Birth Mismatch |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Release  | Review Requested | NSE - Full name mismatch, NSE - Vessel not entity, NSE - Individual not entity, NSE - Location not entity           |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Release  | Review Requested | NSV - Individual not Vessel, NSV - Entity not Vessel, NSV - Location not Vessel, NSV - Vessel Mismatch              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Release  | Review Requested | NSL - Individual not Location, NSL - Location mismatch, NSL - Individual not Location, NSL - Location mismatch      |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2                                                      |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2                                                      |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2                                                      |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2

      | WLM Real-Time L1 Investigator 4-eyes Required | Release  | Review Requested | NSI - Vessel not Individual, NSI - Individual mismatch, NSI - Location not individual, NSI - Date of Birth Mismatch |
      | WLM Real-Time L1 Investigator 4-eyes Required | Release  | Review Requested | NSE - Full name mismatch, NSE - Vessel not entity, NSE - Individual not entity, NSE - Location not entity           |
      | WLM Real-Time L1 Investigator 4-eyes Required | Release  | Review Requested | NSV - Individual not Vessel, NSV - Entity not Vessel, NSV - Location not Vessel, NSV - Vessel Mismatch              |
      | WLM Real-Time L1 Investigator 4-eyes Required | Release  | Review Requested | NSL - Individual not Location, NSL - Location mismatch, NSL - Individual not Location, NSL - Location mismatch      |
      | WLM Real-Time L1 Investigator 4-eyes Required | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2                                                      |
      | WLM Real-Time L1 Investigator 4-eyes Required | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2                                                      |
      | WLM Real-Time L1 Investigator 4-eyes Required | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2                                                      |
      | WLM Real-Time L1 Investigator 4-eyes Required | Escalate | Pending 2        | Escalate to L2, Escalate to L2, Escalate to L2, Escalate to L2

