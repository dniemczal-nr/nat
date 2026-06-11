#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2650 -Dheadless=false


@snb_apps_93
@SSSMP1VUIO-2650
@snb_apps_93_2.03.0
@snb_apps_93_003


Feature: SSSMP1VUIO - 2650-Lookup Create Edit and Delete actions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if snb_it_admin can Add, Delete and Update lookup
    When I log into NetReveal as "<users>"
    When I am on Main Menu
    And I open menu item: "Administration->Maintenance->Lookup List"
    And I open lookup type "PreScreening Second Response" from the lookup list
    And I click "Add PreScreening Second Response Lookup" button on the lookup edit screen
    And I assert that I can see any element with text "PreScreening Second Response"
    And I enter value: "1CODE_TEST" to text field with Id: "EIM_Lookup_Add__EIM_Lookup_Add_Code"
    And I enter value: "1LOOKUP_DESC_TEST" to text field with Id: "EIM_Lookup_Add__EIM_Lookup_Add_Desc"
    And I enter value: "1LOOKUP_DESC2_TEST" to text field with Id: "EIM_Lookup_Add__EIM_Lookup_Add_Desc2"
    And I enter value: "1LOOKUP_DESC3_TEST" to text field with Id: "EIM_Lookup_Add__EIM_Lookup_Add_Desc3"
    And I enter value: "1LOOKUP_DESC4_TEST" to text field with Id: "EIM_Lookup_Add__EIM_Lookup_Add_Desc4"
    And I enter value: "1LOOKUP_DESC5_TEST" to text field with Id: "EIM_Lookup_Add__EIM_Lookup_Add_Desc5"
    And I click "Submit" button on the lookup edit screen
    And I click "Edit Lookup" in the context menu for the first item on the lookup list
    And I assert that I can see any element with text "PreScreening Second Response"
    And I assert that I can see any element with text "CODE_TEST"
    And I enter value: "a" to text field with Id: "EIM_Lookup_Edit__EIM_Lookup_Desc"
    And I enter value: "b" to text field with Id: "EIM_Lookup_Edit__EIM_Lookup_Desc2"
    And I enter value: "c" to text field with Id: "EIM_Lookup_Edit__EIM_Lookup_Desc3"
    And I enter value: "d" to text field with Id: "EIM_Lookup_Edit__EIM_Lookup_Desc4"
    And I enter value: "e" to text field with Id: "EIM_Lookup_Edit__EIM_Lookup_Desc5"
    Then I click "Submit" button on the lookup edit screen
    Then I click "Delete Lookup" in the context menu for the first item on the lookup list
    Then I click "Delete" button on the lookup edit screen
    Then I am logging out

    Examples:
      | users        |
      | snb_it_admin |