#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3736" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3736
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3736] - Verify that authorized users can exclude specific WLM alert types (e.g., OWL) from IET processing.

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment

  Scenario Outline: Verify that authorized users can exclude specific WLM alert types (e.g., Sanctions) for IET processing
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    Then I click button with label: "Submit"
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOUN" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted signals increased by "1" than stored for "900" seconds
    And The remembered customer is present in Customers table
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I get table with name "VMEIM_CustomerAlertsList_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field  | value             |
      | Status | WLM IET Disproved |

    Examples:

      | user                |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |

  Scenario Outline: Check if specified menu items are not displayed
    When I log into NetReveal as "<user-negative>"
    And I am on Main Menu
    Then I assert that menu item: "Administration->Maintenance->IET WLM Alert Types" "is not" available

    Examples:

      | user-negative   |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_mgr    |
      | test_lpe_snrinv |

