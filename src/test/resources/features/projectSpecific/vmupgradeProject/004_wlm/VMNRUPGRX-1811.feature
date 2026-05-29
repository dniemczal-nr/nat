#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1811" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1811
@wlm_regression
@full_regression
@wlm_regression_set_01

Feature: [VMNRUPGRX-1811] - Detailed View of a match - List Description is visible for Worldcheck under List details section
  Background:
    Given I open NetReveal Environment
  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    Then I enter value: "Worldcheck" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I click on element with XPath: "/html/body/table/tbody/tr/td[1]/div/div[2]/div/div/div[2]/div/div/div[4]/div/div[2]/table/tbody/tr/td[2]/a"
    And I assert that I can see any element with text "Main Worldcheck List" at XPath "//*[@id='sectionContent-section2244']/form/table/tbody/tr[2]/td/span[2]/span"
#    And I assert that I can see any element with text "Main Worldcheck List" at XPath "/html/body/table/tbody/tr[1]/td[2]/div/div[2]/div/div/div[2]/form/table/tbody/tr[2]/td/span[2]/span"
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |