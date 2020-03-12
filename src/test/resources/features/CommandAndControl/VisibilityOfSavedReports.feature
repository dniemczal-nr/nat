#mvn clean verify -Dtags="@AXAGC-170" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@C&C
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P4

Feature: Visibility of out of the box any saved reports by other user than admin

  Background:
    Given I open NetReveal Environment

  @FromAXAWithLove
  @TestCaseId:TESTAUTOAI-287
  @AXAGC-170
  Scenario Outline: Checking if "<user>" user is able to access saved reports from "<channel>" channel on Report Builder - Saved Reports screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    Then I assert that the screen ID of the page contains: "sys_cc_report_builder_screen"
    When I go to tab with label Saved Reports on Report Builder - Saved Reports screen
    And I select option "<channel>" from Channel dropdown list and search on Report Builder - Saved Reports screen
    Then I assert that table in Saved Reports section on Report Builder - Saved Reports screen contains any data
    And I am on Main Menu
    And I am logging out
    Examples:
      | user       | channel                   |
      | qatestuser | AML                       |
      | qatestuser | AML - Detection Reports   |
      | qatestuser | CDD - Customer Acceptance |
      | qatestuser | CDD - ODD                 |
      | qatestuser | WLM                       |