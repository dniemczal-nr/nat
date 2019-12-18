#mvn clean verify -Dtags="@EBE000407-68" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-68
@BGL
@FORTIS_CLONE
  @todo
  #todo: lw0: Możliwe że do wywalenia - zweryfikować czy działa i czy ma wgle sens bycia testem

Feature: Mass action "Link to new case" - not update of flags value
  Mass action "Link to new case" - not update of flags value

  Background:
    Given I open NetReveal Environment

  Scenario: EBE000407-68 Mass action "Link to new case" - not update of flags value
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value                   |
      | Description | AutoTest - EBE000407-68 |
      | Score       | 8888                    |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I am on New Escalated Alerts L2 and I link selected alert to a new case
    And I create a new case with the following data:
      | field             | value                   |
      | Name              | Test                    |
      | Description       | AutoTest - EBE000407-68 |
      | Type/Sub-Type     | AML - SA Compliance     |
      | Organization Unit | BGL                     |
    Then The case is created and I am on case details page
    And I am on Case Details page and select the first alert from Current Alerts tab
    Then I assert that action is not visible in audit log:
      | Action | Link to New Case (Mass Action) |
      | Reason | Update Rapat Flag              |
    Then I assert that action is not visible in audit log:
      | Action | Link to New Case (Mass Action) |
      | Reason | Update Priority Flag           |
    Then I assert that action is not visible in audit log:
      | Action | Link to New Case (Mass Action) |
      | Reason | Update TF Flag                 |
    And I am on Main Menu
    And I am logging out