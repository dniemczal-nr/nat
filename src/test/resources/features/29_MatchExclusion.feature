#mvn clean verify -Dtags="@29" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ignore
@29
@ME
@NetReveal
@Wlm
@P2

Feature: 29 Match Exclusion

  @29-1
  @ignore
  @api
  @CheckDefinitions
  @Positive
  Scenario: 29-1 Create check definitions for text algorithms
    Given Following checks don't exists in database:
      | DUMMY_59_Restrictive_Exact_Match |
      | DUMMY_59_Exact_Free_Text_Match   |
      | DUMMY_59_Fuzzy_Match_85          |
      | DUMMY_59_Free_Text_Match_85      |
    When I create CFTM checks:
      | Check Name                       | Field Name | Description Key                                                  |
      | DUMMY_59_Restrictive_Exact_Match | 59_na      | configuration.detection.check.match.type.exact.match.restrictive |
      | DUMMY_59_Exact_Free_Text_Match   | 59_na      | configuration.detection.check.match.type.free.text.match.100     |
      | DUMMY_59_Fuzzy_Match_85          | 59_na      | configuration.detection.check.match.type.fuzzy.match.85          |
      | DUMMY_59_Free_Text_Match_85      | 59_na      | configuration.detection.check.match.type.free.text.match.85      |
    And I rebuild FACTIVA PFA indexes
    And I update WLM cache state
    Then Following checks exist in database:
      | DUMMY_59_Restrictive_Exact_Match |
      | DUMMY_59_Exact_Free_Text_Match   |
      | DUMMY_59_Fuzzy_Match_85          |
      | DUMMY_59_Free_Text_Match_85      |

  @29-2
  @ignore
  @CFTMRegression
  @Positive
  Scenario: 29-2 Verify that administrator is able to disable match exclusion
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I create match exclusion rule set and save its name on Match Exclusion Rules screen:
      | field       | value                  |
      | Name        | any                    |
      | Description | test                   |
      | Org Unit    | Shared                 |
      | Domain      | Filtering Transactions |
      | Enabled     | Yes                    |
    And I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:
      | field                | value       |
      | Name                 | any         |
      | Match Exclusion Term | Hui Mun Kim |
      | List                 | FACTIVA PFA |
      | List Index           | All         |
      | List Entity ID       | *           |
      | Watchlist Expression | Hui Mun Kim |
    And I edit previously created match exclusion rule set on Match Exclusion Rules screen:
      | field   | value |
      | Enabled | No    |
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration"
    Then I reload match exclusion configuration on Reload Match Exclusion Configuration screen
    When I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    And I have file "ME#003.txt" available in SVN
    And I send this "ME#003.txt" through NetReveal SVN
    Then The message gets successfully processed
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Active/Inactive        | Active                 |
      | Message ID             | MATCHEXCLUSIONTEST#003 |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that following data is in All Matches section on Alert Details screen:
      | Match Exclusions | Check Name                       | Match Data                                              |
      | N                | DUMMY_59_Free_Text_Match_85      | 59_na = Hui Mun Kim Free Text Match >= 85% Hui Mun Kim  |
      | N                | DUMMY_59_Restrictive_Exact_Match | 59_na = Hui Mun Kim Restrictive Exact Match Hui Mun Kim |
      | N                | DUMMY_59_Fuzzy_Match_85          | 59_na = Hui Mun Kim Fuzzy Match >= 85% Hui Mun Kim      |
      | N                | DUMMY_59_Exact_Free_Text_Match   | 59_na = Hui Mun Kim Exact Free Text Match Hui Mun Kim   |
    And I am on Main Menu
    And I log out

  @29-3
    @ignore
    @Positive
  Scenario Outline: 29-3 Verify that <User> is able to edit Match Exclusion rule
    Given I open NetReveal Environment
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I create match exclusion rule set and save its name on Match Exclusion Rules screen:
      | field       | value                  |
      | Name        | any                    |
      | Description | test                   |
      | Org Unit    | Shared                 |
      | Domain      | Filtering Transactions |
      | Enabled     | Yes                    |
    And I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:
      | field                | value       |
      | Name                 | any         |
      | Match Exclusion Term | TEST        |
      | List                 | FACTIVA PFA |
      | List Index           | All         |
      | List Entity ID       | *           |
      | Watchlist Expression | TEST        |
    And I edit previously created match exclusion rule set on Match Exclusion Rules screen:
      | field       | value        |
      | Description | edited       |
      | Org Unit    | Nordea Group |
      | Domain      | WLM          |
      | Enabled     | No           |
    Then I assert that following data is displayed in Match Exclusion Rules Sets section on Match Exclusion Rules screen:
      | Description | Org Unit     | Domain | Enabled |
      | edited      | Nordea Group | WLM    | N       |
    When I edit rule in match exclusion rule set on Match Exclusion Rules screen:
      | field       | value  |
      | Name        | edited |
      | Description | edited |
      | Data Source | SWIFT  |
      | Enabled     | N      |
    Then I assert that following data is displayed in Match Exclusion Rules section on Match Exclusion Rules screen:
      | Name   | Description | Data Source | Enabled |
      | edited | edited      | SWIFT       | N       |
    And I am on Main Menu
    And I log out

    @CFTMRegression
    Examples:
      | User  |
      | admin |

    @EBE000320-1630
    Examples:
      | User                          |
      | Match Exclusion Administrator |

  @29-4
  @ignore
  @CFTMRegression
  @Positive
  Scenario: 29-4 Verify that 'Exact Free Text Match', 'Restrictive Exact Match', 'Free Text Match >= 85%' and 'Fuzzy Match >= 85%' algorithms generate alerts.
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I create match exclusion rule set and save its name on Match Exclusion Rules screen:
      | field       | value                  |
      | Name        | any                    |
      | Description | test                   |
      | Org Unit    | Shared                 |
      | Domain      | Filtering Transactions |
      | Enabled     | Yes                    |
    And I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:
      | field                | value             |
      | Name                 | any               |
      | Match Exclusion Term | Ramchandra Gandhi |
      | List                 | FACTIVA PFA       |
      | List Index           | All               |
      | List Entity ID       | *                 |
      | Watchlist Expression | Ramchandra Gandhi |
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration"
    Then I reload match exclusion configuration on Reload Match Exclusion Configuration screen
    When I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    And I have file "ME#001.txt" available in SVN
    And I send this "ME#001.txt" through NetReveal SVN
    Then The message gets successfully processed
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Active/Inactive        | Active                 |
      | Message ID             | MATCHEXCLUSIONTEST#001 |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that following data is in All Matches section on Alert Details screen:
      | Match Exclusions | Check Name                       | Match Data                                                          |
      | Y                | DUMMY_59_Free_Text_Match_85      | 59_na = Ramchandra Gandhi Free Text Match >= 85% Ramchandra Gandhi  |
      | Y                | DUMMY_59_Restrictive_Exact_Match | 59_na = Ramchandra Gandhi Restrictive Exact Match Ramchandra Gandhi |
      | Y                | DUMMY_59_Fuzzy_Match_85          | 59_na = Ramchandra Gandhi Fuzzy Match >= 85% Ramchandra Gandhi      |
      | Y                | DUMMY_59_Exact_Free_Text_Match   | 59_na = Ramchandra Gandhi Exact Free Text Match Ramchandra Gandhi   |
    And I am on Main Menu
    And I log out

  #Do not use the message ME#005.txt for detection purposes, use it only for match exclusion purposes (because of not entirely correct format in the field :50K:)
  @29-5
  @ignore
  @CFTMRegression
  @Positive
  #Sanity tag commented out because this test is not in 32 iteration scope
  #@Sanity
  #@Sanity29-5
  Scenario: 29-5 Verify that it is possible to create an alert containing both excluded and not excluded match
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I create match exclusion rule set and save its name on Match Exclusion Rules screen:
      | field       | value                  |
      | Name        | any                    |
      | Description | test                   |
      | Org Unit    | Shared                 |
      | Domain      | Filtering Transactions |
      | Enabled     | Yes                    |
    And I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:
      | field                | value                |
      | Name                 | any                  |
      | Match Exclusion Term | Tewaled Holde Nagesh |
      | List                 | FACTIVA PFA          |
      | List Index           | All                  |
      | List Entity ID       | *                    |
      | Watchlist Expression | Tewaled Holde Nagesh |
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration"
    Then I reload match exclusion configuration on Reload Match Exclusion Configuration screen
    When I am on Main Menu
    And I log out
    Given I open NetReveal RT Environment
    When I log into NetReveal as "admin"
    When I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    And I have file "ME#005.txt" available in SVN directory "http://proddev-svn/svn/norkom/APPSRoot/Projects/Services/Nordea_Upgr/ConfigRepository/branches/testData/7.1.XX/Messages/MessagesForAutoTests"
    And I send this "ME#005.txt" through NetReveal SVN directory "http://proddev-svn/svn/norkom/APPSRoot/Projects/Services/Nordea_Upgr/ConfigRepository/branches/testData/7.1.XX/Messages/MessagesForAutoTests"
    Then The message gets successfully processed
    When I am on Main Menu
    And I log out
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Active/Inactive        | Active                 |
      | Message ID no prefix   | MATCHEXCLUSIONTEST#005 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I open first match exclusion popup on SWIFT alert details screen
    Then I assert that following data is displayed in popup on SWIFT alert details screen
      | Match Data           | Exclusion Flag |
      | Tewaled Holde Nagash | N              |
      | Tewaled Holde Nagesh | Y              |
    When I close the match exclusion popup on SWIFT alert details screen
    And I am on Main Menu
    And I log out

  @29-6
  @ignore
  @CFTMRegression
  @Positive
  Scenario: 29-6 Verify that match exclusion works on SWIFT message with Multi-Value Inputs - field 59F
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I create match exclusion rule set and save its name on Match Exclusion Rules screen:
      | field       | value                  |
      | Name        | any                    |
      | Description | test                   |
      | Org Unit    | Shared                 |
      | Domain      | Filtering Transactions |
      | Enabled     | Yes                    |
    And I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:
      | field                | value             |
      | Name                 | any               |
      | Match Exclusion Term | Ramchandra Gandhi |
      | List                 | FACTIVA PFA       |
      | List Index           | All               |
      | List Entity ID       | *                 |
      | Watchlist Expression | Ramchandra Gandhi |
    And I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:
      | field                | value       |
      | Name                 | any         |
      | Match Exclusion Term | Zulkarnaen  |
      | List                 | FACTIVA PFA |
      | List Index           | All         |
      | List Entity ID       | *           |
      | Watchlist Expression | Zulkarnaen  |
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration"
    Then I reload match exclusion configuration on Reload Match Exclusion Configuration screen
    When I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    And I have file "ME#006.txt" available in SVN
    And I send this "ME#006.txt" through NetReveal SVN
    Then The message gets successfully processed
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Active/Inactive        | Active                 |
      | Message ID             | MATCHEXCLUSIONTEST#006 |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that following data is in All Matches section on Alert Details screen:
      | Match Exclusions | Check Name                     | Match Data                                                                    |
      | Y                | DUMMY_59_Free_Text_Match_85    | 59_na = Zulkarnaen Ramchandra Gandhi Free Text Match >= 85% Ramchandra Gandhi |
      | Y                | DUMMY_59_Exact_Free_Text_Match | 59_na = Zulkarnaen Ramchandra Gandhi Exact Free Text Match Ramchandra Gandhi  |
      | Y                | DUMMY_59_Free_Text_Match_85    | 59_na = Zulkarnaen Ramchandra Gandhi Free Text Match >= 85% Zulkarnaen        |
      | Y                | DUMMY_59_Exact_Free_Text_Match | 59_na = Zulkarnaen Ramchandra Gandhi Exact Free Text Match Zulkarnaen         |
    And I am on Main Menu
    And I log out

  @29-7
  @ignore
  @CFTMRegression
  @Positive
  Scenario: 29-7 Verify that it is possible to create match exclusion for term containing non-alphanumeric character
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I create match exclusion rule set and save its name on Match Exclusion Rules screen:
      | field       | value                  |
      | Name        | any                    |
      | Description | test                   |
      | Org Unit    | Shared                 |
      | Domain      | Filtering Transactions |
      | Enabled     | Yes                    |
    And I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:
      | field                | value         |
      | Name                 | any           |
      | Match Exclusion Term | Cheng Yu Tsai |
      | List                 | FACTIVA PFA   |
      | List Index           | All           |
      | List Entity ID       | *             |
      | Watchlist Expression | Cheng Yu Tsai |
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration"
    Then I reload match exclusion configuration on Reload Match Exclusion Configuration screen
    When I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    And I have file "ME#004.txt" available in SVN
    And I send this "ME#004.txt" through NetReveal SVN
    Then The message gets successfully processed
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Active/Inactive        | Active                 |
      | Message ID             | MATCHEXCLUSIONTEST#004 |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that following data is in All Matches section on Alert Details screen:
      | Match Exclusions | Check Name                       | Match Data                                                  |
      | Y                | DUMMY_59_Restrictive_Exact_Match | 59_na = Cheng-Yu Tsai Restrictive Exact Match Cheng-Yu Tsai |
      | Y                | DUMMY_59_Exact_Free_Text_Match   | 59_na = Cheng-Yu Tsai Exact Free Text Match Cheng-Yu Tsai   |
    And I am on Main Menu
    And I log out

  @29-8
    @ignore
    @CFTMRegression
    @Positive
  Scenario Outline: 29-8 Verify that matches are excluded for Concatenated Free Text Match with different types of concatenations
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    And I create match exclusion rule set and save its name on Match Exclusion Rules screen:
      | field       | value                  |
      | Name        | any                    |
      | Description | test                   |
      | Org Unit    | Shared                 |
      | Domain      | Filtering Transactions |
      | Enabled     | Yes                    |
    And I add new rule to previously created match exclusion rule set on Match Exclusion Rules screen:
      | field                | value              |
      | Name                 | any                |
      | Match Exclusion Term | <Match to exclude> |
      | List                 | FACTIVA PFA        |
      | List Index           | All                |
      | List Entity ID       | *                  |
      | Watchlist Expression | Florence Storey    |
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Reload Match Exclusion Configuration"
    Then I reload match exclusion configuration on Reload Match Exclusion Configuration screen
    When I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    And I have file "<Message File>" available in SVN
    And I send this "<Message File>" through NetReveal SVN
    Then The message gets successfully processed
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value        |
      | Created Between (From) | 01/01/2000   |
      | Active/Inactive        | Active       |
      | Message ID             | <Message ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that following data is in All Matches section on Alert Details screen:
      | Match Exclusions | Check Name                               | Match Data   |
      | Y                | DUMMY_50_Concatenated_Free_Text_Match_85 | <Match Data> |
    And I am on Main Menu
    And I log out

    Examples:
      | Message File                                    | Message ID                                 | Match Data                                                                        | Match to exclude      |
      | [EBE000320-575]MeInfix.txt                      | EBE000320-575#MeInfix                      | 50_na = FlorenceXXStorey Concatenated Free Text Match >= 85% Florence Storey      | FlorenceXXStorey      |
      | [EBE000320-575]MeInfixSubstring.txt             | EBE000320-575#MeInfixSubstring             | 50_na = FlorenceXXX Storey Concatenated Free Text Match >= 85% Florence Storey    | FlorenceXXX Storey    |
      | [EBE000320-575]MeJoined.txt                     | EBE000320-575#MeJoined                     | 50_na = FlorenceStorey Concatenated Free Text Match >= 85% Florence Storey        | FlorenceStorey        |
      | [EBE000320-575]MePrefixInfixSuffixSubstring.txt | EBE000320-575#MePrefixInfixSuffixSubstring | 50_na = XFlorenceXXX StoreyX Concatenated Free Text Match >= 85% Florence Storey  | XFlorenceXXX StoreyX  |
      | [EBE000320-575]MePrefixSubstring.txt            | EBE000320-575#MePrefixSubstring            | 50_na = PREFIXFlorence Storey Concatenated Free Text Match >= 85% Florence Storey | PREFIXFlorence Storey |
      | [EBE000320-575]MeSplited.txt                    | EBE000320-575#MeSplited                    | 50_na = Flo ren ce Stor ey Concatenated Free Text Match >= 85% Florence Storey    | Flo ren ce Stor ey    |
      | [EBE000320-575]MeSuffixSubstring.txt            | EBE000320-575#MeSuffixSubstring            | 50_na = Florence StoreyXX Concatenated Free Text Match >= 85% Florence Storey     | Florence StoreyXX     |

  @29-9
    @ignore
    @CFTMRegression
    @Positive
    @EBE000320-3244
  Scenario Outline: 29-9 Verify that Recorded Match Exclusions is populated with correct data (with Alert ID)
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Recorded Match Exclusions"
    And I filter the search results on Recorded Match Exclusions:
      | field          | value            |
      | Exclusion Text | <Exclusion Text> |
    Then I assert that I see following data on Recorded Match Exclusions screen:
      | Exclusion Text   | List Entity ID   |
      | <Exclusion Text> | <List Entity ID> |
    And I assert that "Alert ID" column contains "<Match pattern>" on Recorded Match Exclusions screen
    And I am on Main Menu
    And I log out

    Examples:
      | Exclusion Text  | List Entity ID | Match pattern |
      | vojislav seselj | 34291          | WSR.*         |
      | milorad dodik   | 43429          |               |
      | spiro butka     | 565144         |               |
