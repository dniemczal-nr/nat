#mvn clean verify -Dcucumber.filter.tags="@GEN_090_LinkAccountToNewCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@GEN_090_LinkAccountToNewCase

Feature: Permissions - 090 - Case - Link Account To New Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link account to new case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I get first Account Id on Accounts Page
    And I select the first available account on Accounts Page
    And I navigate to "Summary" tab on Account Details Page
    And I link Account To new Case in Summary tab on Account Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Account is present on Case Details Page
    When I select remembered Account on Case Details Page
    And I navigate to "Summary" tab on Account Details Page
    Then I assert that Case with remembered Name is present on Account Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |