#mvn clean verify -Dcucumber.filter.tags="@GEN_155_LinkTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

  #Functionality Not working as intednded

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@All
@OOTB_EIM
@GEN_155_LinkTask
@ignore

Feature: Permissions - 155 - Case - Link Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value               |
      | Date From | 01/01/2000          |
      | Status    | Under Investigation |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Task" tab on Case Details Page
    And I add a Task if there is no Task added on Case Details Page
    And I access first Task by clicking Task description on Case Details Page
    And I navigate to "Linked to Case(s)" Tab in Task Tab on Case Details Page
    And I link another Case to Task on Case Details Page
#    Then I assert that selected Case is linked to Task on Case Details Page

    Examples:
      | user  |
      | admin |