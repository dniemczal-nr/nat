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
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types->"
    And I click on element with XPath: "//a[@title="Alert Type Code: HMT_CONFI_DESIG"]"

     #And I click on element with XPath: "//span[@id='fhome_cdd']"
    #And I click on element with XPath: "//div[contains(@id, 'dhome_cdd')]/div/a[contains(text(), 'Scenario Manager')]"
    #And I see value: "ENGINE=RTDE" in field: "LAUNCH_ACTION"
    #When I click on element with XPath: "//span[@id='fmenu-item_Scenario_Manager_-_IETWLMSP_path']"
    #And I click on element with XPath: "//div[contains(@id, 'dmenu-item_Scenario_Manager_-_IETWLMSP_path')]/div/a[contains(text(), 'Scenario Manager')]"
    #And I see value: "ENGINE=RTDE" in field: "LAUNCH_ACTION"

  #Scenario: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    #Given I create a customer with "SANITY_" from template, for "0306900000", edit it with "0:20220531000000,25:AF,26:AF,27:AF" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    When I increment endofday by one for orgUnit code: "0306900000"
    And I read and store date from endofday file from BATCH server for orgUnit code: "0306900000"
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into "0306900000" orgunit directory
    And I check the number of delta screening signals from last 12 hours and store it
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    When I create empty CCL file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" and save it
    And I increment endofday by one for orgUnit code: "0306900000"
    And I read and store date from endofday file from BATCH server for orgUnit code: "0306900000"
    And I insert file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./" with correct end of day into "0306900000" orgunit directory
    And I delete the file "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted delta signals increased by "1" than stored for "1800" seconds
    And The remembered customer is present in Customers table
    And The remembered customer has an open alert

    #And I logout

    #And I click on element with XPath: ""
    Examples:
      | user  |
      |admin |