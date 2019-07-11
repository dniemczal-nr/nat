#mvn clean verify -Dtags="@14" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0531

@ignore
@14
@NetReveal
@P2
@WLM
@SWIFT
Feature: Verification of the batch and real-time SWIFT processing

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu

  @14-1
  @Batch
  @SwiftBatch
  @Functional
  Scenario Outline: SWIFT messages - Batch
    And I have file "<filename>" available in SVN
    When I copy "<filename>" and "<filename flag>" from SVN to "<SWIFT>" batch directory using "<temporary directory>"
    Then I have found matching entry with transaction reference: "<transaction reference>" and check name: "<check name>" in database
    And I see that the match with transaction reference: "<transaction reference>" was created against index: "<index>"
    When I open menu item: "Group Work->Transaction Worklist"
    And I search for an alert with the Transaction Reference: "<transaction reference>"
    Then Searched alert "<transaction reference>" is displayed in Selected Transactions section
    When I click on the hyperlink of the newest batch alert containing "<transaction reference>"
    Then I see a match in the All Matches section with "<check name>" in Check Name column
    And I see that "<match text>" is highlighted in yellow in the match's entry

    Examples:
      | filename                | filename flag                | temporary directory | transaction reference | check name | match text | index   |
      | WLM_SWIFT_BATCH_001.txt | WLM_SWIFT_BATCH_001.txt.flag | batchSwift          | TEST001               | 39_EU_na   | Salih al   | eu_name |

  @14-2
  @RT
  @SwiftRealTime
  @SendTestMessage
  @Functional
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