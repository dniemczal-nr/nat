#mvn clean verify -Dtags="@EBE000407-140" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@BGL
@BGLN
@EBE000407-140
@JIRA

Feature: EBE000407-140
  Check if Exemption Summary Screens are displayed

  Background:
    Given I open NetReveal Environment

  Scenario: Check if Exemption Summary Screens are displayed correctly
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Back Office->Exempted Customers"
    Then  I am on "Exempted Customers" page and I assert that page is correctly displayed
    When I am on Main Menu
    And I open menu item: "Back Office->Exempted Accounts"
    Then  I am on "Exempted Accounts" page and I assert that page is correctly displayed
    And I am on Main Menu
    And I am logging out

   #TODO: Exempted Customers page assertion