#mvn clean verify -Dcucumber.filter.tags="@PRO_197_2-eye_4-eye_Review_Undertaken_by_Different_Users_CDD_Alerts"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_197_2-eye_4-eye_Review_Undertaken_by_Different_Users_CDD_Alerts
@BHFSGEP-5834
@screenshot

Feature: Project Specific - 197 - 2-eye and 4-eye review must be undertaken by different users - CDD alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 2-eye and 4-eye review must be undertaken by different users - CDD alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I fill description: "An alert description-CDD - ODD" and score: "1"
    And I click element by id: "<key actions>"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit_GetNextAlert__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click element by id: "<actions performed>"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"

    Examples:
      | user  | status    | key actions                  | actions performed           |
      | admin | Confirmed | CDD__uRecommentAlertToAccept | CDD__uCloseAcceptFromAccept |
      | admin | Confirmed | CDD__uRecommendAlertToReject | CDD__uCloseRejectFromReject |
