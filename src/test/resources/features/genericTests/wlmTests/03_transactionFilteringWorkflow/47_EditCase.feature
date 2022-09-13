#mvn clean verify -Dcucumber.filter.tags="@47_EditCaseInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@47_EditCaseInformation

Feature: WLM - TF - 047 - Case - Edit Case information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: User can edit the Case Information
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case and fill the Case Details Pages with following data and save:
      | field       | value              |
      | Name        | NewCaseName        |
      | Description | NewCaseDescription |
    And I edit and save Case Name, Description, Risk, OrgUnit and Alternative Identifier on the Case Details Page with following data:
      | field             | value           |
      | Name              | TF_TC           |
      | Description       | New description |
      | Risk              | High            |
      | Organization Unit | South America   |
    And I click on Audit button on Case Details Page
    Then I assert that case edition record is present in the Audit Log on Case Log page

    Examples:
      | user  |
      | admin |