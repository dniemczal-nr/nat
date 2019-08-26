#mvn clean verify -Dtags="@CheckStatusChangeAfterPurposeAsSuspiciousActionFoUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases


Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @CheckStatusChangeAfterPurposeAsSuspiciousActionFoUserWithPermission
  Scenario Outline: Checking if user can create case depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation"
    And I am clicking on Case Name to see Case Details
    And I select key action type: "<action type>"
    And I enter the comment on Action Comment Section
#    And The Case status should be: "<action type>"
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user  | action type               |
      | admin | Propose as Suspicious |
#      | aml_officer                    |
#      | aml_analyst                    |
#      | aml_governance                 |
#      | reviewer                       |
#      | aml_governance2                |
#      | group_delegate                 |
#      | quality_assurance              |
#      | relationship_manager           |
#      | assistant_relationship_manager |
#      | general_manager                |
