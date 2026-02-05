#mvn clean verify -Dcucumber.filter.tags="19_RemoveDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTf
@WlmTfAlerts
@19_RemoveDocument
@TESTAUTOAI-626

Feature: WLM - TF - 019 - Alert - Remove Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Remove Document from TL Alert action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Active/Inactive | Active                |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Attached Files" tab on TF Alert Details Page
    And I attach document on Alert Details Page
    Then I assert that remembered document is present on Alert Details Page
    When I delete first attached document using trash icon on Alert Details Page
    Then I assert that remembered document is deleted on Alert Details Page

    Examples:
      | user  |
      | admin |
