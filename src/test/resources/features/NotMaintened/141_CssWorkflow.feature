#mvn clean verify -Dtags="@141" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=44
#
#@CSSWorkflowFull
#@FullWorkflowTag
#@Css
#@CssUser
#@CssSanity
#@141
#@Sanity
#@Sanity141
#@EBE000320-7071
#@EbBE00320-7073
#@Batch
#
#Feature: 141 CSS Workflow actions
#
#  Background:
#    Given I open NetReveal Environment
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2
#
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    Then I open menu item: "Administration->Authentication->Users"
#    And I check if the "qa_l1_css_investigator" is active
#    And I am on Main Menu
#    And I log out
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                |
#      | Created Between (From) | 01/01/2023           |
#      | Alert Source           | Batch                |
#      | Type/Sub-Type          | Sanctions & PEP      |
#      | Active/Inactive        | Active               |
#      | Status                 | <Status Before>      |
#      | Check Reason           | css_g_sanc_ent_alias |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUser
#    @CssSanity
#    @CssL1User
#    @Sanity
#    @Sanity141
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role           | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |

#  @CssUser
#    @CssSanity
#    @CssL2User
#    @Sanity
#    @Sanity141-1
#    @EBE000320-7071
#    @EBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                |
#      | Created Between (From) | 01/01/2023           |
##      | Data Source            | Customer        |
#      | Alert Source           | Batch                |
#      | Type/Sub-Type          | Sanctions & PEP      |
#      | Active/Inactive        | Active               |
#      | Status                 | <Status Before>      |
#      | Check Reason           | css_g_sanc_ent_alias |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
##    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUser
#    @CssSanity
#    @CssL2User
#    @Sanity
#    @Sanity141-1
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before                 | Key action                 | Outcome                                                    | Status After                  | Action Comment Section  |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay   |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay    |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay    |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay    |
#      | L2 CSS Investigator          | L2 Pending                    | Escalate                   | Escalate to L3                                             | L3 Pending                    | Comment save and stay    |

#  @CssUser
#    @CssSanity
#    @CssL3User
#    @Sanity
#    @Sanity141-2
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                |
#      | Created Between (From) | 01/01/2023           |
#      | Data Source            | Customer             |
#      | Alert Source           | Batch                |
#      | Type/Sub-Type          | Sanctions & PEP      |
#      | Active/Inactive        | Active               |
#      | Status                 | <Status Before>      |
#      | Check Reason           | css_g_sanc_ent_alias |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
##    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUser
#    @CssSanity
#    @CssL3User
#    @Sanity
#    @Sanity141-2
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before                 | Key action                 | Outcome                                                    | Status After                  | Action Comment Section   |
          #Close flow
#      | L3 CSS Sanction Investigator | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
#      | L3 CSS Sanction Investigator | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
            #Assign flow
#      | L3 CSS Sanction Investigator | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
            ##Request Information flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
            #Exit flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
#      | L3 CSS Sanction Investigator | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
#            #Restrict flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Request Review flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | L3 CSS Sanction Investigator | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
           #Decline flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
#      | L3 CSS Sanction Investigator | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
            #Decline re-entry flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUser
#    @CssSanity
#    @CssL3KycUser
#    @Sanity
#    @Sanity141-3
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the<Key action> action on level 3 for Kyc user
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#      | Check Reason           | css_g_pep_name  |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssL3KycUser
#    @CssSanity
#    @Sanity
#    @Sanity141-3
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role               | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator | L3 Pending    | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |

#  @CssUserDkGroup
#    @CssL1DkGroup
#    @Sanity
#    @Sanity141-4
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2 for Dk Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserDkGroup
#    @CssL1DkGroupUser
#    @Sanity
#    @Sanity141-4
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUserDkGroup
#    @CssL2DkGroupUser
#    @Sanity
#    @Sanity141-5
#    @EBE000320-7071
#    @EBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3 for Dk Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserDkGroup
#    @CssL2DkGroupUser
#    @Sanity
#    @Sanity141-5
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS investigator DK Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator DK Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUserDkGroup
#    @CssL3DkGroupUser
#    @Sanity
#    @Sanity141-6
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3 for Dk Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUserDkGroup
#    @CssL3DkGroupUser
#    @Sanity
#    @Sanity141-6
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                             | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
          #Close flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
