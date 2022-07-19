##mvn clean verify -Dtags="@33" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@33
#
#Feature: 33 User Group
#
#  Background:
#    Given I open NetReveal Environment
#
#  @33-1
#  @Sanity
#  @Sanity33-1
#  @Authentication
#  @CreateGroup
#  @Administration
#  @Groups
#  @Functional
#  Scenario: Create a group and add members to it
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Administration->Authentication->Create Group"
#    And I create a new user group with following data:
#      | field       | value                |
#      | Name        | Test User Group 33-1 |
#      | Description | test                 |
#    And I click on link with text: "Group Members"
#    And I add user "wlminvestigator" to group on Group Details screen
#    Then I assert that I see user "wlminvestigator" in Member Of list
#    And I am on Main Menu
#    And I log out