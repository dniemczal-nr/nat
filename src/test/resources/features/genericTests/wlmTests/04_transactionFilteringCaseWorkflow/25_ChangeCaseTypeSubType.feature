#mvn clean verify -Dcucumber.filter.tags="@25_ChangeCaseTypeSubType" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmTf
@25_ChangeCaseTypeSubType
@TESTAUTOAI-645

Feature: WLM - TF - 025 - Case - Change Case Type/Sub-type

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Change Case Type/Sub-type on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case with following data and save
      | field             | value                 |
      | Name              | Create Case Test      |
      | Description       | Test Create Case     |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | Group                 |
    Then I see successfully created Case on case Details Page
    When I change Case Type on Case Details Page
    Then I assert that Case has remembered Type/Sub-Type on Case Details Page

    Examples:
      | user  |
      | admin |