#      | L3 CSS Sanction Investigator DK Group | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
            #Assign flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
            ##Request Information flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator DK Group | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
            #Exit flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
#      | L3 CSS Sanction Investigator DK Group | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
#            #Restrict flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator DK Group | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Request Review flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | L3 CSS Sanction Investigator DK Group | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
           #Decline flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
#      | L3 CSS Sanction Investigator DK Group | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
            #Decline re-entry flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUserDkGroup
#    @CssL3DkGroupKycUser
#    @Sanity
#    @Sanity141-7
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc User from Dk Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#      | Check Reason           | css_g_pep_name  |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserDkGroup
#    @CssL1DkGroupKycUser
#    @Sanity
#    @Sanity141-7
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                        | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator DK Group | L3 Pending    | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator DK Group | L3 Pending    | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator DK Group | L3 Pending    | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
##      | L3 CSS KYC Investigator DK Group | L3 Pending    | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
##      | L3 CSS KYC Investigator DK Group | L3 Pending    | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
##      | L3 CSS KYC Investigator DK Group | L3 Pending    | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
##      | L3 CSS KYC Investigator DK Group | L3 Pending    | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |
#
#    @CssUserSeGroup
#    @CssL1SeGroup
#    @Sanity
#    @Sanity141-8
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2 for Se Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserSeGroup
#    @CssL1SeGroupUser
#    @Sanity
#    @Sanity141-8
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUserSeGroup
#    @CssL2SeGroupUser
#    @Sanity
#    @Sanity141-9
#    @EBE000320-7071
#    @EBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3 for Se Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserSeGroup
#    @CssL2SeGroupUser
#    @Sanity
#    @Sanity141-9
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUserSeGroup
#    @CssL3SeGroupUser
#    @Sanity
#    @Sanity141-10
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3 for Se Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUserSeGroup
#    @CssL3SeGroupUser
#    @Sanity
#    @Sanity141-10
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                             | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
#            #Close flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
#      | L3 CSS Sanction Investigator SE Group | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
            #Assign flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
            ##Request Information flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator SE Group | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
            #Exit flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
#      | L3 CSS Sanction Investigator SE Group | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
#            #Restrict flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator SE Group | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Request Review flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | L3 CSS Sanction Investigator SE Group | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
           #Decline flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
#      | L3 CSS Sanction Investigator SE Group | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
            #Decline re-entry flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUserSeGroup
#    @CssL3SeGroupKycUser
#    @Sanity
#    @Sanity141-11
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc user from Se Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#      | Check Reason           | css_g_pep_name  |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserSeGroup
#    @CssL3SeGroupKycUser
#    @Sanity
#    @Sanity141-11
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                        | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |

#  @CssUserGbGroup
#    @CssL1GbGroup
#    @Sanity
#    @Sanity141-12
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2 for Gb Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserGbGroup
#    @CssL1GbGroupUser
#    @Sanity
#    @Sanity141-12
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUserGbGroup
#    @CssL2GbGroupUser
#    @Sanity
#    @Sanity141-13
#    @EBE000320-7071
#    @EBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3 for Gb Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserGbGroup
#    @CssL2GbGroupUser
#    @Sanity
#    @Sanity141-13
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUserGbGroup
#    @CssL3GbGroupUser
#    @Sanity
#    @Sanity141-14
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3 for Gb Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUserGbGroup
#    @CssL3GbGroupUser
#    @Sanity
#    @Sanity141-14
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                             | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
#            #Close flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
#      | L3 CSS Sanction Investigator GB Group | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
            #Assign flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
            ##Request Information flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
#      | L3 CSS Sanction Investigator GB Group | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
#      | L3 CSS Sanction InvestigatorG B Group | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
#      | L3 CSS Sanction Investigator GB Group | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator GB Group | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator GB Group | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
            #Exit flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
#      | L3 CSS Sanction Investigator GB Group | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
#      | L3 CSS Sanction Investigator GB Group | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
#            #Restrict flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator GB Group | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator GB Group | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Request Review flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | L3 CSS Sanction Investigator GB Group | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
           #Decline flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
