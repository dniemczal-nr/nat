#mvn clean verify -Dcucumber.filter.tags=@T3_01_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_FR_IMI_CIB_01_background_TF
@ISPT3_branch_FR_IMI_CIB_01_background_TF_01_06

Feature: 01 Background - 06 - Change Transaction Filtering Alert Statuses

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I update the alerts statuses for workflow tests
    When I wait for the number of successful batches to increase by at least "16"
    When I update workflow statuses to "<status>" for transactions with 57_bic pointing to it

    Examples:
      | status       |
      | S_WLM_WL_005 |
      | S_WLM_WL_080 |
      | S_WLM_WL_092 |
      | S_WLM_WL_046 |
      | S_WLM_WL_071 |
      | S_WLM_WL_091 |
      | S_WLM_WL_095 |
      | S_WLM_WL_085 |
      | S_WLM_WL_047 |
      | S_WLM_WL_103 |
      | S_WLM_WL_072 |
      | S_WLM_WL_102 |
      | S_WLM_WL_032 |
      | S_WLM_WL_070 |
      | S_WLM_WL_094 |
      # | S_WLM_WL_016 | # Linked
      | S_WLM_WL_101 |
      | S_WLM_WL_054 |
      | S_WLM_WL_077 |
      | S_WLM_WL_036 |
      | S_WLM_WL_093 |
      | S_WLM_WL_002 |
      | S_WLM_WL_004 |
      | S_WLM_WL_084 |
      | S_WLM_WL_030 |
      | S_WLM_WL_090 |
      | S_WLM_WL_031 |
      | S_WLM_WL_096 |
      | S_WLM_WL_083 |
      | S_WLM_WL_081 |
      | S_WLM_WL_086 |
      | S_WLM_WL_099 |
      | S_WLM_WL_087 |
      | S_WLM_WL_098 |
      | S_WLM_WL_073 |
      | S_WLM_WL_079 |
      | S_WLM_WL_100 |
      | S_WLM_WL_033 |
      | S_WLM_WL_075 |
      | S_WLM_WL_035 |
      | S_WLM_WL_044 |
      | S_WLM_WL_078 |
      | S_WLM_WL_082 |
      | S_WLM_WL_051 |
      | S_WLM_WL_041 |
      | S_WLM_WL_042 |
      | S_WLM_WL_048 |
      | S_WLM_WL_088 |
      | S_WLM_WL_076 |
      | S_WLM_WL_034 |
      | S_WLM_WL_043 |
      | S_WLM_WL_074 |
      | S_WLM_WL_097 |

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
