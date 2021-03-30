#mvn clean verify -Dcucumber.filter.tags="@GEN_102_LinkTransactionToCurrentCase_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase1
@GEN_102_LinkTransactionToCurrentCase
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase1_D2
@GEN_102_LinkTransactionToCurrentCase_D2

Feature: Permissions - 102 - Case - Link Transaction To Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link a transaction to current case (from main transaction details page)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I search all Transactions on Transactions Page
    And I get first available Transactions Id on Transactions Page
    And I select the first available Transaction on Transactions Page
    And I link Transaction to current Case on Transaction Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Transaction is present on Case Details Page
    When I select remembered Transaction on Case Details Page
    And I navigate to "Cases" tab on Transaction Details Page
    And I wait for end of the processing
    And I search remembered Case Name using subsearcher on Transaction Details Page
    And I wait for end of the processing
    Then I assert that Case with remembered Name is present on Transaction Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |