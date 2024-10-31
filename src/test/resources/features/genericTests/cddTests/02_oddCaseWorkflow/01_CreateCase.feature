#mvn clean verify -Dcucumber.filter.tags="@01_OddCreateCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Odd
@OddCase
@01_OddCreateCase
@OOTB_CDD

Feature: ODD - 01 - Case - Create Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ODD - 01 - User can create the ODD Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create ODD case with following data and save:
      | field             | value                     |
      | Name              | Create Case Test          |
      | Description       | Test Create Case          |
      | Type/Sub-Type     | CDD - ODD                 |
      | Organization Unit | Group                     |
      | Due Date          | 22/11/2034                |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page

    Examples:
      | user  |
      | admin |