#      | L3 CSS Sanction Investigator GB Group | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
#      | L3 CSS Sanction Investigator GB Group | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
            #Decline re-entry flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUserGbGroup
#    @CssL3GbGroupKycUser
#    @Sanity
#    @Sanity141-15
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc user from Gb Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#      | Check Reason           | css_g_pep_name  |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserGbGroup
#    @CssL1GbGroupKycUser
#    @Sanity
#    @Sanity141-15
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                        | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator | L3 Pending GB Group | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending GB Group | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending GB Group | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending GB Group | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending GB Group | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending GB Group | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending GB Group | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |

#  @CssUserFiGroup
#    @CssL1FiGroup
#    @Sanity
#    @Sanity141-16
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2 for Fi Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserFiGroup
#    @CssL1FiGroupUser
#    @Sanity
#    @Sanity141-16
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUserFiGroup
#    @CssL2FiGroupUser
#    @Sanity
#    @Sanity141-17
#    @EBE000320-7071
#    @EBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3 for Fi Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserFiGroup
#    @CssL2FiGroupUser
#    @Sanity
#    @Sanity141-17
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUserFiGroup
#    @CssL3FiGroupUser
#    @Sanity
#    @Sanity141-18
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3 for Fi Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUserFiGroup
#    @CssL3FiGroupUser
#    @Sanity
#    @Sanity141-18
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                             | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
#            #Close flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
#      | L3 CSS Sanction Investigator FI Group | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
            #Assign flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
            ##Request Information flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator FI Group | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
            #Exit flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
#      | L3 CSS Sanction Investigator FI Group | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
#            #Restrict flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator FI Group | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Request Review flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | L3 CSS Sanction Investigator FI Group | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
           #Decline flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
#      | L3 CSS Sanction Investigator FI Group | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
            #Decline re-entry flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUserFiGroup
#    @CssL3FiGroupKycUser
#    @Sanity
#    @Sanity141-19
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc user from Fi Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#      | Check Reason           | css_g_pep_name  |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserFiGroup
#    @CssL1FiGroupKycUser
#    @Sanity
#    @Sanity141-19
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                        | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator | L3 Pending FI Group | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending FI Group | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending FI Group | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending FI Group | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending FI Group | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending FI Group | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending FI Group | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |

#  @CssUserNoGroup
#    @CssL1NoGroup
#    @Sanity
#    @Sanity141-20
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2 for No Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserNoGroup
#    @CssL1NoGroupUser
#    @Sanity
#    @Sanity141-20
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUserNoGroup
#    @CssL2NoGroupUser
#    @Sanity
#    @Sanity141-21
#    @EBE000320-7071
#    @EBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3 for No Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserNoGroup
#    @CssL2NoGroupUser
#    @Sanity
#    @Sanity141-21
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUserNoGroup
#    @CssL3NoGroupUser
#    @Sanity
#    @Sanity141-22
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3 for No Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUserNoGroup
#    @CssL3NoGroupUser
#    @Sanity
#    @Sanity141-22
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                             | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
#            #Close flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
#      | L3 CSS Sanction Investigator NO Group | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
            #Assign flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
            ##Request Information flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
#      | L3 CSS Sanction Investigator NO Group | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
#      | L3 CSS Sanction Investigator NO Group | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator NO Group | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator NO Group | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
            #Exit flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
#      | L3 CSS Sanction Investigator NO Group | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
#      | L3 CSS Sanction Investigator NO Group | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
#            #Restrict flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator NO Group | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator NO Group | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Request Review flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | L3 CSS Sanction Investigator NO Group | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
           #Decline flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
#      | L3 CSS Sanction Investigator NO Group | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
#      | L3 CSS Sanction Investigator NO Group | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
            #Decline re-entry flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUserNoGroup
#    @CssL3NoGroupKycUser
#    @Sanity
#    @Sanity141-23
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc user from No Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#      | Check Reason           | css_g_pep_name  |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserNoGroup
#    @CssL1NoGroupKycUser
#    @Sanity
#    @Sanity141-23
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                        | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator NO Group | L3 Pending    | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator NO Group | L3 Pending    | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator NO Group | L3 Pending    | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator NO Group | L3 Pending    | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator NO Group | L3 Pending    | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator NO Group | L3 Pending    | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator NO Group | L3 Pending    | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |

