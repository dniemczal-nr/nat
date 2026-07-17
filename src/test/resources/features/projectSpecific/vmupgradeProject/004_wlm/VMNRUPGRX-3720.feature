#mvn clean test "-Dapplication.environment=vm_qa2110" "-Dcucumber.filter.tags=@VMNRUPGRX-3720" "-Dbrowser=chrome" "-DcustomBrowserImpl=com.util.ChromeOptionsImpl" "-Dmaximise=true" "-Dwebdriver.chrome.driver=C:\Users\VinaySM\IdeaProjects\beast\chromedriver-win64\chromedriver-win64\chromedriver.exe"

Feature: [VMNRUPGRX-3720] - Intelligent Event Triage (IET) - Changes to OOTB functionality to consider specific types of WLM alert types

  # Test Case 1 (Zephyr): Login to NR
  # Preconditions: valid user account exists, NR URL is reachable, user has access.
  @VMNRUPGRX-3720 @wlm_regression @full_regression @zephyr_tc1
  Scenario Outline: Login to NR and validate authenticated navigation
    Given I open NetReveal Environment
    Then I assert that I am on the NetReveal LoginPage
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    # Optional MFA path: execute in environments where MFA is enabled.
    # Optional drag-and-drop placeholder: add concrete drag source/target once available.
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:

      | user                |
      | test_lpe_risksysmgr |

  @VMNRUPGRX-3720 @wlm_regression @full_regression @zephyr_tc2 @zephyr_new_only
  Scenario Outline: Verify IET processes WLM alerts with New status when active
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    And I click button with label: "Submit"
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOUN,24:IT" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait until WLM Full signal for endofday is marked deleted within "1200" seconds
    And The remembered customer is present in Customers table
    When I wait for 10 seconds
    And I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I assert that Alert status is "New"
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
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I assert that Alert status is "WLM IET Disproved" on Alert Details Page
    When I click on Audit button on Alert Details Page
    Then I assert that following to status: "WLM IET Disproved" is present on Alert Audit Log page
    When I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    And I click button with label: "Submit"
    When I am on Main Menu
    And I am logging out

    Examples:

      | user                |
      | test_lpe_risksysmgr |

  @VMNRUPGRX-3720 @wlm_regression @full_regression @zephyr_tc2 @zephyr_non_new
  Scenario Outline: Verify IET does not process WLM alerts with Assigned status when active
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOU,24:IT" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait until WLM Full signal for endofday is marked deleted within "1200" seconds
    And The remembered customer is present in Customers table
    When I wait for 10 seconds
    And I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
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
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I assert that Alert status is "Assigned" on Alert Details Page
    When I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    And I click button with label: "Submit"
    When I am on Main Menu
    And I am logging out

    Examples:

      | user                |
      | test_lpe_risksysmgr |

  @VMNRUPGRX-3720 @wlm_regression @full_regression @zephyr_tc2 @zephyr_non_new
  Scenario Outline: Verify IET does not process WLM alerts with Referred status when active
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOUN,24:IT" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait until WLM Full signal for endofday is marked deleted within "1200" seconds
    And The remembered customer is present in Customers table
    When I wait for 10 seconds
    And I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I select key action type: "Assign"
    And I hove over Key Actions button
    And I click button with label: "Refer"
    And I click button with label: "Save"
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
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I assert that Alert status is "Referred" on Alert Details Page
    When I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    And I click button with label: "Submit"
    When I am on Main Menu
    And I am logging out

    Examples:

      | user                |
      | test_lpe_risksysmgr |

  @VMNRUPGRX-3720 @wlm_regression @full_regression @zephyr_tc2 @zephyr_non_new
  Scenario Outline: Verify IET does not process WLM alerts with Ringfenced status when active
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOUN,24:IT" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait until WLM Full signal for endofday is marked deleted within "1200" seconds
    And The remembered customer is present in Customers table
    When I wait for 10 seconds
    And I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I hove over Key Actions button
    Then I click button with label: "Ringfence"
    And I click button with label: "Save"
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
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I assert that Alert status is "Ringfenced" on Alert Details Page
    When I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    And I click button with label: "Submit"
    When I am on Main Menu
    And I am logging out

    Examples:

      | user                |
      | test_lpe_risksysmgr |

  @VMNRUPGRX-3720 @wlm_regression @full_regression @zephyr_tc2 @zephyr_idempotency
  Scenario Outline: Verify IET idempotency for already processed WLM alert
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOUN,24:IT" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait until WLM Full signal for endofday is marked deleted within "1200" seconds
    And The remembered customer is present in Customers table
    When I wait for 10 seconds
    And I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is selected
    Then I click button with label: "Submit"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I assert that Alert status is "WLM IET Disproved" on Alert Details Page
    When I wait for 120 seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I assert that Alert status is "WLM IET Disproved" on Alert Details Page
    When I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    And I click button with label: "Submit"
    When I am on Main Menu
    And I am logging out

    Examples:

      | user                |
      | test_lpe_risksysmgr |

  # Equivalent race-condition coverage with available status transition in this environment.
  # New -> Assigned is used here as executable equivalent to New -> In Progress.
  @VMNRUPGRX-3720 @wlm_regression @full_regression @zephyr_tc2 @zephyr_race_condition
  Scenario Outline: Verify alert changed from New to Assigned while IET active is not reprocessed
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I open NetReveal Environment
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "NAT_AB_" from template, edit it with "6:Mehdi,8:KAMMOUN,10:Mehdi KAMMOUN,24:IT" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait until WLM Full signal for endofday is marked deleted within "1200" seconds
    And The remembered customer is present in Customers table
    When I wait for 10 seconds
    And I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    And I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is selected
    Then I click button with label: "Submit"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I select key action type: "Assign"
    When I wait for 120 seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I click button with label: "Search"
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I assert that Alert status is "Assigned" on Alert Details Page
    When I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    And I click element with label: "SANCTIONS"
    Then I ensure the checkbox with id "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive" is deselected
    And I click button with label: "Submit"
    When I am on Main Menu
    And I am logging out

    Examples:

      | user                |
      | test_lpe_risksysmgr |