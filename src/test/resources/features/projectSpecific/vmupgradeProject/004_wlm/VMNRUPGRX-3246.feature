#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3246" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3246
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3246] Verify that IET uses the latest configuration (alert type and thresholds) to process new WLM alerts.

  Background:
  Given I open NetReveal Environment
  Scenario Outline: Incorrect detection engine set for CDD and WLM S&P IET

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Application Builder->View All Application->"
    And I click on element with XPath: "//a[.//text()[contains(., 'Menu Editor')]]"
    And I click on element with XPath: "//span[@id='fhome_cdd']"
    And I click on element with XPath: "//div[contains(@id, 'dhome_cdd')]/div/a[contains(text(), 'Scenario Manager')]"
    And I see part of value: "ENGINE=RTDE" in field: "LAUNCH_ACTION"

    And I logout

    #And I click on element with XPath: ""
    Examples:
      | user  |
      |admin |