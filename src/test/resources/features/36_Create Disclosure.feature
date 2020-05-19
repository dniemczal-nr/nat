##mvn clean verify -Dtags="@36" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@Cases
#@CreateDisclosureScreen
#@AML
#@Screens
#@Workflows
#Feature: 36 Create Disclosure
#
#  Background:
#    Given I open NetReveal Environment
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#
#
#  @36-1
#  @EBE000320-1218
#  @Positive
#  @Disclosures
#  @CancelCreation
#  @Functional
#  @ignore
#  @NetReveal
#  @P2
#  Scenario Outline: Verify that logged user with <User Role> role can cancel creation of 'NORDEA' type disclosure for an AML Case in status <Status>
#    And I open menu item: "My Work->My Cases->Create Case"
#    When I create a new case with the following data:
#      | field             | value                          |
#      | Name              | AutoTestCase[36-1] <User Role> |
#      | Description       | desc                           |
#      | Type/Sub-Type     | AML                            |
#      | Organization Unit | Nordea Bank Finland            |
#    Then I see "CFG-20009 - Workflow action completed" success message
#    And I can see that case is in status "<Status>" on Case Details screen
#    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
#    And I cancel creation of disclosure on Create Disclosure screen
#    And I click on link with text: "Content"
#    And I click on link with text: "Disclosures"
#    Then I can see "no rows found" message in place of table on Case Details screen
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | User Role        | Status              |
#      | AML Investigator | Under Investigation |
#      | AML Supervisor   | Under Investigation |
#
#  @36-2
#  @EBE000320-1218
#  @Negative
#  @Disclosures
#  @CreationConditions
#  @Functional
#  @ignore
#  @NetReveal
#  @P2
#  Scenario: Verify that it is NOT possible to Save an empty disclosure
#    And I open menu item: "My Work->My Cases->Create Case"
#    When I create a new case with the following data:
#      | field             | value               |
#      | Name              | AutoTestCase[36-2]  |
#      | Description       | desc                |
#      | Type/Sub-Type     | AML                 |
#      | Organization Unit | Nordea Bank Finland |
#    Then I see "CFG-20009 - Workflow action completed" success message
#    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
#    And I create disclosure with following data on Create Disclosure screen:
#      | field                     | value          |
#      | Script                    | Case Narrative |
#      | Explanation / Description |                |
#    Then I can see error message "Explanation / Description is Mandatory"
#    And I cancel creation of disclosure on Create Disclosure screen
#    And I am on Main Menu
#    And I log out
#
#  @36-3
#  @EBE000320-1218
#  @Negative
#  @Disclosures
#  @CreationConditions
#  @Functional
#  @ignore
#  @NetReveal
#  @P2
#  Scenario: Verify that it is NOT possible to Save a disclosure exceeding the maximum character limit for the 'Description' text field
#    And I open menu item: "My Work->My Cases->Create Case"
#    When I create a new case with the following data:
#      | field             | value               |
#      | Name              | AutoTestCase[36-3]  |
#      | Description       | desc                |
#      | Type/Sub-Type     | AML                 |
#      | Organization Unit | Nordea Bank Finland |
#    Then I see "CFG-20009 - Workflow action completed" success message
#    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
#    And I create disclosure with "39205" characters on Create Disclosure screen
#    Then I can see error message "Explanation / Description exceeds maximum length of 39,204"
#    And I cancel creation of disclosure on Create Disclosure screen
#    And I am on Main Menu
#    And I log out
#
#  @36-4
#  @EBE000320-1218
#  @Positive
#  @Disclosures
#  @DisclosureScreens
#  @Functional
#  @ignore
#  @NetReveal
#  @P2
#    Scenario:
#    And I open menu item: "My Work->My Cases->Create Case"
#    When I create a new case with the following data:
#      | field             | value               |
#      | Name              | AutoTestCase[36-4]  |
#      | Description       | desc                |
#      | Type/Sub-Type     | AML                 |
#      | Organization Unit | Nordea Bank Finland |
#    Then I see "CFG-20009 - Workflow action completed" success message
#    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
#    Then I see page with title: "Disclosure Narrative"
#    And I see the following values in the Script dropdown on Create Disclosure screen:
#      | Case Narrative |
#    And I see Explanation / Description text area on Create Disclosure screen
#    And I see button with label: "Cancel"
#    And I see button with label: "Save"