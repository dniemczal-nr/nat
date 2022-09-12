#mvn clean verify -Dcucumber.filter.tags="@48_AddDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmTf
@48_AddDocument
@TESTAUTOAI-651
@JenkinsBG

Feature: WLM - TF - 048 - Case - Add Document to Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Attach Document to Case on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case with following data and save
      | field             | value                 |
      | Name              | Create Case Test      |
      | Description       | Beast Create Case     |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | Group                 |
    Then I see successfully created Case on case Details Page
    When I navigate to "Content" tab on Case Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Case Details Page
    And I attach document on Case Details Page
    Then I assert that remembered document is present on Case Details Page

    Examples:
      | user  |
      | admin |