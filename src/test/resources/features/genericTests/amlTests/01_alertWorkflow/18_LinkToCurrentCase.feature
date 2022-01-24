#mvn clean verify -Dcucumber.filter.tags="@18_LinkToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@AmlSa
@AmlSaAlerts
@18_LinkToCurrentCase

Feature: AML - 018 - Alert - Link an Alert to current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can link an Alert to current Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I get Case Name on Case Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I link Alert to current Case in Current Alerts tab on Case Details Page
    And I search remembered Alert ID using subsearcher on Case Details Page
    And I wait for end of the processing
    Then I assert that Alert with remembered id is present on Case Details Page
    When I select remembered Alert on Case Details Page
    Then I assert that Alert status is "Linked" on Alert Details Page
    When I make sure that Alert Details information are visible on Alert Details Page
    Then I assert that Case with remembered Name is present on Alert Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |