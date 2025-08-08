#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3735" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3735
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3735] - Verify that authorized users can include specific WLM alert types (e.g., Sanctions) for IET processing.

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment

  Scenario Outline: Verify that authorized users can include specific WLM alert types (e.g., Sanctions) for IET processing
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOUN,24:IT" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait until WLM Full signal for endofday is marked deleted within "900" seconds
    And The remembered customer is present in Customers table
    When I log into NetReveal as "<user>"
    And I am on Main Menu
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
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "WLM IET Disproved" on Alert Details Page

    Examples:
      | user                |
      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#
#  Scenario Outline: Check if specified menu items are not displayed
#    When I log into NetReveal as "<user-negative>"
#    And I am on Main Menu
#    Then I assert that menu item: "Administration->Maintenance->IET WLM Alert Types" "is not" available
#
#    Examples:
#      | user-negative   |
#      | test_lpe_inv    |
#      | test_lpe_supr   |
#      | test_lpe_mgr    |
#      | test_lpe_snrinv |
#
#  Scenario Outline: Deselecting IET checkbox
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
#    And I click element with label: "SANCTIONS"
#    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
#    And I click button with label: "Submit"
#
#    Examples:
#      | user  |
#      | admin |
