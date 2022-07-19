##mvn clean verify -Dtags="@114" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#
#@114
#
#Feature: Check that L3 Sanction Investigators can perform Confirm Review key action for alert with CPL matches
#
#  Background:
#    Given I open NetReveal Environment
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-3493%"
#
#  # Before executing below test cases, please run tests with tag @AddRequestToCpl_EBE000320-3512
#  @114-1
#  @CPL
#  @Positive
#  @EBE000320-3493
#  @EBE000320-3512
#  Scenario Outline: Check if user with role L3 Sanction Investigator is able to perform Confirm Review key action on alert in status L3 Review Requested having CPL matches
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                  |
#      | Created Between (From) | 01/01/2000             |
#      | Data Source            | SWIFT_MX               |
#      | Message ID             | <Message ID>           |
#      | Alert Source           | Real Time              |
#      | Type/Sub-Type          | Filtering Transactions |
#      | Active/Inactive        | Active                 |
#      | Status                 | L3 Review Requested    |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I maximize All Matches section on WLM SEPA Alert Details screen
#    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
#    And I add a comment and save changes on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "L3 Released" on the WLM SEPA RT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User                                  | Message ID                            |
#      | L3 TSS Sanction Investigator NO group | EBE000320-3493#L3ReviewRequested#1_NO |
#      | L3 TSS Sanction Investigator SE group | EBE000320-3493#L3ReviewRequested#2_SE |
#      | L3 TSS Sanction Investigator NO group | EBE000320-3493#L3ReviewRequested#3_NO |
#
#    @Regression
#    Examples:
#      | User                                  | Message ID                            |
#      | L3 TSS Sanction Investigator SE group | EBE000320-3493#L3ReviewRequested#4_SE |