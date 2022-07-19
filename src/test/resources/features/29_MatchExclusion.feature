##mvn clean verify -Dtags="@29" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@29
#
#Feature: 29 Match Exclusion
#
#  #Do not use the message ME#005.txt for detection purposes, use it only for match exclusion purposes (because of not entirely correct format in the field :50K:)
#  @29-5
#  @Sanity
#  @Sanity29-5
#  @CFTMRegression
#  @Positive
#  Scenario: 29-5 Verify that it is possible to create an alert containing both excluded and not excluded match
#    Given I open NetReveal Environment
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
#    And I create match exclusion rule set and save its name on Match Exclusion Rules screen:
#      | field       | value                  |
#      | Name        | any                    |
#      | Description | test                   |
#      | Org Unit    | Shared                 |
#      | Domain      | Filtering Transactions |
#      | Enabled     | Yes                    |
#    And I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:
#      | field                | value                |
#      | Name                 | any                  |
#      | Match Exclusion Term | Tewaled Holde Nagesh |
#      | List                 | FACTIVA PFA          |
#      | List Index           | All                  |
#      | List Entity ID       | *                    |
#      | Watchlist Expression | Tewaled Holde Nagesh |
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration"
#    Then I reload match exclusion configuration on Reload Match Exclusion Configuration screen
#    When I am on Main Menu
#    And I log out
#    Given I open NetReveal RT Environment
#    When I log into NetReveal as "admin"
#    When I am on Main Menu
#    And I open menu item: "Services Manager->Send Test Message"
#    And I have file "ME#005.txt" available in SVN directory "http://proddev-svn/svn/norkom/APPSRoot/Projects/Services/Nordea_Upgr/ConfigRepository/branches/testData/7.1.XX/Messages/MessagesForAutoTests"
#    And I send this "ME#005.txt" through NetReveal SVN directory "http://proddev-svn/svn/norkom/APPSRoot/Projects/Services/Nordea_Upgr/ConfigRepository/branches/testData/7.1.XX/Messages/MessagesForAutoTests"
#    Then The message gets successfully processed
#    When I am on Main Menu
#    And I log out
#    Given I open NetReveal Environment
#    When I log into NetReveal as "admin"
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I sort by column: "Alert Identifier" in "DESC" order
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                  |
#      | Created Between (From) | 01/01/2000             |
#      | Active/Inactive        | Active                 |
#      | Message ID no prefix   | MATCHEXCLUSIONTEST#005 |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I open first match exclusion popup on SWIFT alert details screen
#    Then I assert that following data is displayed in popup on SWIFT alert details screen
#      | Match Data           | Exclusion Flag |
#      | Tewaled Holde Nagash | N              |
#      | Tewaled Holde Nagesh | Y              |
#    When I close the match exclusion popup on SWIFT alert details screen
#    And I am on Main Menu
#    And I log out