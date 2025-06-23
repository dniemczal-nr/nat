#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3746" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3746
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3746] Verify that IET uses the latest configuration (alert type and thresholds) to process new WLM alerts.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify that IET uses the latest configuration (alert type and thresholds) to process new WLM alerts.
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element by text: "HMT_CONFI_DESIG"
    And I click on checkbox with id: "IsActive"
    And I click element by id: "save"

     #And I click on element with XPath: "//span[@id='fhome_cdd']"
    #And I click on element with XPath: "//div[contains(@id, 'dhome_cdd')]/div/a[contains(text(), 'Scenario Manager')]"
    #And I see value: "ENGINE=RTDE" in field: "LAUNCH_ACTION"
    #When I click on element with XPath: "//span[@id='fmenu-item_Scenario_Manager_-_IETWLMSP_path']"
    #And I click on element with XPath: "//div[contains(@id, 'dmenu-item_Scenario_Manager_-_IETWLMSP_path')]/div/a[contains(text(), 'Scenario Manager')]"
    #And I see value: "ENGINE=RTDE" in field: "LAUNCH_ACTION"

  #Scenario: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition


    #And I logout

    #And I click on element with XPath: ""
    Examples:
      | user  |
      | admin |