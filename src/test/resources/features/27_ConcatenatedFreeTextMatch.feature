##mvn clean verify -Dtags="@27" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@27
#
#Feature: 27 Concatenated Free Text Match
#
#  @27-1
#  @api
#  @CFTMCheckDefinitions
#  @CheckDefinitions
#  @Positive
#  Scenario: 27-1 Create check definitions for CFTM
#    Given Following checks don't exists in database:
#      | checks                                   |
#      | DUMMY_50_Concatenated_Free_Text_Match_70 |
#      | DUMMY_50_Concatenated_Free_Text_Match_75 |
#      | DUMMY_50_Concatenated_Free_Text_Match_80 |
#      | DUMMY_50_Concatenated_Free_Text_Match_85 |
#      | DUMMY_50_Concatenated_Free_Text_Match_90 |
#      | DUMMY_50_Concatenated_Free_Text_Match_95 |
#    When I create CFTM checks:
#      | Check Name                               | Field Name | Description Key                                                          |
#      | DUMMY_50_Concatenated_Free_Text_Match_70 | 50_na      | configuration.detection.check.match.type.concatenated.free.text.match.70 |
#      | DUMMY_50_Concatenated_Free_Text_Match_75 | 50_na      | configuration.detection.check.match.type.concatenated.free.text.match.75 |
#      | DUMMY_50_Concatenated_Free_Text_Match_80 | 50_na      | configuration.detection.check.match.type.concatenated.free.text.match.80 |
#      | DUMMY_50_Concatenated_Free_Text_Match_85 | 50_na      | configuration.detection.check.match.type.concatenated.free.text.match.85 |
#      | DUMMY_50_Concatenated_Free_Text_Match_90 | 50_na      | configuration.detection.check.match.type.concatenated.free.text.match.90 |
#      | DUMMY_50_Concatenated_Free_Text_Match_95 | 50_na      | configuration.detection.check.match.type.concatenated.free.text.match.95 |
#    And I rebuild FACTIVA PFA indexes
#    And I update WLM cache state
#    Then Following checks exist in database:
#      | DUMMY_50_Concatenated_Free_Text_Match_70 |
#      | DUMMY_50_Concatenated_Free_Text_Match_75 |
#      | DUMMY_50_Concatenated_Free_Text_Match_80 |
#      | DUMMY_50_Concatenated_Free_Text_Match_85 |
#      | DUMMY_50_Concatenated_Free_Text_Match_90 |
#      | DUMMY_50_Concatenated_Free_Text_Match_95 |
#
#  @27-2
#  @CFTMRegression
#  @Positive
#  Scenario Outline: 27-2 Verify that CFTM generate alerts without Match Exclusion and <Score> score.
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
#      | Filename     | Match Data                                       | Score      | Message Id | Check Name                               |
#      | CFTM#001.txt | XarmenX Xilia naZZZZZ Xurla cuZZ                 | 0.71000004 | CFTM#001   | DUMMY_50_Concatenated_Free_Text_Match_70 |
#      | CFTM#002.txt | Xa r me nX Xilia naZZZZZ Xurla cuZZ              | 0.7        | CFTM#002   | DUMMY_50_Concatenated_Free_Text_Match_70 |
#      | CFTM#004.txt | XCar men XXXXXLi li an aXXXXXXX Bu rl ac uZZ     | 0.76       | CFTM#004   | DUMMY_50_Concatenated_Free_Text_Match_75 |
#      | CFTM#005.txt | Xarmen XilianaZZZZZ XurlacuZZ                    | 0.75       | CFTM#005   | DUMMY_50_Concatenated_Free_Text_Match_75 |
#      | CFTM#007.txt | XKim XM ehm et iXX                               | 0.81       | CFTM#007   | DUMMY_50_Concatenated_Free_Text_Match_80 |
#      | CFTM#008.txt | XKi m XM ehm et iXX                              | 0.8        | CFTM#008   | DUMMY_50_Concatenated_Free_Text_Match_80 |
#      | CFTM#010.txt | Michael XXXan Willcocks                          | 0.86       | CFTM#010   | DUMMY_50_Concatenated_Free_Text_Match_85 |
#      | CFTM#011.txt | XKim Xmehmeti                                    | 0.85       | CFTM#011   | DUMMY_50_Concatenated_Free_Text_Match_85 |
#      | CFTM#013.txt | XKimM eh me tiXX                                 | 0.90999997 | CFTM#013   | DUMMY_50_Concatenated_Free_Text_Match_90 |
#      | CFTM#014.txt | CarmenXXXXXLiliana XBurlacuXX                    | 0.9        | CFTM#014   | DUMMY_50_Concatenated_Free_Text_Match_90 |
#      | CFTM#016.txt | JosephINFIXPhilippePierreIves Elli o t t Trudeau | 0.9631579  | CFTM#016   | DUMMY_50_Concatenated_Free_Text_Match_95 |
#      | CFTM#017.txt | CaXrmen Liliana Burlacu                          | 0.95       | CFTM#017   | DUMMY_50_Concatenated_Free_Text_Match_95 |
#
#  @27-3
#  @CFTMRegression
#  @Negative
#  Scenario Outline: 27-3 Verify that CFTM do not generate match.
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
#      | Filename     | Match Data                                        | Message Id | Check Name                               |
#      | CFTM#003.txt | Xa r me nX Xili a naZZZZZ Xurla cuZZ              | CFTM#003   | DUMMY_50_Concatenated_Free_Text_Match_70 |
#      | CFTM#006.txt | Xarmen Xilia naZZZZZ Xurla cuZZ                   | CFTM#006   | DUMMY_50_Concatenated_Free_Text_Match_75 |
#      | CFTM#009.txt | XCarmen XXXXXLi li an aXXXXX Bu rl ac uZZ         | CFTM#009   | DUMMY_50_Concatenated_Free_Text_Match_80 |
#      | CFTM#012.txt | XKim XMehmetiX                                    | CFTM#012   | DUMMY_50_Concatenated_Free_Text_Match_85 |
#      | CFTM#015.txt | Joseph Philippe Pierre Ives Elliott x x z Trudeau | CFTM#015   | DUMMY_50_Concatenated_Free_Text_Match_90 |
#      | CFTM#018.txt | CaXrmenLiliana Burlacu                            | CFTM#018   | DUMMY_50_Concatenated_Free_Text_Match_95 |