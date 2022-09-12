#mvn clean verify -Dcucumber.filter.tags="@49_RemoveDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmTf
@49_RemoveDocument
@TESTAUTOAI-655
@JenkinsBG

Feature: WLM - TF - 049 - Case - Remove Document from Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Remove Document from Case on Case Details Page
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
    When I delete first attached document using trash icon on Case Details Page
    Then I assert that remembered document is deleted on Case Details Page

    Examples:
      | user  |
      | admin |