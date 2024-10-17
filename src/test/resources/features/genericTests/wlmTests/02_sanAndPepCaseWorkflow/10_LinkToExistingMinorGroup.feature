#mvn clean verify -Dcucumber.filter.tags="@10_LinkToExistingMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmSanAndPep
@10_LinkToExistingMinorGroup
@TESTAUTOAI-687

Feature: WLM - S&P - 010 - Case - Link Case to existing Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Link Case to existing Minor Group (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Minor Groups->Create Minor Group"
    And I fill required fields to create "Sanctions & PEP" Minor Group, remember its name and click save
    Then I assert that Minor Group is created successfully and is in status: "New"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                  |
      | Name              | TF Case Test timestamp |
      | Description       | Test Create TF Case    |
      | Type/Sub-Type     | Sanctions & PEP        |
      | Organization Unit | Group                  |
    Then I see successfully created Case on case Details Page
    When I am getting Case ID from main content on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I search for stored Case ID on All Cases Page
    And I select first available Case checkbox on all Cases Page
    And I link Case to existing Minor Group (mass action) on all Cases Page
    And I select the first available case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Minor Group" Tab in Entities Tab on Case Details Page
    Then I assert that Existing Minor Group is linked to Case in Entities Tab on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Case to existing Minor Group (single action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                  |
      | Name              | TF Case Test timestamp |
      | Description       | Test Create TF Case    |
      | Type/Sub-Type     | Transaction Filtering  |
      | Organization Unit | Group                  |
    Then I see successfully created Case on case Details Page
    When I navigate to "Entities" tab on Case Details Page
    And I navigate to "Minor Group" Tab in Entities Tab on Case Details Page
    And I click key action type: "Link to an Existing Minor Group" on Case Details Page
    And I link Case to Existing Minor Group (single action) on Case Details Page
    Then I assert that Existing Minor Group is linked to Case in Entities Tab on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Case to existing Minor Group (single action) from Minor Group Cases screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Minor Groups->Create Minor Group"
    And I fill required fields to create "Sanctions & PEP" Minor Group, remember its name and click save
    Then I assert that Minor Group is created successfully and is in status: "New"
    When I navigate to "Cases" tab on Minor Group Details Page
    And I link another Case to this Minor Group on Minor Group Details Page
    And I wait for case to be unlocked on Minor Group Details Page
    Then I assert that at least one Case is linked to the Minor Group on Minor Group Details Page

    Examples:
      | user  |
      | admin |