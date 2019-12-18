#mvn clean verify -Dtags="@EBE000407-95" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-95
@BGL
@FORTIS_CLONE
@todo
  #todo: lw0 - zweryfikować, poprawić - dziła atylko dla automatycznych alertów - manualne nie mają QA Flag

Feature: EBE000407-95
  Check if QA Flag is added with value: Y  after QA Review

  Background:
    Given I open NetReveal Environment

  Scenario: I check if QA Flag is added with value: Y after QA Review
    When I log into NetReveal as "l1_quality_reviewer_cb"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "QA Flagging" tab
    And I select the first alert from QA Flagging
    And I am on Alert Details Page and I complete QA Review section
    Then I assert that action is visible in audit log and has correct data:
      | Action      | QA review                       |
      | PerformedBy | Demo L1 Quality Reviewer CB     |
      | Comment     | QA Flag was added with value: Y |
    And I am on Main Menu
    And I am logging out
