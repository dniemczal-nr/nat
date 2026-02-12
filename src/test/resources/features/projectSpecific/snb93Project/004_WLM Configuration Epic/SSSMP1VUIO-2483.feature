#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-636 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@snb_apps_93
@SSSMP1VUIO-2483
@snb_apps_93_2.2.0
@snb_apps_93_004

Feature: SSSMP1VUIO-2483 - Reviewing if Normalization Rules didn't change

  Background:
    Given I open NetReveal Environment

  Scenario: Check if ootb Normalization Rules didn't change as a result of WLM config import.

    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Normalization Manager"
    Then I assert table with id: "SYSWLMAP_norm_RuleSetListNE" contains in any row values:
      |  | 1000 | 1 | Global Rule Set | Reference Default              | Default Rule Set                                  | field.SYSWLMAP_norm_checkbox_MergeFlag.caption |  |  |  | On |
      |  | 1001 | 2 | Global Rule Set | Migrated Global Cleaning Rules | Global Rule Set for migrated global cleaning data | field.SYSWLMAP_norm_checkbox_MergeFlag.caption |  |  |  | On |
      |  | 1003 | 3 | Global Rule Set | Country Global Cleaning Rule   | Global Rule Set for Country Global Cleaning Rule  | field.SYSWLMAP_norm_checkbox_MergeFlag.caption |  |  |  | On |
    Then I confirm the table under this id: "//*[@id='outerSectionSYSWLMAP_NormalizedElements']" has following structure:
      | Data Sources |                     |
      |              | Generic Transaction |
      | Lists        |                     |
