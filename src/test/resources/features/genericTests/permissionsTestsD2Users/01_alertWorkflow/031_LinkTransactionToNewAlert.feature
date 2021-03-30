#mvn clean verify -Dcucumber.filter.tags="@GEN_031_LinkTransactionToNewAlert_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@GEN_031_LinkTransactionToNewAlert
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert1_D2
@GEN_031_LinkTransactionToNewAlert_D2

Feature: Permissions - 031 - Alert - Link Transaction To New Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link transaction to new alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I make sure that transaction view is set to "Transactions" on Transactions Page
    And I search all Transactions on Transactions Page
    And I get first available Transactions Id on Transactions Page
    And I select the first available Transaction on Transactions Page
    And I navigate to "Alerts" tab on Transaction Details Page
    And I link Transaction To new Alert in Alerts tab on Transaction Details Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    Then I assert that remembered Transaction is present on Alert Details Page
    When I select remembered Transaction on Alert Details Page
    And I navigate to "Alerts" tab on Transaction Details Page
    And I clear all filters on interactive section
    And I search remembered Alert description using subsearcher on Transaction Details Page
    And I wait for end of the processing
    Then I assert that remembered alert description is present on Transaction Details Page

    Examples:
      | user                          |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |