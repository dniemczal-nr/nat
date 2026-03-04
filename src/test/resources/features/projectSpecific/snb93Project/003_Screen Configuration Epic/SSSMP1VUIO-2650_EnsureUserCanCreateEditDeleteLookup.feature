#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2650 -Dheadless=false


@snb_apps_93
@SSSMP1VUIO-2650
@snb_apps_93_2.03.0
@snb_apps_93_003


Feature: SSSMP1VUIO-2650-Lookup Create Edit and Delete actions

    Background:
        Given I open NetReveal Environment

    Scenario Outline: Verify if snb_it_admin can Add, Delete and Update lookup
        When I log into NetReveal as "<users>"
        When I am on Main Menu
        And I open menu item: "Administration->Maintenance->Lookup List"
        When I click "Add Lookup Type and Code" button on the lookup edit screen
        And I enter value: "AAALookup Test" to text field with Id: "EIM_Lookup_TypeAndCode_Add__EIM_Lookup_Add_Type"
        And I enter value: "Lookup" to text field with Id: "EIM_Lookup_TypeAndCode_Add__EIM_Lookup_Add_Code"
        And I enter value: "Lookup Test3" to text field with Id: "EIM_Lookup_TypeAndCode_Add__EIM_Lookup_Add_Desc"
        And I enter value: "Lookup Test4" to text field with Id: "EIM_Lookup_TypeAndCode_Add__EIM_Lookup_Add_Desc2"
        And I enter value: "Lookup Test5" to text field with Id: "EIM_Lookup_TypeAndCode_Add__EIM_Lookup_Add_Desc3"
        And I enter value: "Lookup Test6" to text field with Id: "EIM_Lookup_TypeAndCode_Add__EIM_Lookup_Add_Desc4"
        And I enter value: "Lookup Test7" to text field with Id: "EIM_Lookup_TypeAndCode_Add__EIM_Lookup_Add_Desc5"
        Then I click "Submit" button on the lookup edit screen
        And I am on Main Menu
        And I open menu item: "Administration->Maintenance->Lookup List"
        And I open lookup type "AAALookup Test" from the lookup list
        Then I assert that following Code and Description pairs are present in the Lookups table:
            | Lookup | Lookup Test3     |
        Then I click "Edit Lookup" in the context menu for the first item on the lookup list
        And I enter value: "a" to text field with Id: "EIM_Lookup_Edit__EIM_Lookup_Desc"
        And I enter value: "b" to text field with Id: "EIM_Lookup_Edit__EIM_Lookup_Desc2"
        And I enter value: "c" to text field with Id: "EIM_Lookup_Edit__EIM_Lookup_Desc3"
        And I enter value: "d" to text field with Id: "EIM_Lookup_Edit__EIM_Lookup_Desc4"
        And I enter value: "e" to text field with Id: "EIM_Lookup_Edit__EIM_Lookup_Desc5"
        Then I click "Submit" button on the lookup edit screen
        Then I click "Delete Lookup" in the context menu for the first item on the lookup list
        Then I click "Delete" button on the lookup edit screen

        Examples:
            | users |
            | snb_it_admin |