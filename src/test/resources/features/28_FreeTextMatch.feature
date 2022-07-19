##mvn clean verify -Dtags="@28" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@28
#
#Feature: 28 Free Text Matcha
#
#  @28-1
#  @api
#  @FTMCheckDefinitions
#  @CheckDefinitions
#  @Positive
#  Scenario: 28-1 Create check definitions for CFTM
#    Given Following checks don't exists in database:
#      | checks                      |
#      | DUMMY_50_Free_Text_Match_70 |
#      | DUMMY_50_Free_Text_Match_75 |
#      | DUMMY_50_Free_Text_Match_80 |
#      | DUMMY_50_Free_Text_Match_85 |
#      | DUMMY_50_Free_Text_Match_90 |
#      | DUMMY_50_Free_Text_Match_95 |
#    When I create CFTM checks:
#      | Check Name                  | Field Name | Description Key                                             |
#      | DUMMY_50_Free_Text_Match_70 | 50_na      | configuration.detection.check.match.type.free.text.match.70 |
#      | DUMMY_50_Free_Text_Match_75 | 50_na      | configuration.detection.check.match.type.free.text.match.75 |
#      | DUMMY_50_Free_Text_Match_80 | 50_na      | configuration.detection.check.match.type.free.text.match.80 |
#      | DUMMY_50_Free_Text_Match_85 | 50_na      | configuration.detection.check.match.type.free.text.match.85 |
#      | DUMMY_50_Free_Text_Match_90 | 50_na      | configuration.detection.check.match.type.free.text.match.90 |
#      | DUMMY_50_Free_Text_Match_95 | 50_na      | configuration.detection.check.match.type.free.text.match.95 |
#    And I rebuild FACTIVA PFA indexes
#    And I update WLM cache state
#    Then Following checks exist in database:
#      | DUMMY_50_Free_Text_Match_70 |
#      | DUMMY_50_Free_Text_Match_75 |
#      | DUMMY_50_Free_Text_Match_80 |
#      | DUMMY_50_Free_Text_Match_85 |
#      | DUMMY_50_Free_Text_Match_90 |
#      | DUMMY_50_Free_Text_Match_95 |
#
#  @28-2
#  @CFTMRegression
#  @Positive
#  Scenario Outline: 28-2 Verify that FTM generate alerts without Match Exclusion and <score> score.
#    Given I open NetReveal Environment
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Services Manager->Send Test Message"
#    And I have file "<Filename>" available in SVN
#    And I send this "<Filename>" through NetReveal SVN
#    Then The message gets successfully processed
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I sort by column: "Alert Identifier" in "DESC" order
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value        |
#      | Created Between (From) | 01/01/2000   |
#      | Active/Inactive        | Active       |
#      | Message ID             | <Message Id> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I see a match in All Matches section with Check Name "<Check Name>" that Match Data column contains "<Match Data>" on Alert Details screen
#    And I see a match in All Matches section with Check Name "<Check Name>" that Match Exclusion column equals "N" on Alert Details screen
#    And I see that alert match score is equal to "<Score>" in the database:
#      | Match Data   | Message Id   | Check Name   |
#      | <Match Data> | <Message Id> | <Check Name> |
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | Filename    | Match Data                                  | Score      | Message Id        | Check Name                  |
#      | FTM#001.txt | zGeorgex separate cRandallz cWeedenz Gamboa | 0.71000004 | FreeTextMatch#001 | DUMMY_50_Free_Text_Match_70 |
#      | FTM#002.txt | zFranciscox zHiginox x zLopesx Carneirox    | 0.7        | FreeTextMatch#002 | DUMMY_50_Free_Text_Match_70 |
#      | FTM#004.txt | zGeorgex cRandallz cWeedenz Gamboa          | 0.76       | FreeTextMatch#004 | DUMMY_50_Free_Text_Match_75 |
#      | FTM#005.txt | Carmenx Lxilianax Bxurlacux                 | 0.75       | FreeTextMatch#005 | DUMMY_50_Free_Text_Match_75 |
#      | FTM#007.txt | George z z z Randall Weedenx Gamboa         | 0.8        | FreeTextMatch#007 | DUMMY_50_Free_Text_Match_80 |
#      | FTM#008.txt | Carmenn Lilianaa word Burlacuu              | 0.8        | FreeTextMatch#008 | DUMMY_50_Free_Text_Match_80 |
#      | FTM#010.txt | Aliya x Rakhmetovna z Mukashevaa            | 0.86       | FreeTextMatch#010 | DUMMY_50_Free_Text_Match_85 |
#      | FTM#011.txt | Shelby Robert XX Pasquier                   | 0.8590909  | FreeTextMatch#011 | DUMMY_50_Free_Text_Match_85 |
#      | FTM#013.txt | Aliya x Rakhmetovna Mukashevaa              | 0.90999997 | FreeTextMatch#013 | DUMMY_50_Free_Text_Match_90 |
#      | FTM#014.txt | Josepx Kony                                 | 0.9        | FreeTextMatch#014 | DUMMY_50_Free_Text_Match_90 |
#      | FTM#016.txt | Aliya Rakhmetovna Mukashevaa                | 0.96       | FreeTextMatch#016 | DUMMY_50_Free_Text_Match_95 |
#      | FTM#017.txt | Aliya x Rakhmetovna Mukasheva               | 0.95       | FreeTextMatch#017 | DUMMY_50_Free_Text_Match_95 |
#
#  @28-3
#  @CFTMRegression
#  @Negative
#  Scenario Outline: 27-3 Verify that FTM do not generate match.
#    Given I open NetReveal Environment
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Services Manager->Send Test Message"
#    And I have file "<Filename>" available in SVN
#    And I send this "<Filename>" through NetReveal SVN
#    Then The message gets successfully processed
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I sort by column: "Alert Identifier" in "DESC" order
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value        |
#      | Created Between (From) | 01/01/2000   |
#      | Active/Inactive        | Active       |
#      | Message ID             | <Message Id> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I don't see a match in All Matches section with Check Name "<Check Name>" that Match Data column contains "<Match Data>" on Alert Details screen
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | Filename    | Match Data                                                                                 | Message Id        | Check Name                  |
#      | FTM#003.txt | 50_na = Richardd x x Peterr x Lambertt LONDON Free Text Match >= 70% Richard Peter Lambert | FreeTextMatch#003 | DUMMY_50_Free_Text_Match_70 |
#      | FTM#006.txt | 50_na = Richardd x Peterr x Lambertt LONDON Free Text Match >= 75% Richard Peter Lambert   | FreeTextMatch#006 | DUMMY_50_Free_Text_Match_75 |
#      | FTM#009.txt | 50_na = Richardd x Peter x Lambertt LONDON Free Text Match >= 80% Richard Peter Lambert    | FreeTextMatch#009 | DUMMY_50_Free_Text_Match_80 |
#      | FTM#012.txt | 50_na = Richardd Peter x Lambertt LONDON Free Text Match >= 85% Richard Peter Lambert      | FreeTextMatch#012 | DUMMY_50_Free_Text_Match_85 |
#      | FTM#015.txt | 50_na = Richard X Peter Lembert LONDON Free Text Match >= 90% Richard Peter Lambert        | FreeTextMatch#015 | DUMMY_50_Free_Text_Match_90 |
#      | FTM#018.txt | 50_na = Richard Peter Lembert LONDON Free Text Match >= 95% Richard Peter Lambert          | FreeTextMatch#018 | DUMMY_50_Free_Text_Match_95 |