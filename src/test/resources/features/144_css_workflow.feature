#mvn clean verify -Dtags="@2023" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=44


@Css
@CssL3User
@Sanity
@Sanity144
@EBE000320-7071
@EbBE00320-7073

Feature: 144 CSS Workflow actions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 144 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I switch to CSS Watchlist Manager view on All Alerts page
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2023      |
      | Alert Source           | Batch           |
      | Type/Sub-Type          | Sanctions & PEP |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I filter results by "Business Area" column with "B1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
    And I perform the "<Key action>" key action on the CSS Alert Details Screen
    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that latest entry in the Audit Log contains the following data on the CSS Alert Details screen:
      | Action       | From Status     | To Status      |
      | <Key action> | <Status Before> | <Status After> |
    And I am on Main Menu
    And I log out

    @Css
    @CssL3User
    @Sanity
    @Sanity144
    @EBE000320-7071
    @EbBE00320-7073
    Examples:
      | User Role | Status Before | Key action | Outcome        | Status After | Action Comment Section |
      | admin     | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | admin     | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |


  @Css
    @CssL3User
    @Sanity
    @Sanity144-1
    @EBE000320-7071
    @EbBE00320-7073

  Scenario Outline: 144 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I switch to CSS Watchlist Manager view on All Alerts page
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2023      |
      | Alert Source           | Batch           |
      | Type/Sub-Type          | Sanctions & PEP |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I filter results by "Business Area" column with "B1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
    And I perform the "<Key action>" key action on the CSS Alert Details Screen
    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that latest entry in the Audit Log contains the following data on the CSS Alert Details screen:
      | Action       | From Status     | To Status      |
      | <Key action> | <Status Before> | <Status After> |
    And I am on Main Menu
    And I log out

    @Css
    @CssL3User
    @Sanity
    @Sanity144-1
    @EBE000320-7071
    @EbBE00320-7073
    Examples:
      | User Role | Status Before | Key action | Outcome        | Status After | Action Comment Section |
      | admin     | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | admin     | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |


    @Css
    @CssL3User
    @Sanity
    @Sanity144-2
    @EBE000320-7071
    @EbBE00320-7073
  Scenario Outline: 144 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I switch to CSS Watchlist Manager view on All Alerts page
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2023      |
      | Alert Source           | Batch           |
      | Type/Sub-Type          | Sanctions & PEP |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I filter results by "Business Area" column with "B1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
    And I perform the "<Key action>" key action on the CSS Alert Details Screen
    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that latest entry in the Audit Log contains the following data on the CSS Alert Details screen:
      | Action       | From Status     | To Status      |
      | <Key action> | <Status Before> | <Status After> |
    And I am on Main Menu
    And I log out

    @Css
    @CssL3User
    @Sanity
    @Sanity144-2
    @EBE000320-7071
    @EbBE00320-7073
    Examples:
      | User Role | Status Before                 | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
            ##Request Information flow
      | admin     | L3 Pending                    | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
      | admin     | L3 Awaiting Information       | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
      | admin     | L3 Pending                    | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
      | admin     | L3 Awaiting Advice            | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow - three audit log entrys issue
      | admin     | L3 Pending                    | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
      | admin     | L3 Pending                    | Freeze                    | Sanctions: Freeze - EU Sanctions                           | L3 Freeze Instruction         | Comment without email    |
      | admin     | L3 Freeze Instruction         | Freeze Response Received  |                                                            | L3 Freeze Response Received   | Comment and save         |
      | admin     | L3 Freeze Response Received   | Confirm Freeze            |                                                            | L3 Freeze Confirmed           | Comment with list choice |
            #Exit flow
      | admin     | L3 Pending                    | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
      | admin     | L3 Exit Instruction           | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
      | admin     | L3 Exit Response Received     | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
            #Restrict flow
      | admin     | L3 Pending                    | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
      | admin     | L3 Restrict Instruction       | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
      | admin     | L3 Restrict Response Received | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Close flow
      | admin     | L3 Pending                    | Close                     | Sanctions: Pass - False Positive                           | L3 Closed                     | Comment and save         |
            #Request Review flow
      | admin     | L3 Pending                    | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | admin     | L3 Review Requested           | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |