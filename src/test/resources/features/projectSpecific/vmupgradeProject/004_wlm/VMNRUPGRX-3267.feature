#mvn clean verify -Dcucumber.filter.tags="@wlm_regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3267
@wlm_regression
@full_regression
@zn_testing

Feature: [VMNRUPGRX-3267] Create/Edit/Remove World check List Filters

  Background:
  Given I open NetReveal Environment
  Scenario Outline: Create/Edit/Remove World check List Filters

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I open menu item: "Watchlist Manager->Lists->Worldcheck"
    #And I click element by text: "List Name"
    Then I enter value: "worldcheck" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
  And I click on
    Examples:
      | user  |
      |test_lpe_risksysmgr |