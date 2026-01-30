#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-5522" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-5522
@2.9_regression
@full_regression
@aml_regression

Feature: [VMNRUPGRX-5522]  How do we view a list of the users in a group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify lack of menu item at Investigator, Senior Investigator and Supervisor
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I ensure that element with Xpath: "//*[@id='home_administration_home_administration_authentication_base_grouplist_caption']" is not present
    And I logout
#
    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |

  Scenario Outline: Verify view a list of the users in a group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I wait for end of the processing
    And I click on element with XPath: "(//table[@id='base_GroupList_interactiveListTable']//td[contains(@class,'NAME')]/a)[1]"
    And I click on element with XPath: "//a[normalize-space(text())='Group Members']"
    And I wait for end of the processing
    Then I assert that I can see any element with text "Member Of" at XPath "//label"
    And I logout

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |



