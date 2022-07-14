##mvn clean verify -Dtags="@96" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@96
#
#Feature: 96 Historical AML Alert Details Screen
#
#  Background:
#    Given I open NetReveal Environment
#
#  @96-1
#  @Sanity
#  @Sanity96-1
#  @Screens
#  @Positive
#  @Functional
#  @EBE000320-3028
#  Scenario: 96-1 Verify that clicking on the Alert ID value on the Historical AML Alert Entities screen (Entities - Related Alerts) leads to the Historical AML Alert Details screen
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Historical AML Alerts"
#    And I provide and submit a search criteria on the All Historical AML Alerts screen:
#      | field    | value           |
#      | Alert ID | A20160105001723 |
#    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
#    And I go to the "Entities" screen from the Historical AML Alert Details screen
#    And I open the "Entities - Related Alerts" tab on the Historical AML Alert Entities screen
#    And I copy the first "Alert ID" value from the results table on the Historical AML Alert Entities screen
#    And I click on the first "Alert ID" value in the results table on the Historical AML Alert Entities screen
#    Then I assert that the Historical AML Alert Details screen is displayed
#    And I assert that the "Alert ID" value is correct on the Historical AML Alert Details screen
#    And I am on Main Menu
#    And I log out