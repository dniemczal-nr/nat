#mvn clean verify -Dtags="@40" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cases
@SubmitDisclosureForApprovalScreen
@AML
@Screens
@40
Feature: 40 Submit Disclosure For Approval Screen

  Background:
    Given I open NetReveal Environment

  @40-1
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  @EBE000320-3402Regression
  Scenario: 40-1 Verify that Submit Disclosure for Approval screen contains expected elements
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value          |
      | Disclosure Status | New Disclosure |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    And I start to edit first disclosure in case on Case Details screen
    And I click "Recommend for Approval" on key action section on Edit Disclosure screen
    Then I assert that reason dropdown have following options on Approve Disclosure screen:
      | Approval to Disclose        |
      | See audit log comment       |
      | Urgent Approval to Disclose |
    And I assert that I can see label with text "Action:"
    And I assert that I can see label with text "Approve Disclosure"
    And I assert that I can see label with text "*Reason:"
    And I assert that I see Comment text area on Approve Disclosure screen
    And I assert that I can see label with text "*Comment:"
    And I assert that I see button with label: "Perform"
    And I assert that I see button with label: "Cancel"
    And I am on Main Menu
    And I log out

#  @40-2
#  @Positive
#  @Disclosures
#  @Workflows
#  @Functional
#  @ignore
#  @NetReveal
#  @P2
#  @EBE000320-1218
  @EBE000320-3402Regression
#  @EBE000320-1897
#  Scenario: 40-2 Verify that user cannot send disclosure for approval to himself
#    When I log into NetReveal as "MLRO"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Cases->Create Case"
#    And I create a new case with the following data:
#      | field             | value               |
#      | Name              | AutoTestCase[40-2]  |
#      | Description       | desc                |
#      | Type/Sub-Type     | AML                 |
#      | Organization Unit | Nordea Bank Finland |
#    Then I assert that I see "CFG-20009 - Workflow action completed" success message
#    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
#    And I click on link with text: "Continue"
#    And I create disclosure with following data on Create Disclosure screen:
#      | field                     | value                    |
#      | Script                    | Case Narrative           |
#      | Explanation / Description | AutoTestDisclosure[40-2] |
#    And I click on link with text: "Content"
#    And I click on link with text: "Disclosures"
#    And I start to edit first disclosure in case on Case Details screen
#    And I click "Recommend for Approval" on key action section on Edit Disclosure screen
#    Then I assert that I don't see "MLRO MLRO" in the Approver dropdown on EIM Submit Disclosure for Approval screen
#    And I am on Main Menu
#    And I log out