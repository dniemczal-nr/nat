#mvn clean verify -Dtags="@SwiftBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0599

@SEPA
@SWIFT
@SendTestMessage
Feature: Verification of the detection checks connected with index ofac_name

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu

  @SwiftBatch
  Scenario Outline: SWIFT messages - Batch
    And I have file "<filename>" available in SVN
   # When I copy "<filename>" and "<filename flag>" from SVN to server using "<temporary directory>"
    #Then I have found matching entry with transaction reference: "<transaction reference>" and check name: "<check name>" in database
    #And I see that the match with transaction reference: "<transaction reference>" was created against index: "<index>"
    #When I open menu item: "Group Work->Transaction Worklist"
    #And I search for an alert with the Transaction Reference: "<transaction reference>"
    #Then Searched alert "<transaction reference>" is displayed in Selected Transactions section
    #When I click on the hyperlink of the newest batch alert containing "<transaction reference>"
    #Then I see a match in the All Matches section with "<check name>" in Check Name column
    #And I see that "<match text>" is highlighted in yellow in the match's entry

    Examples:
      | filename                | filename flag                | temporary directory | transaction reference | check name | match text | index   |
      | WLM_SWIFT_BATCH_002.txt | WLM_SWIFT_BATCH_002.txt.flag | batchSwift          | TEST002               | 39_EU_na   | Salih al   | eu_name |

  @SwiftRealTime
  Scenario Outline: SWIFT messages - Real Time
    And I have file "<filename>" available in SVN
    When I open menu item: "Services Manager->Send Test Message"
    And I send this "<filename>" through NetReveal SVN
    And The message gets successfully processed
    Then I have found matching entry with transaction reference: "<transaction reference>" and check name: "<check name>" in database
    And I see that the match with transaction reference: "<transaction reference>" was created against index: "<index>"
    When I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I search for an alert with the Transaction Reference: "<transaction reference>"
    Then Searched alert "<transaction reference>" is displayed in Selected Transactions section
    When I click on the hyperlink of the newest RT alert containing "<transaction reference>"
    Then I see a match in the All Matches section with "<check name>" in Check Name column
    And I see that "<match text>" is highlighted in yellow in the match's entry

    Examples:
      | filename                | transaction reference | check name | match text | index   |
      | WLM_SWIFT_BATCH_001.txt | TEST001               | 39_EU_na   | Salih al   | eu_name |


  @SepaBatch
  Scenario: SWIFT messages - Batch
    And I have file "<filename>" available in SVN

    When I copy "<filename>" and "<filename flag>" from SVN to server using "<temporary directory>"
    Then I found following records in DB:
      | transaction reference | check name | index   |
      | TEST002               | 39_EU_na   | eu_name |
      | TEST002               | 46_EU_NA   | eu_name |
    When I open menu item: "Group Work->All Screening Batches"
    And I search for batch file with name 'WLM_testpacs8batch10*'
    Then Searched batch file has 13 Alerts assigned to it

  @SepaBatchLoad
  Scenario: SWIFT messages - Batch with 20000 transactions
    And I have file "testpacs8batch10.txt*" available in SVN
    #When I copy files "testpacs8batch10.txt" and "testpacs8batch10.txt.flag" from SVN to server using temporary directory "batchSepa"
    #When I open menu item: "Group Work->All Screening Batches"
    And I search for batch file with name "testpacs8batch10.txt*"
    #Then Searched batch file has 20000 Alerts assigned to it
