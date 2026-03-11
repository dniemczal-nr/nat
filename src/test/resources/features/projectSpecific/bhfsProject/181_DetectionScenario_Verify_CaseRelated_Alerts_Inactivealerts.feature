#mvn clean verify -Dcucumber.filter.tags="@PRO_181_DetectionScenario_Verify_CaseRelated_Alerts_Inactivealerts"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_181_DetectionScenario_Verify_CaseRelated_Alerts_Inactivealerts
@BHFSGEP-5457
@screenshot

Feature: Project Specific - 181 - QC CDD workflow - Detection Scenario - Verify that Case Related Alerts includes inactive alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: QC CDD workflow - Detection Scenario - Verify that Case Related Alerts includes inactive alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "<cname>" to text field with ValueName: "NAME"
    And I click element by id: "Search"
    And I select the first not locked Case on All Cases Page
    Then I see link with text: "Assemble and View Case Information"
    And I see link with text: "Related Alerts"
    When I click on link with text: "Related Alerts"
    And I clear and enter with alertid: "<cid>"
    Then I see text: "<cstatus>" in: " STATUS_RESOURCE_KEY"
    When I clear and enter with alertid: "<wid>"
    And I wait for end of the processing
    Then I see text: "<wstatus>" in: " STATUS_RESOURCE_KEY"
    When I hove over element with title: "Alerts, Accounts, Cards and Transactions"
    And I click element by text: "Related Alerts"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "<cid>"
    Then I see text: "<cstatus>" in: " STATUS_RESOURCE_KEY"
    When I clear and enter with alertid: "<wid>"
    Then I see text: "<wstatus>" in: " STATUS_RESOURCE_KEY"

    Examples:
      | user  | cname    | cid                   | cstatus           | wid                   | wstatus |
      | admin | CDD_4313 | CDDRT202002021019     | Closed - Accepted | CDDRT20210425325595   | New     |
      | admin | wlm_4313 | WSR220725000000296155 | Confirmed         | WSR220725000000296156 | New     |
      | admin | AML_4313 | CDDRT202002021019     | Closed - Accepted | A20220725295124       | Linked  |
