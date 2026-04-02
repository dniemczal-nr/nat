#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3981" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3981
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3981] - Verify that IET processes only WLM alerts with a "New" status when active.

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment

  Scenario Outline: Verify that IET not processes WLM alerts with a "Assigned" status when active
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOU,24:IT" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    #And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait until WLM Full signal for endofday is marked deleted within "900" seconds
    And The remembered customer is present in Customers table
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I select key action type: "Assign"
    When I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is selected
    Then I click button with label: "Submit"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I assert that Alert status is "Assigned" on Alert Details Page
    When I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    And I click button with label: "Submit"

    Examples:

      | user                |
      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#
#  Scenario Outline: Verify that IET not processes WLM alerts with a "Referred" status when active
#    When I increment endofday by one
#    And I read and store date from endofday file from BATCH server
#    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOUN,24:IT" and put it into the file
#    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
#    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
#    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
#    Then I wait until WLM Full signal for endofday is marked deleted within "900" seconds
#    And The remembered customer is present in Customers table
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I select key action type: "Assign"
#    And I hove over Key Actions button
#    And I click button with label: "Refer"
#    And I click button with label: "Save"
#    When I am on Main Menu
#    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
#    And I click element with label: "SANCTIONS"
#    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is selected
#    Then I click button with label: "Submit"
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I wait for end of the processing
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I assert that Alert status is "Referred" on Alert Details Page
#    When I am on Main Menu
#    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
#    And I click element with label: "SANCTIONS"
#    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
#    And I click button with label: "Submit"
#
#    Examples:
#
#      | user                |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#
#  Scenario Outline: Verify that IET not processes WLM alerts with a "Ringfenced" status when active
#    When I increment endofday by one
#    And I read and store date from endofday file from BATCH server
#    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOUN,24:IT" and put it into the file
#    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
#    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
#    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
#    Then I wait to have number of deleted signals increased by "1" than stored for "900" seconds
#    And The remembered customer is present in Customers table
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I wait for end of the processing
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    And I hove over Key Actions button
#    Then I click button with label: "Ringfence"
#    And I click button with label: "Save"
#    When I am on Main Menu
#    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
#    And I click element with label: "SANCTIONS"
#    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is selected
#    Then I click button with label: "Submit"
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I wait for end of the processing
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I assert that Alert status is "Ringfenced" on Alert Details Page
#    When I am on Main Menu
#    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
#    And I click element with label: "SANCTIONS"
#    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
#    And I click button with label: "Submit"
#
#    Examples:
#
#      | user                |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#
#  Scenario Outline: Verify that IET processes WLM alerts with a "New" status when active
#    When I increment endofday by one
#    And I read and store date from endofday file from BATCH server
#    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOUN,24:IT" and put it into the file
#    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
#    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
#    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
#    Then I wait to have number of deleted signals increased by "1" than stored for "900" seconds
#    And The remembered customer is present in Customers table
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I wait for end of the processing
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    And I assert that Alert status is "New"
#    When I am on Main Menu
#    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
#    And I click element with label: "SANCTIONS"
#    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is selected
#    Then I click button with label: "Submit"
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field                | value      |
#      | Created Between/From | 01/01/2015 |
#    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
#    And I click button with label: "Search"
#    And I wait for end of the processing
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    Then I assert that Alert status is "WLM IET Disproved" on Alert Details Page
#    When I am on Main Menu
#    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
#    And I click element with label: "SANCTIONS"
#    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
#    And I click button with label: "Submit"
#
#    Examples:
#
#      | user                |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |