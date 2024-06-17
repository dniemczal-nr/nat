#mvn clean verify -Dcucumber.filter.tags="@29_RemoveDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmSanAndPep
@29_RemoveDocument
@TESTAUTOAI-706

Feature: WLM - S&P - 029 - Case - Remove Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Remove Document to Case action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Date From     | 01/05/2009          |
      | Type/Sub-Type | Sanctions & PEP     |
      | Status        | Under Investigation |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Case Details Page
    And I attach document if there is no documents attached on Case Details Page
    And I delete first attached document using trash icon on Case Details Page
    Then I assert that remembered document is deleted on Case Details Page

    Examples:
      | user  |
      | admin |