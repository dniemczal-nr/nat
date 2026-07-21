#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_RTM @Visa_RTM_EFile_WF @Visa_Workflows
Feature: Verify EFile workflow for Retro TM

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_aml_co_01"
    And I create a disclosure, validate it and change status to "Added to E-File"
    And I am on Main Menu
    And I open menu item: "Group Work->All E-Files->FinCEN SAR"
    And I search E-File with text field "E-File ID" and value ""
    When I click on first E-File id from All E-Files Page
    Then I validate status of E-File is "New"

  @Outline_RtmEFileA
  Scenario: VSAML-4736 | VSAML-4738 Verify user is able to Reject E-File and add a comment to E-File
    When I click on Reject E-File Button on E-File details page
    Then I validate workflow action completion message is displayed
    And I validate status of E-File is "Rejected"
    And I assert E-File audit log row "1" if "true"
      | fieldName    | expectedValue                               |
      | From Status  | New                                         |
      | To Status    | Rejected                                    |
      | Action       | Reject E- File                              |
      | Performed By | B2BC AML SAR approver/efiling/admin 01 Test |
      | Reason       | File rejected by FinCEN BSA E-Filing system |
    When I click on Add Comment Tab
    And I enter comment as "New E-File Comment" and click on save
    And I assert E-File audit log row "1" if "true"
      | fieldName    | expectedValue                               |
      | From Status  | Rejected                                    |
      | To Status    | Rejected                                    |
      | Action       | Add Comment                                 |
      | Performed By | B2BC AML SAR approver/efiling/admin 01 Test |
      | Reason       | Added comment to E-File                     |

  @Outline_RtmEFileB
  Scenario: VSAML-4739 | VSAML-4737 Verify user is able to add BSA tracking id and Acknowledgement file to E-file
    When I get the Acknowledgement file filename and enter as BSA Tracking Id as ""
    And I click on Add BSA Tracking ID button
    Then I validate workflow action completion message is displayed
    And I validate status of E-File is "Filed"
    And I assert E-File audit log row "1" if "true"
      | fieldName    | expectedValue                                            |
      | From Status  | New                                                      |
      | To Status    | Filed                                                    |
      | Action       | Add BSA Tracking ID                                      |
      | Performed By | B2BC AML SAR approver/efiling/admin 01 Test              |
      | Reason       | BSA Tracking ID received from FinCEN BSA E-Filing system |
    When I upload Acknowledgement file on E-File details page
    And I click on save button on E-File details page
    Then I validate workflow action completion message is displayed
    And I validate status of E-File is "Acknowledged"
    And I assert E-File audit log row "1" if "true"
      | fieldName    | expectedValue                               |
      | From Status  | Filed                                       |
      | To Status    | Acknowledged                                |
      | Action       | Upload Acknowledgement File                 |
      | Performed By | B2BC AML SAR approver/efiling/admin 01 Test |
      | Reason       | Acknowledgement file uploaded               |
