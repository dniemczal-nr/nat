#mvn clean verify -Dcucumber.filter.tags="@wlm_regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3267
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3267] Create/Edit/Remove Worldcheck List Filters
  As a Risk System Manager
  I want to create, configure, and manage Worldcls
  check list filters
  So that I can control data visibility and filtering rules

  Background:
    Given I open NetReveal Environment
    # Precondition: Ensure no filter with name "VMNRUPGRX-3267" exists in the system before running

  Scenario Outline: Complete lifecycle of Worldcheck List Filter management
    # STEP 1: Log in as Risk System Manager
    # Expected: Land on application home page with Risk System Manager role visible
    When I log into NetReveal as "<user>"

    # STEP 2: Navigate to Worldcheck List Manager
    # Expected: "Worldcheck List Manager" screen displayed with Select List area/grid containing WORLDCHECK
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"

    # STEP 3: Select the WORLDCHECK list
    # Expected: List Filters section for WORLDCHECK displays with columns (Filter Name, Active/Status, Actions, etc.)
    And I enter value: "WORLDCHECK" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I click on element with XPath: "//td/a[contains(text(), 'WORLDCHECK')]"

    # STEP 4: Create a new filter
    # Expected: "Create Filter" screen/modal opens showing fields for filter details
    When I click button with label: "Create Filter"

    # STEP 5: Enter filter name and save
    # Expected: Returned to List Filters section; newly created filter appears in grid with Active/Status = No/Inactive
    And I generate random value in variable: "FILTER_NAME" with prefix: "VMNRUPGRX-3267_"
    And I enter value: "FILTER_NAME->" to text field with Id: "sys_wlm_section_CreateFilter__sys_wlm_field_createFilterName"
    And I click element by id: "Save"
    And I wait for 3 seconds

    # STEP 6: Open new filter and add at least two criteria rows
    # Expected: Returned to Worldcheck List Manager; filter remains listed with criteria changes reflected
    When I click element by text: "FILTER_NAME->"
    # First criterion row - Add Field/Attribute with Operator and Value
    And I enter value: "(" to text field with Id: "sys_wlm_section_ListFilterDetails__sys_wlm_field_FilterOpenBrackets"
    And I enter value: ")" to text field: "COND_CLOSE_BRACKETS"
    And I click button with label: "Add"
    # Add logical connector (OR) between criteria
    And I select value: "OR" from dropdown list with name: "OPERATOR"
    # Second criterion row - Add Field/Attribute with Operator and Value
    And I enter value: "(" to text field with Id: "sys_wlm_section_ListFilterDetails__sys_wlm_field_FilterOpenBrackets"
    And I enter value: ")" to text field: "COND_CLOSE_BRACKETS"
    And I click button with label: "Add"
    # Submit and return to filter list
    And I click on checkbox with name: "allbox"
    And I click button with label: "Submit"
    And I click button with label: "Back"

    # STEP 7: Edit the filter using the pencil icon
    # Expected: "Edit Filter" screen/modal displays with current filter details loaded
    When I click on element with XPath: "//tr[td/a/span[text()='FILTER_NAME->']]/td[contains(@class, 'editRow')]/a"

    # STEP 8: Update filter name and save
    # Expected: Returned to List Filters section; updated filter name is persisted
    And I generate random value in variable: "FILTER_NAME_V2" with prefix: "VMNRUPGRX-3267_v2_"
    And I enter value: "FILTER_NAME_V2->" to text field with Id: "sys_wlm_section_EditFilter__sys_wlm_field_createFilterName"
    And I click element by id: "Save"

    # STEP 9: Activate the new filter
    # Expected: Filter's Active/Status changes to Yes/Active; visual indicators update
    When I click on element with XPath: "//tr[td/a/span[text()='FILTER_NAME_V2->'] and td/a[@title='Active: No']]//a[@title='Active: No']"
    And I click element by id: "Save"

    # STEP 10: Deactivate the filter
    # Expected: Filter's Active/Status changes to No/Inactive
    When I click on element with XPath: "//tr[td/a/span[text()='FILTER_NAME_V2->'] and td/a[@title='Active: Yes']]//a[@title='Active: Yes']"
    And I click element by id: "Save"

    # STEP 11: Initiate filter deletion
    # Expected: "Delete Filter" confirmation screen/modal displays with filter name and confirmation prompt
    And I click on element with XPath: "//tr[td/a/span[text()='FILTER_NAME_V2->']]/td[contains(@class, 'Delete')]/a"

    # STEP 12: Confirm deletion
    # Expected: Returned to List Filters section; filter no longer appears in list
    And I click element by id: "Delete"

    # Clean up: Logout
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
