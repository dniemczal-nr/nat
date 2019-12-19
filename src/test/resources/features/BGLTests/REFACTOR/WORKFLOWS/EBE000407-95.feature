#mvn clean verify -Dtags="@EBE000407-95" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-95
@BGL
@FORTIS_CLONE
@WORKFLOWS
@FLAGS

Feature: QA Review check - QA Flag - EBE000407-95
  Check if QA Flag is added with value: Y  after QA Review

  Background:
    Given I open NetReveal Environment

  Scenario: I check if QA Flag is added with value: Y after QA Review
    When I log into NetReveal as "demo l1 qa reviewer commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "QA Flagging" tab
    And I select the first alert from QA Flagging
    And I am on Alert Details Page and I complete QA Review section
    Then I assert that action is visible in audit log and has correct data:
      | Action      | QA review                                     |
      | PerformedBy | Demo BGL group L1 Quality Reviewer Commercial |
      | Comment     | QA Flag was added with value: Y               |
    And I am on Main Menu
    And I am logging out
