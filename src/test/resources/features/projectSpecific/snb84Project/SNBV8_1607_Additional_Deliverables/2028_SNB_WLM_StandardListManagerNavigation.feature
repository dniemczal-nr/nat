#mvn clean verify -Dcucumber.filter.tags=@SNBv8_2084_StandardListManagerNavigation -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=

@SNBv8_1607_AdditionalDeliverables
@SNBv8_2084_StandardListManagerNavigation

Feature: SNBV8-2084 - On cancelling list editing, user should land on Standard List Manager - Common List screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline:
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I assert that the title of the page contains: "Standard List Manager - Select List"
    When I click link with title: "<title1>"
    And I click link with title: "<title2>"
    And I wait here for: "1" seconds
    And I click button with label: "Back"
    Then I see value: "<value>" in text field with class: "ab-value ab-read-only ab-text-field"
    And I wait here for: "1" seconds
    When I click icon button with hint: "Edit List"
    And I wait here for: "1" seconds
    And I click element by id: "sys_wlm_section_EditStdList_HasUniqueColumnsnb_wlm_button_StdList_Create_Cancel1"
    And I click element with label: "Cancel"
    Then I see value: "<value>" in text field with class: "ab-value ab-read-only ab-text-field"
    And I wait here for: "1" seconds
    When I click icon button with hint: "Edit List"
    And I wait here for: "1" seconds
    And I click button with label: "OK"
    Then I see value: "<value>" in text field with class: "ab-value ab-read-only ab-text-field"

    Examples:
      | user          | title1             | title2              | value              |
      | recordmanager | SAMA Internal List | SAMA Internal Delta | SAMA Internal List |