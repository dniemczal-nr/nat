##mvn clean verify -Dtags="@22" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@22
#
#Feature: 22 All Alerts Screen
#
#  Background:
#    Given I open NetReveal Environment
#
#  @22-23
#  @WLM
#  @Screens
#  @BasePlat
#  @Positive
#  @Permissions
#  Scenario Outline: 22-23 Verify that <User> see only <Options> org units options on All Alerts screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    Then I assert that I see only "<Options>" options in org unit dropdown on All Alerts screen
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-1652
#    Examples:
#      | User                                          | Options                    |
#      | L1 TSS Investigator DK group                  | Nordea Bank Denmark,Shared |
#      | L1 TSS Trainee DK group                       | Nordea Bank Denmark,Shared |
#      | L2 TSS Investigator DK group                  | Nordea Bank Denmark,Shared |
#      | L2 TSS Trainee DK group                       | Nordea Bank Denmark,Shared |
#      | L3 TSS Sanction Investigator DK group         | Nordea Bank Denmark,Shared |
#      | L3 TSS Fraud Investigator DK group            | Nordea Bank Denmark,Shared |
#
#    @EBE000320-1652
#    @EBE000320-1620
#    Examples:
#      | User                                             | Options                                                      |
#      | L3 TSS Sanction Trainee DK group                 | Nordea Bank Denmark,Shared                                   |
#      | L3 TSS Fraud Trainee DK group                    | Nordea Bank Denmark,Shared                                   |
#      | L3 TSS International Units Investigator GB group | Nordea Bank London,Nordea Bank London - Wholesale,Shared     |
#      | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai,Nordea Bank Shanghai - Wholesale,Shared |
#
#    @EBE000320-1620
#    Examples:
#      | User                                  | Options                    |
#      | L3 TSS Sanction Investigator SE group | Nordea Bank Sweden,Shared  |
#      | L3 TSS Fraud Investigator SE group    | Nordea Bank Sweden,Shared  |
#      | L3 TSS Trainee SE Role                | Nordea Bank Sweden,Shared  |
#      | L3 TSS Sanction Investigator DK group | Nordea Bank Denmark,Shared |
#      | L3 TSS Fraud Investigator DK group    | Nordea Bank Denmark,Shared |
#      | L3 TSS Sanction Investigator FI group | Nordea Bank Finland,Shared |
#      | L3 TSS Fraud Investigator FI group    | Nordea Bank Finland,Shared |
#      | L3 TSS Trainee FI Role                | Nordea Bank Finland,Shared |
#
#  @22-24
#  @WLM
#  @Screens
#  @Visibility
#  @SanctionsView
#  @FraudView
#  @Positive
#  @Functional
#  Scenario Outline: 22-24 Verify that All Alerts <View> view displays only active L3 alerts with a match against <Reason> check reason
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "<View>"
#    Then I assert that currently displayed view equals "<View>" on All Alerts screen
#    When I provide and submit a search criteria on All Alerts screen:
#      | field                  | value      |
#      | Created Between (From) | 01/01/2000 |
#      | Data Source            | SWIFT_MX   |
#      | Message ID             | <Msg Id>   |
#    Then I assert that there are only "<Level>" alerts in Matching Alerts section on All Alerts screen
#    And I assert that there are only alerts with "<Reason>" check reason in Matching Alerts section on All Alerts screen
#    When I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that the title of the page contains: "EIM: Alert:"
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-1628
#    @EBE000320-3015Regression
#    Examples:
#      | User Role                          | View                         | Level | Reason | Msg Id |
#      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | L3    | sanc   |        |
#      | L3 TSS Fraud Investigator group    | Watch List Manager Fraud     | L3    | fraud  |        |
#    @EBE000320-3015
#    Examples:
#      | User Role                          | View                         | Level | Reason | Msg Id                   |
#      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | L3    | sanc   | 3014_3015_loc_matches_dk |