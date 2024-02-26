#mvn clean verify -Dtags="@39" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# do not work
@Cases
@FileDisclosureScreen
@AML
@Screens
@Workflows
@39
Feature: 39 File Disclosure Screen

  Background:
    Given I open NetReveal Environment

  @39-1
  @Positive
  @Disclosures
  @FileDisclosure
  @Functional
  @ignore
  @NetReveal
  @P3
  Scenario Outline: 39-1 Verify that it is possible to File Disclosure in status 'Disclosure Approved'
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value               |
      | Disclosure Status | Disclosure Approved |
      | Created By        | <Created By>        |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    And I save first editable disclosure ID on Case Details screen
    And I start to edit first disclosure in case on Case Details screen
    And I click "File Disclosure" on key action section on Edit Disclosure screen
    And I fill file form with following data on EIM File Disclosure screen:
      | field   | value                   |
      | Reason  | File Disclosure         |
      | Comment | File Disclosure Comment |
    Then I assert that the disclosure with saved ID is in status "Disclosed" on Case Details screen
    When I click on link with text: "Case Details"
    Then I assert that the case is in status "Reported" on Case Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1218
  @EBE000320-3402Regression
    Examples:
      | User   | Created By                   |
      | admin  | qa_aml_investigator lastname |

  @EBE000320-3477
    Examples:
      | User                          | Created By     |
      | FACP Admin and Support group  | admin lastname |

  @39-2
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  @EBE000320-3402Regression
  @EBE000320-1877
  Scenario: 39-2 Verify that File Disclosure screen contains expected elements
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value                        |
      | Disclosure Status | Disclosure Approved          |
      | Created By        | qa_aml_investigator lastname |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    And I start to edit first disclosure in case on Case Details screen
    And I click "File Disclosure" on key action section on Edit Disclosure screen
    Then I assert that reason dropdown have following options on File Disclosure screen:
      | File Disclosure |
    And I assert that I see Comment text area on File Disclosure screen
    And I assert that I can see label with text "Action:"
    And I assert that I can see label with text "File Disclosure"
    And I assert that I can see label with text "*Reason:"
    And I assert that I can see label with text "*Comment:"
    And I assert that I see button with label: "Perform"
    And I assert that I see button with label: "Cancel"
    And I am on Main Menu
    And I log out