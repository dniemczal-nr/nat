#mvn clean verify -Dcucumber.filter.tags="@PRO_125_Alert_Case_Keyactionsmissing"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_125_Alert_Case_Keyactionsmissing
@BHFSGEP-3929
@screenshot

Feature: Project Specific - 125 - Alert/Case Key actions missing

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert/Case Key actions missing
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "<id>" to text field with Id: "EIM_SearchCase_1__EIM_SearchCaseIdentifier_4"
    And I click element by id: "EIM_SearchOtherAttributes"
    And I am searching for all Cases in status "Under Investigation" and type "ACH" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I see link with text: "<key actions>"
    And I see value: "Assign" in field: "textbutton left" in section name: "<key actions>"

    Examples:
      | user  | id | status id | key actions                      | domain id | button |
      | admin | c% |           | Under Investigation: Key Actions | ACH       |        |


