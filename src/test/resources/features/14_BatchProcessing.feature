#mvn clean verify -Dtags="@14" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@14
@WLM
@Batch

Feature: 14 Verify batch processing

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @14-1
  @WlmBatchSwift
  @Positive
  @Functional
  @NetReveal
  @P1
  Scenario: 14-1 Verify that user can process SWIFT batch via gui
    When I open menu item: ""
    And I download "14_SendBatchTestMessage.txt" file from SVN into "TestFiles/SWIFT" directory
    And I have file "<string>" available in SVN
    And I provide and submit a batch processing criteria on Batch Processing screen:
      | field                   | value                                       |
      | Data Sources            | SWIFT                                       |
      | Data Source Transformer | SWIFT Transformer                           |
      | Entire File Path        | TestFiles/SWIFT/14_SendBatchTestMessage.txt |
    Then I see "CFG-20009 -Workflow action completed." message on Batch Process Monitor screen
    When I am on Main Menu
    And I open menu item: "<string>"
    When I open menu item: "Group Work->Transaction Worklist"
    And I search for an alert with the Transaction Reference: "T05+2916/2685489"
    Then Searched alert "T05+2916/2685489" is displayed in Selected Transactions section
    When I click on the hyperlink of the newest batch alert containing "T05+2916/2685489"
    Then I see a match in the All Matches section with "50_EU_na" in Check Name column
    And I see that "FARC" is highlighted in yellow in the match's entry
    And I am on Main Menu
    And I log out

