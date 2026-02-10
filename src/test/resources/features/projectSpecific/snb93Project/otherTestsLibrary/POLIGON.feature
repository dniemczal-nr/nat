#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev93 -Dcucumber.filter.tags=@SSSMP1VUIO-e2eRejectReject -Dheadless=false


@snb_apps_93
#@snb_apps_93_2.02.0
@hutapoligon
#@snb_apps_93_005

Feature: SSSMP1VUIO-1107 - The Assign mass action button is not implemented
  
  Background:
    Given I open NetReveal Environment
  
  Scenario: Prepare Inactive Compliance alerts
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Normalization Manager"
    And I wait for end of the processing
    Then I assert table with id: "SYSWLMAP_norm_RuleSetListNE" contains in any row values:
      |  | 1000 | 1 | Global Rule Set | Reference Default              | Default Rule Set                                  | field.SYSWLMAP_norm_checkbox_MergeFlag.caption |  |  |  | On |
      |  | 1001 | 2 | Global Rule Set | Migrated Global Cleaning Rules | Global Rule Set for migrated global cleaning data | field.SYSWLMAP_norm_checkbox_MergeFlag.caption |  |  |  | On |
      |  | 1003 | 3 | Global Rule Set | Country Global Cleaning Rule   | Global Rule Set for Country Global Cleaning Rule  | field.SYSWLMAP_norm_checkbox_MergeFlag.caption |  |  |  | On |
