#mvn clean verify -Dtags="@36" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cases
@CreateDisclosureScreen
@AML
@Screens
@Workflows
@36
Feature: 36 Create Disclosure

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @36-1
  @EBE000320-1218
  @EBE000320-3402Regression
  @EBE000320-1899
  @Positive
  @Disclosures
  @CancelCreation
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: Verify that logged user can cancel creation of 'NORDEA' type disclosure for an AML Case in status <Status>
    When I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[36-1]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    And I assert that the case is in status "Under Investigation" on Case Details screen
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I cancel creation of disclosure on Create Disclosure screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I assert that I can see "no rows found" message in place of table on Case Details screen
    And I am on Main Menu
    And I log out

  @36-2
  @EBE000320-1218
  @EBE000320-3402Regression
  @EBE000320-1915
  @Negative
  @Disclosures
  @CreationConditions
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: Verify that it is NOT possible to Save an empty disclosure
    When I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[36-2]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I click on link with text: "Continue"
    And I create disclosure with following data on Create Disclosure screen:
      | field                     | value          |
      | Script                    | Case Narrative |
      | Explanation / Description |                |
    Then I assert that I see error message "Explanation / Description is mandatory"
    And I cancel creation of disclosure on Create Disclosure screen
    And I am on Main Menu
    And I log out

  @36-3
  @EBE000320-1218
  @EBE000320-3402Regression
  @Negative
  @Disclosures
  @CreationConditions
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: Verify that it is NOT possible to Save a disclosure exceeding the maximum character limit for the 'Description' text field
    When I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[36-3]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I click on link with text: "Continue"
    And I create disclosure with "39205" characters on Create Disclosure screen
    Then I assert that I see error message "Explanation / Description exceeds maximum length of 39,204"
    And I cancel creation of disclosure on Create Disclosure screen
    And I am on Main Menu
    And I log out

  @36-4
  @EBE000320-1218
  @EBE000320-3402Regression
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1900
  Scenario: Verify that Create Disclosure screen contains expected elements
    When I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[36-4]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I click on link with text: "Continue"
    Then I see page with title: "Disclosure Narrative"
    And I assert that I see the following values in the Script dropdown on Create Disclosure screen:
      | Case Narrative |
    And I assert that I see Explanation / Description text area on Create Disclosure screen
    And I assert that I see button with label: "Cancel"
    And I assert that I see button with label: "Save"
    And I am on Main Menu
    And I log out

  @36-5
  @EBE000320-1218
  @EBE000320-3402Regression
  @EBE000320-1899
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: Verify that Create Disclosure screen contains expected elements
    When I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[36-5]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    Then I assert that I see the following values in the SAR types dropdown on Create Disclosure screen:
      | NORDEA |
    And I assert that I can see label with text "Hint:"
    And I assert that I can see label with text "*SAR Types:"
    And I assert that I can see label with text "Please select one of the following disclosure types to create"
    And I assert that I see button with label: "Cancel"
    And I assert that I see button with label: "Continue"
    And I am on Main Menu
    And I log out