#  @CssUser
#    @141
#    @Sanity
#    @Sanity141
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUser
#    @CssL1User
#    @Sanity
#    @Sanity141
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role           | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUser
#    @CssL2User
#    @Sanity
#    @Sanity141-1
#    @EBE000320-7071
#    @EBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUser
#    @CssL2User
#    @Sanity
#    @Sanity141-1
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role           | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUser
#    @CssL3User
#    @Sanity
#    @Sanity141-2
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUser
#    @CssL3User
#    @Sanity
#    @Sanity141-2
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                    | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
#            #Close flow
#      | L3 CSS Sanction Investigator | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
#      | L3 CSS Sanction Investigator | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
            #Assign flow
#      | L3 CSS Sanction Investigator | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
            ##Request Information flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
            #Exit flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
#      | L3 CSS Sanction Investigator | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
#            #Restrict flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Request Review flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | L3 CSS Sanction Investigator | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
           #Decline flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
#      | L3 CSS Sanction Investigator | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
#      | L3 CSS Sanction Investigator | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
            #Decline re-entry flow
#      | L3 CSS Sanction Investigator | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUser
#    @CssL3KycUser
#    @Sanity
#    @Sanity141-3
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc user
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#      | Check Reason           | css_g_pep_name  |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssL3KycUser
#    @Sanity
#    @Sanity141-3
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role               | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator | L3 Pending    | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending    | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |

#  @CssUserDkGroup
#    @CssL1DkGroup
#    @Sanity
#    @Sanity141-4
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2 for Dk Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserDkGroup
#    @CssL1DkGroupUser
#    @Sanity
#    @Sanity141-4
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator DK Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUserDkGroup
#    @CssL2DkGroupUser
#    @Sanity
#    @Sanity141-5
#    @EBE000320-7071
#    @EBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3 for Dk Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserDkGroup
#    @CssL2DkGroupUser
#    @Sanity
#    @Sanity141-5
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS investigator DK Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator DK Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUserDkGroup
#    @CssL3DkGroupUser
#    @Sanity
#    @Sanity141-6
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3 for Dk Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUserDkGroup
#    @CssL3DkGroupUser
#    @Sanity
#    @Sanity141-6
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                             | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
#            #Close flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
#      | L3 CSS Sanction Investigator DK Group | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
            #Assign flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
            ##Request Information flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator DK Group | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
            #Exit flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
#      | L3 CSS Sanction Investigator DK Group | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
#            #Restrict flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator DK Group | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Request Review flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | L3 CSS Sanction Investigator DK Group | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
           #Decline flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
#      | L3 CSS Sanction Investigator DK Group | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
#      | L3 CSS Sanction Investigator DK Group | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
            #Decline re-entry flow
#      | L3 CSS Sanction Investigator DK Group | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUserDkGroup
#    @CssL3DkGroupKycUser
#    @Sanity
#    @Sanity141-7
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc User from Dk Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#      | Check Reason           | css_g_pep_name  |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserDkGroup
#    @CssL1DkGroupKycUser
#    @Sanity
#    @Sanity141-7
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                        | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator DK Group | L3 Pending    | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator DK Group | L3 Pending    | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator DK Group | L3 Pending    | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator DK Group | L3 Pending    | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator DK Group | L3 Pending    | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator DK Group | L3 Pending    | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator DK Group | L3 Pending    | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |

#  @CssUserSeGroup
#    @CssL1SeGroup
#    @Sanity
#    @Sanity141-8
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2 for Se Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserSeGroup
#    @CssL1SeGroupUser
#    @Sanity
#    @Sanity141-8
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS Investigator SE Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUserSeGroup
#    @CssL2SeGroupUser
#    @Sanity
#    @Sanity141-9
#    @EBE000320-7071
#    @EBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3 for Se Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserSeGroup
#    @CssL2SeGroupUser
#    @Sanity
#    @Sanity141-9
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator SE Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUserSeGroup
#    @CssL3SeGroupUser
#    @Sanity
#    @Sanity141-10
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3 for Se Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUserSeGroup
#    @CssL3SeGroupUser
#    @Sanity
#    @Sanity141-10
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                             | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
#            #Close flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
#      | L3 CSS Sanction Investigator SE Group | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
            #Assign flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
            ##Request Information flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator SE Group | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
            #Exit flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
