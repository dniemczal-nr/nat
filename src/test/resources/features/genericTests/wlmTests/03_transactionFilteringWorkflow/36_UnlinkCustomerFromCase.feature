#mvn clean verify -Dcucumber.filter.tags="@36_UnlinkCustomerFromCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@36_UnlinkCustomerFromCase
@TESTAUTOAI-636
@JenkinsBG

Feature: WLM - TF - 036 - Case - Unlink Customer from Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Unlink Customer from Case on Subject->Customers tab on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I get first Customer Name on Customers Page
    And I select first Customer checkbox on Customers Page
    And I link Customer To new Case on Customers Page (Mass Action)
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page
    When I unlink all listed entities from Case on Case Details Page
    Then I assert that no entity is linked to case on the current entity view on Case Details Page

    Examples:
      | user  |
      | admin |