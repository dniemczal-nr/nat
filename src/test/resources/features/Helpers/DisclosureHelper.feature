#mvn clean verify -Dtags="@DisclosureHelper" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Feature file to create disclosures in specified statuses

@DisclosureHelper
Feature: Disclosure Helper

  Background:
    Given I open NetReveal Environment

  @GenerateDisclosureNewStatus
  Scenario: Create case and disclosure in New status
    When I log into NetReveal as "AML Investigator"
    Then I create "5" cases with disclosure in status new disclosure:
      | field             | value               |
      | Name              | AutoTestCase        |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    And I am on Main Menu
    And I log out

  @GenerateDisclosurePendingApprovalStatus
  Scenario: Create case and disclosure in New status
    When I log into NetReveal as "AML Investigator"
    Then I create "5" cases with disclosure in status disclosure pending approval:
      | field                     | value                        |
      | Name                      | AutoTestCase                 |
      | Description               | desc                         |
      | Type/Sub-Type             | AML                          |
      | Organization Unit         | Nordea Bank Finland          |
      | Script                    | Case Narrative               |
      | Explanation / Description | Disclosure send for approval |
      | Reason                    | Approval to Disclose         |
      | Approver                  | MLRO MLRO                    |
      | Comment                   | Comment to send to approver  |
    And I am on Main Menu
    And I log out


  @GenerateDisclosureApprovedStatus
  Scenario: Create case and disclosure in New status
    When I log into NetReveal as "MLRO"
    Then I approve "2" disclosures:
      | field   | value                 |
      | Reason  | Approve Disclosure    |
      | Comment | Disclosure looks fine |
    And I am on Main Menu
    And I log out

  @GenerateDisclosureDeclinedStatus
  Scenario: Create case and disclosure in New status
    When I log into NetReveal as "MLRO"
    Then I decline "2" disclosures:
      | field   | value                        |
      | Reason  | See audit log comment        |
      | Comment | I don't like this disclosure |
    And I am on Main Menu
    And I log out

  @GenerateDisclosureDisclosedStatus
  Scenario: Create case and disclosure in New status
    When I log into NetReveal as "admin"
    Then I disclose "2" disclosures:
      | field             | value                   |
      | Disclosure Status | Disclosure Approved     |
      | Reason            | File Disclosure         |
      | Comment           | File Disclosure Comment |
    And I am on Main Menu
    And I log out