#      | L3 CSS Sanction Investigator SE Group | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
#            #Restrict flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator SE Group | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Request Review flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | L3 CSS Sanction Investigator SE Group | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
           #Decline flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
#      | L3 CSS Sanction Investigator SE Group | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
#      | L3 CSS Sanction Investigator SE Group | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
            #Decline re-entry flow
#      | L3 CSS Sanction Investigator SE Group | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUserSeGroup
#    @CssL3SeGroupKycUser
#    @Sanity
#    @Sanity141-11
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc user from Se Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#      | Check Reason           | css_g_pep_name  |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserSeGroup
#    @CssL1SeGroupKycUser
#    @Sanity
#    @Sanity141-11
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                        | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator SE Group | L3 Pending    | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |

#  @CssUserGbGroup
#    @CssL1GbGroup
#    @Sanity
#    @Sanity141-12
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2 for Gb Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserGbGroup
#    @CssL1GbGroupUser
#    @Sanity
#    @Sanity141-12
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator GB Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUserGbGroup
#    @CssL2GbGroupUser
#    @Sanity
#    @Sanity141-13
#    @EBE000320-7071
#    @EBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3 for Gb Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserGbGroup
#    @CssL2GbGroupUser
#    @Sanity
#    @Sanity141-13
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator GB Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUserGbGroup
#    @CssL3GbGroupUser
#    @Sanity
#    @Sanity141-14
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3 for Gb Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUserGbGroup
#    @CssL3GbGroupUser
#    @Sanity
#    @Sanity141-14
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                             | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
##            #Close flow
#      | L3 CSS Sanction Investigator GB Group | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
##      | L3 CSS Sanction Investigator GB Group | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
#            #Assign flow
##      | L3 CSS Sanction Investigator GB Group | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
#            ##Request Information flow
##      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
##      | L3 CSS Sanction Investigator GB Group | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
#            #Request advice flow
##      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
##      | L3 CSS Sanction Investigator GB Group | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
#            #Permissible flow
##      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
#            #Freeze flow
##      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
##      | L3 CSS Sanction Investigator GB Group | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
##      | L3 CSS Sanction Investigator GB Group | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
#            #Exit flow
##      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
##      | L3 CSS Sanction Investigator GB Group | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
##      | L3 CSS Sanction Investigator GB Group | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
##            #Restrict flow
##      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
##      | L3 CSS Sanction Investigator GB Group | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
##      | L3 CSS Sanction Investigator GB Group | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
#            #Request Review flow
##      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
##      | L3 CSS Sanction Investigator GB Group | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
#           #Decline flow
##      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
##      | L3 CSS Sanction Investigator GB Group | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
##      | L3 CSS Sanction Investigator GB Group | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
#            #Decline re-entry flow
##      | L3 CSS Sanction Investigator GB Group | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |
#  @CssUserGbGroup
#    @CssL3GbGroupKycUser
#    @Sanity
#    @Sanity141-15
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc user from Gb Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#      | Check Reason           | css_g_pep_name  |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserGbGroup
#    @CssL1GbGroupKycUser
#    @Sanity
#    @Sanity141-15
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                        | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator GB Group  | L3 Pending    | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator GB Group  | L3 Pending    | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator GB Group  | L3 Pending    | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator GB Group  | L3 Pending    | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator GB Group  | L3 Pending    | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator GB Group  | L3 Pending    | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator GB Group  | L3 Pending    | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |

