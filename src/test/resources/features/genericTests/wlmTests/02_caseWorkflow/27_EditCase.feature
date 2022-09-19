#mvn clean verify -Dcucumber.filter.tags="@27_EditCaseInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmTf
@27_EditCaseInformation
@TESTAUTOAI-704
@WB_test


Feature: WLM - TF - 027 - Case - Edit Case and preserve Case Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: User can edit the Case Information (Preserve Case status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case and fill the Case Details Pages with following data and save:
      | field       | value              |
      | Name        | NewCaseName        |
      | Description | NewCaseDescription |
    Then I assert that Case status is "Under Investigation" on Case Details Page
    When I edit and save Case Name, Description, Risk, OrgUnit and Alternative Identifier on the Case Details Page with following data:
      | field             | value           |
      | Name              | TF_TC           |
      | Description       | New description |
      | Risk              | High            |
      | Organization Unit | South America   |
    And I click on Audit button on Case Details Page
    Then I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that case edition record is present in the Audit Log on Case Log page

#    case status assertion before-after

    Examples:
      | user  |
      | admin |