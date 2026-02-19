#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_01_background_01_06 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_HO_01_background
@ISPT3_branch_HO_01_background_01_06

Feature: 01 Background - 06 - Change Transaction Filtering Alert Statuses

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_HO_01_background_TF
    @ISPT3_branch_FR_HO_01_background_TF_01_06
  Scenario Outline: I update the alerts statuses for workflow tests
    When I wait for the number of successful batches to increase by at least "19"
    When I update workflow statuses to "<status>" for transactions with 57_bic pointing to it

    Examples:
      | status       |
      #Match Excluded
      | S_WLM_WL_109 | 
      #Released (ME)
      | S_WLM_WL_110 | 
      #Assigned
      | S_WLM_WL_005 | 
      #Possible True Hit
      | S_WLM_WL_031 | 
      #False Positive
      | S_WLM_WL_032 | 
      #Pending
      | S_WLM_WL_004 | 
      #Released L1
      | S_WLM_WL_033 | 
      #Released L1 (M)
      | S_WLM_WL_061 | 
      #Under Investigation L1
      | S_WLM_WL_034 | 
      #Released L1 (S)
      | S_WLM_WL_035 | 
      #QA Review (WLM TF)
      | S_WLM_WL_081 | 
      #QA Review (WLM TF) (M)
      | S_WLM_WL_073 | 
      #QA Review (WLM TF) (L2)
      | S_WLM_WL_099 | 
      #Blocked L1 (M)
      | S_WLM_WL_063 | 
      #To Be Escalated To L2
      | S_WLM_WL_041 | 
      #To Be Escalated To L2 (S)
      | S_WLM_WL_042 | 
      #Under Investigation L2
      | S_WLM_WL_043 | 
      #Block Proposed L2 (M)
      | S_WLM_WL_091 | 
      #Block Investigation L2
      | S_WLM_WL_120 | 
      #Blocked L2
      | S_WLM_WL_055 | 
      #Released L2
      | S_WLM_WL_044 | 
      #Release Proposed L2 (M)
      | S_WLM_WL_079 | 
      #Closed - Massive closure
      | S_WLM_WL_089 | 
      #Blocked and Rejected L1 (M)
      | S_WLM_WL_072 | 
      #Blocked and Rejected L2
      | S_WLM_WL_121 | 
      #Blocked and Freezed L2
      | S_WLM_WL_122 | 
#      | S_WLM_WL_002 | #New
#      | S_WLM_WL_030 | #Pending RFI
#      | S_WLM_WL_016 | #Linked
#      | S_WLM_WL_036 | #Linked - Released L2
#      | S_WLM_WL_037 | #Linked - Blocked L2

  @ignore
  Scenario Outline: Prepare the case to be linked (transaction filtering)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case with following data and save
      | field             | value                 |
      | Name              | NewCaseName           |
      | Description       | NewCaseDescription    |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | Shared                |
    Then I see successfully created Case on case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Type/Sub-Type   | Transaction Filtering  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on TF Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page TF
    And I click save in Outcome Window on Alert Details Page TF
    And I select key action "Link to Existing Case" on Alert Details Page TF
    And I am searching for all Cases in status "Under Investigation L2" and type "Transaction Filtering" on All Cases Page
    And I select the first available case on search for cases worfkflow screen
    And I fill the comment, reason and hit save on "Regrouping of Alerts" and Comment screen

    Examples:
      | user  |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