#  @CssUserFiGroup
#    @CssL1FiGroup
#    @Sanity
#    @Sanity141-16
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2 for Fi Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserFiGroup
#    @CssL1FiGroupUser
#    @Sanity
#    @Sanity141-16
#    @EBE000320-7071
#    @EbBE00320-7073
#    @Batch
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator FI Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUserFiGroup
#    @CssL2FiGroupUser
#    @Sanity
#    @Sanity141-17
#    @EBE000320-7071
#    @EBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3 for Fi Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserFiGroup
#    @CssL2FiGroupUser
#    @Sanity
#    @Sanity141-17
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator FI Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUserFiGroup
#    @CssL3FiGroupUser
#    @Sanity
#    @Sanity141-18
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3 for Fi Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUserFiGroup
#    @CssL3FiGroupUser
#    @Sanity
#    @Sanity141-18
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                             | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
#            #Close flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
#      | L3 CSS Sanction Investigator FI Group | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
            #Assign flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
            ##Request Information flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
            #Request advice flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
            #Permissible flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
            #Freeze flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator FI Group | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
            #Exit flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
#      | L3 CSS Sanction Investigator FI Group | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
#            #Restrict flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
#      | L3 CSS Sanction Investigator FI Group | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
            #Request Review flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
#      | L3 CSS Sanction Investigator FI Group | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
           #Decline flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
#      | L3 CSS Sanction Investigator FI Group | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
#      | L3 CSS Sanction Investigator FI Group | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
            #Decline re-entry flow
#      | L3 CSS Sanction Investigator FI Group | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUserFiGroup
#    @CssL3FiGroupKycUser
#    @Sanity
#    @Sanity141-19
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc user from Fi Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Check reason           | css_g_pep_name  |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserFiGroup
#    @CssL1FiGroupKycUser
#    @Sanity
#    @Sanity141-19
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                        | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator FI Group | L3 Pending    | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator FI Group | L3 Pending    | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator FI Group | L3 Pending    | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator FI Group | L3 Pending    | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator FI Group | L3 Pending    | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator FI Group | L3 Pending    | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator FI Group | L3 Pending    | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |

#  @CssUserNoGroup
#    @CssL1NoGroup
#    @Sanity
#    @Sanity141-20
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2 for No Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
##      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserNoGroup
#    @CssL1NoGroupUser
#    @Sanity
#    @Sanity141-20
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#      | L1 CSS investigator NO Group | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
#
#  @CssUserNoGroup
#    @CssL2NoGroupUser
#    @Sanity
#    @Sanity141-21
#    @EBE000320-7071
#    @EBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3 for No Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserNoGroup
#    @CssL2NoGroupUser
#    @Sanity
#    @Sanity141-21
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                    | Status Before | Key action | Outcome        | Status After | Action Comment Section |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#      | L2 CSS investigator NO Group | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
#
#  @CssUserNoGroup
#    @CssL3NoGroupUser
#    @Sanity
#    @Sanity141-22
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the <Key action> action on level 3 for No Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Real Time       |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
## test data should be adjusted for role and groups visibility for succesfull and reliable results
#
#    @CssUserNoGroup
#    @CssL3NoGroupUser
#    @Sanity
#    @Sanity141-22
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                             | Status Before                   | Key action                | Outcome                                                    | Status After                  | Action Comment Section   |
##            #Close flow
#      | L3 CSS Sanction Investigator NO Group | L3 Pending    | Close      | Sanctions: Pass - False Positive | L3 Closed    | Comment and save       |
##      | L3 CSS Sanction Investigator NO Group | L3 Pending    | Close      | Inactive customer | L3 Closed    | Comment and save       |
#            #Assign flow
##      | L3 CSS Sanction Investigator NO Group | L3 Pending    | Assign     | Request Information              | L3 Pending   | Assign to user and save |
#            ##Request Information flow
##      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Request Information       | Request Information                                        | L3 Awaiting Information       | Comment without email    |
##      | L3 CSS Sanction Investigator NO Group | L3 Awaiting Information         | Info Received             |                                                            | L3 Information Received       | Comment and save         |
#            #Request advice flow
##      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Request Advice            | Request Advice                                             | L3 Awaiting Advice            | Comment without email    |
##      | L3 CSS Sanction Investigator NO Group | L3 Awaiting Advice              | Advice Received           |                                                            | L3 Advice Received            | Comment and save         |
#            #Permissible flow
##      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Permissible               | Sanctions: Permissible - True Match - Within Risk Appetite | L3 Permissible                | Comment with list choice |
#            #Freeze flow
##      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Freeze                   | Sanctions: Freeze - EU Sanctions | L3 Freeze Instruction       | Comment without email    |
##      | L3 CSS Sanction Investigator NO Group | L3 Freeze Instruction           | Freeze Response Received |                                  | L3 Freeze Response Received | Comment and save         |
##      | L3 CSS Sanction Investigator NO Group | L3 Freeze Response Received     | Confirm Freeze           |                                  | L3 Freeze Confirmed         | Comment with list choice |
#            #Exit flow
##      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Exit                      | Sanctions: Exit - Sanctions Concern                        | L3 Exit Instruction           | Comment without email    |
##      | L3 CSS Sanction Investigator NO Group | L3 Exit Instruction             | Exit Response Received    |                                                            | L3 Exit Response Received     | Comment and save         |
##      | L3 CSS Sanction Investigator NO Group | L3 Exit Response Received       | Confirm Exit              |                                                            | L3 Exit Confirmed             | Comment with list choice |
##            #Restrict flow
##      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Restrict                  | Sanctions: Restrict - Sanctions Concern                    | L3 Restrict Instruction       | Comment without email    |
##      | L3 CSS Sanction Investigator NO Group | L3 Restrict Instruction         | Restric Response Received |                                                            | L3 Restrict Response Received | Comment and save         |
##      | L3 CSS Sanction Investigator NO Group | L3 Restrict Response Received   | Confirm Restrict          |                                                            | L3 Restrict Confirmed         | Comment with list choice |
#            #Request Review flow
##      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Request Review            | Sanctions: Pass - False Positive                           | L3 Review Requested           | Comment and save         |
##      | L3 CSS Sanction Investigator NO Group | L3 Review Requested             | Request Review            | Sanctions: Pass - False Positive                           |                               | Comment and save         |
#           #Decline flow
##      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Decline                   | Sanctions: Decline - Company Policy                        | L3 Decline Instruction        | Comment without email    |
##      | L3 CSS Sanction Investigator NO Group | L3 Decline Instruction Received | Decline Response Received |                                                            | L3 Decline Response Received  | Comment and save         |
##      | L3 CSS Sanction Investigator NO Group | L3 Decline Response Received    | Confirm decline           |                                                            | L3 Decline Confirmed          | Comment with list choice |
#            #Decline re-entry flow
##      | L3 CSS Sanction Investigator NO Group | L3 Pending                      | Decline Entry/Re-entry    | Decline - Prevention of Entry/ Re-entry                    | L3 Entry/Re-entry Declined    | Comment and save         |

