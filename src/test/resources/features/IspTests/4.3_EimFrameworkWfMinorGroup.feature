#mvn clean verify -Dtags="@AML_EIM_WORKFLOW_ACTION_4_3" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@ignore

Feature: EIM Workflow 4.3 - Minor Groups - Permissions

  Background:
    Given I open NetReveal Environment

  @AML_EIM_WORKFLOW_ACTION_4_3
    @AML_EIM_WORKFLOW_ACTION_4_3_1
  Scenario Outline: Checking if user with permissions can create a Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Minor Groups->Create Minor Group"
    And I fill required fields and save to create a Minor Group
    Then I assert that Minor Group is created successfully and is in status: "New"

    Examples:
      | user        |
      | admin       |
      | aml_officer |
      | aml_analyst |


  @AML_EIM_WORKFLOW_ACTION_4_3
    @AML_EIM_WORKFLOW_ACTION_4_3_2
  Scenario Outline: Checking if user with permissions can execute Close Key Action on Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And And I am searching for all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I select key action type: "Close" on Minor Groups Details Page
    Then I assert that Minor Group status is "Closed"

    Examples:
      | user        |
      | admin       |
      | aml_officer |
      | aml_analyst |


  @AML_EIM_WORKFLOW_ACTION_4_3
    @AML_EIM_WORKFLOW_ACTION_4_3_3
  Scenario Outline: Checking if user with permissions can execute Assign Key Action on Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And And I am searching for all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I select key action type: "Assign" on Minor Groups Details Page
    And I select group "admin lastname" to whom the Minor Group will be assigned
    Then I assert that Minor Group is assigned to "admin"

    Examples:
      | user        |
      | admin       |
      | aml_officer |
      | aml_analyst |


  @AML_EIM_WORKFLOW_ACTION_4_3
    @AML_EIM_WORKFLOW_ACTION_4_3_4
  Scenario Outline: Checking if user with permissions can Edit Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And And I am searching for all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I am updating description area with text on Minor Group Details Page
    Then I assert that description area contains text entered during the edition on Minor Group Details Page

    Examples:
      | user        |
      | admin       |
      | aml_officer |
      | aml_analyst |


  @AML_EIM_WORKFLOW_ACTION_4_3
    @AML_EIM_WORKFLOW_ACTION_4_3_5
  Scenario Outline: Checking if user with permissions can execute Reopen Key Action on Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And And I am searching for all Minor Groups in status "Closed" on All Minor Groups Page
    And I select first available Minor Group
    And I select key action type: "Reopen" on Minor Groups Details Page
    Then I assert that Minor Group status is "New"

    Examples:
      | user        |
      | admin       |
      | aml_officer |
      | aml_analyst |


  @AML_EIM_WORKFLOW_ACTION_4_3
    @AML_EIM_WORKFLOW_ACTION_4_3_6
  Scenario Outline: Checking if user with permissions can add Note to Minor Group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And And I am searching for all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I select Notes button from Assemble and View Information section on Minor Groups Details Page
    And I am adding a note to Minor Group
    Then I assert that Minor Group has added note with the specific text

    Examples:
      | user        |
      | admin       |
      | aml_officer |
      | aml_analyst |