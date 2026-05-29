#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-4242" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-4242
@wlm_regression
@full_regression
@wlm_regression_set_03

Feature: [VMNRUPGRX-4242] Verify that IET uses the latest configuration (alert type and thresholds) to process new WLM alerts.

  Background:
  Given I open NetReveal Environment

  Scenario Outline: Incorrect detection engine set for CDD and WLM S&P IET

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Application Builder->View All Application->"
    And I click on element with XPath: "//a[.//text()[contains(., 'Menu Editor')]]"
    And I click on element with XPath: "//span[@id='fhome_cdd']"
    And I click on element with XPath: "//div[contains(@id, 'dhome_cdd')]/div/a[contains(text(), 'Scenario Manager')]"
    And I see value: "ENGINE=RTDE" in field: "LAUNCH_ACTION"
    When I click on element with XPath: "//span[@id='fmenu-item_Scenario_Manager_-_IETWLMSP_path']"
    And I click on element with XPath: "//div[contains(@id, 'dmenu-item_Scenario_Manager_-_IETWLMSP_path')]/div/a[contains(text(), 'Scenario Manager')]"
    And I see value: "ENGINE=RTDE" in field: "LAUNCH_ACTION"

    Examples:
      | user  |
      |admin |