#  @CssUserNoGroup
#    @CssL3NoGroupKycUser
#    @Sanity
#    @Sanity141-23
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#
#  Scenario Outline: 141 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 3 for Kyc user from No Group
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value           |
#      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
#      | Alert Source           | Batch           |
#      | Type/Sub-Type          | Sanctions & PEP |
#      | Check reason           | css_g_pep_name  |
#      | Active/Inactive        | Active          |
#      | Status                 | <Status Before> |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
#    And I perform the "<Key action>" key action on the CSS Alert Details Screen
#    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
#    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
#    When I open the "Audit Log" tab on the Alert Details screen
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#    And I am on Main Menu
#    And I log out
#
#    @CssUserNoGroup
#    @CssL1NoGroupKycUser
#    @Sanity
#    @Sanity141-23
#    @EBE000320-7071
#    @EbBE00320-7073
#    @RT
#    Examples:
#      | User Role                        | Status Before | Key action             | Outcome                                      | Status After               | Action Comment Section |
#      | L3 CSS KYC Investigator | L3 Pending NO Group | Decline Entry/Re-entry | KYC: Decline - Prevention of Entry/ Re-entry | L3 Entry/Re-entry Declined | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending NO Group | Permissible            | KYC: Permissible - PEP Identified            | L3 Permissible             | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending NO Group | Close                  | KYC: Pass - False Positive                   | L3 Closed                  | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending NO Group | Close       | KYC: Inactive Customer                                         | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending NO Group | Close       | KYC: Pass - Irrelevant PEP/RCA Hit                             | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending NO Group | Close       | KYC: Out of Scope - Prevention of Entry/Re-entry               | L3 Closed      | Comment and save       |
#      | L3 CSS KYC Investigator | L3 Pending NO Group | Permissible | KYC: Permissible - True Match - (Re)Entry within Risk Appetite | L3 Permissible | Comment and save       |