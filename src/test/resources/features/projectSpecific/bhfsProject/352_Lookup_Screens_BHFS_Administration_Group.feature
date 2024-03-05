#mvn clean verify -Dcucumber.filter.tags="@352_Lookup_Screens_BHFS_Administration_Group" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@352_Lookup_Screens_BHFS_Administration_Group
@BHFS-4701
@screenshot

Feature: Project Specific - 352 - Check Lookup Screens from BHFS Administration Group

  Background:
    Given I open NetReveal Environment

  @BHFS-3792
  Scenario Outline: Check Lookup Screens from BHFS Administration Group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues Priority List"
    Then I see link with text: "<queue>"
    When I click element by text: "<queue>"
    And I click element by text: "CA-NonSanctions"
    And I enter value: "1001" to text field with Id: "EIMBHFS_Lookup_Edit__EIMBHFS_Lookup_Desc"
    And I click element by id: "save_spanicon"
    Then I see warning containing message: "Priority cannot be greater than 1000"
    When I enter value: "275" to text field with Id: "EIMBHFS_Lookup_Edit__EIMBHFS_Lookup_Desc"
    And I click element by id: "save_spanicon"
    Then I look for on DB lookup table with value "275" for "<queue>" lookup queue
    When I click element by text: "CA-NonSanctions"
    And I enter value: "1000" to text field with Id: "EIMBHFS_Lookup_Edit__EIMBHFS_Lookup_Desc"
    And I click element by id: "save_spanicon"
    Then I see text: "1000" in: "cell_EIMBHFS_Lookup_Desc"
    And I look for on DB lookup table with value "1000" for "<queue>" lookup queue

    Examples:
     | user     | queue            |
     | admin    | WLM_L1_QUEUE     |
     | admin    | WLM_L2_QUEUE     |

  @BHFS-3792
  Scenario Outline: Check if user can see manu element Administration->Queuing and Routing->Manage Queues Priority List
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "Administration->Queuing and Routing->Manage Queues Priority List" is "not visible"

    Examples:
      | user                    |
      | test-wlminvestigator    |

