#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-2854" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-2854
@aml_regression
@aml_regression_set_02
@jc_testing
@full_regression

Feature: [VMNRUPGRX-2854] AML Alerts displays QA Flag value as blank inside the alert details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML Alerts displays QA Flag value as blank inside the alert details screen.
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
      | Status          | New                       |
      | QA Flag         | No                        |
    #And I wait for end of the processing
    And I wait here for: "15" seconds
    And I scroll to element with id: "outerSectionVMEIM_AlertsSearchResults"
    And I select the first available alert on All Alerts Page
    And I click element by id: "VMAML__SMAlertManagement_v32tab"
    Then I see text: "N" in : "QA_FLAG"

    Examples:
      | user  |
      | admin |

