##mvn clean verify -Dtags="@14" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0531
#
#@ignore
#@14
#@NetReveal
#@P2
#@WLM
#@SWIFT
#Feature: 14 Generate Swift alerts
#
#  Background:
#    Given I open NetReveal Environment
#    And I log into NetReveal as "admin"
#    And I am on Main Menu
#
#  @14-1
#  @Batch
#  @SwiftBatch
#  @Functional
#  Scenario Outline: Generate SWIFT alert using <filename> via batch
#    When I have file "<filename>" available in SVN
#    And I put "SWIFT" batch named "<filename>" from SVN dir "" with its corresponding flag file
#    Then I find matching entry with transaction reference: "<transaction reference>" and check name: "<check name>" in database
#    And I see that the match with transaction reference: "<transaction reference>" was created against index: "<index>"
#    When I open menu item: "Group Work->Transaction Worklist"
#    And I search for an alert with the Transaction Reference: "<transaction reference>"
#    Then Searched alert "<transaction reference>" is displayed in Selected Transactions section
#    When I click on the hyperlink of the newest batch alert containing "<transaction reference>"
#    Then I see a match in the All Matches section with "<check name>" in Check Name column
#    And I see that "<match text>" is highlighted in yellow in the match's entry
#
#    Examples:
#      | filename                | transaction reference | check name | match text | index   |
#      | WLM_SWIFT_BATCH_001.txt | TEST001               | 39_EU_na   | Salih al   | eu_name |
#
#  @14-2
#  @RT
#  @SwiftRealTime
#  @SendTestMessage
#  @Functional
#  Scenario Outline: Generate SWIFT alert using <filename> via Send Test Message
#    When I have file "<filename>" available in SVN
#    And I open menu item: "Services Manager->Send Test Message"
#    And I send this "<filename>" through NetReveal SVN
#    And The message gets successfully processed
#    Then I find matching entry with transaction reference: "<transaction reference>" and check name: "<check name>" in database
#    And I see that the match with transaction reference: "<transaction reference>" was created against index: "<index>"
#    When I am on Main Menu
#    And I open menu item: "Group Work->Transaction Worklist"
#    And I search for an alert with the Transaction Reference: "<transaction reference>"
#    Then Searched alert "<transaction reference>" is displayed in Selected Transactions section
#    When I click on the hyperlink of the newest RT alert containing "<transaction reference>"
#    Then I see a match in the All Matches section with "<check name>" in Check Name column
#    And I see that "<match text>" is highlighted in yellow in the match's entry
#
#    Examples:
#      | filename                | transaction reference | check name | match text | index   |
#      | WLM_SWIFT_BATCH_001.txt | TEST001               | 39_EU_na   | Salih al   | eu_name |