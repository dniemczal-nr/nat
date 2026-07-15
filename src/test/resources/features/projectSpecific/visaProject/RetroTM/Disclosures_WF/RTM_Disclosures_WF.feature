#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_RTM @Visa_RTM_Disclosure_WF @Visa_Workflows
Feature: Verify disclosures workflow for Retro TM

  Background:
    Given I open NetReveal Environment

  @Outline_RtmDisclosureA
  Scenario: VSAML-4719 Verify user is able to create a disclosure
    Given I log into NetReveal as "test_b2bc_aml_co_01"
    And I create a manual case for RTM if "true"
      | field             | value                          |
      | Case Name Prefix  | ManualCase                     |
      | Type/Sub-Type     | AML - Suspicious Activity B2BC |
      | Organization Unit | B2BC                           |
      | Risk              | High                           |
      | Case Reason       | Case created                   |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all cases created today
    And I filter case results by "Status" column with "Ready" value
    And I Open the first non locked case with status "Ready" on All Cases Page
    When I select key action "Create FinCEN Disclosure" on 'AML - Suspicious Activity B2BC' Case Details Page
    Then I validate workflow action completion message is displayed
    And I verify user is present on edit disclosure page


  @Outline_RtmDisclosureB
  Scenario: VSAML-4735 Verify user is able to preview a disclosure
    Given I log into NetReveal as "test_b2bc_aml_co_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "Generic" on All Disclosures Page
    And I click on search button on all disclosures page
    When I click on Preview button for the first disclosure in the list
    Then I Validate that report pdf is downloaded successfully


  @Outline_RtmDisclosureC
  Scenario Outline: <Jira Id> Verify that user is able to "<disclosureKeyAction>" from disclosure status "<disclosureFromStatus>" to "<disclosureToStatus>"
    Given I log into NetReveal as "<user>"
    And I create a disclosure if "<isCreateReqd>"
    And I validate the disclosure if "<isValidationReqd>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    When I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "<disclosureFromStatus>"
    And I validate disclosure linked case status is "<linkedCaseFromStatus>" if "<isCaseStatusValidationReqd>"
    And I click on edit button for disclosure
    And I click on "<disclosureKeyAction>" button on disclosure details page
    And I fill reason as "<reason>" and "<role>" as "<nextUser>" on Submit Disclosure For Review page
    Then I validate workflow action completion message is displayed
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    And I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "<disclosureToStatus>"
    And I validate disclosure linked case status is "<linkedCaseToStatus>" if "<isCaseStatusValidationReqd>"
    Then I assert disclosure audit log row "1" if "true"
      | fieldName    | expectedValue          |
      | From Status  | <disclosureFromStatus> |
      | To Status    | <disclosureToStatus>   |
      | Action       | <disclosureKeyAction>  |
      | Performed By | <performedBy>          |
      | Reason       | <reason>               |

    Examples:
      | Jira Id    | user                 | disclosureKeyAction            | disclosureFromStatus        | disclosureToStatus          | reason               | linkedCaseFromStatus  | linkedCaseToStatus | nextUser                                    | performedBy                                 | isValidationReqd | isCreateReqd | role     | isCaseStatusValidationReqd |
      | VSAML-4723 | test_b2bc_aml_co_01  | Submit Disclosure For Review   | New                         | Disclosure Pending Review   | SAR requiring review | Disclosure Determined | Disclosure Review  | B2BC AML Compliance Officer 01 Test         | B2BC AML Compliance Officer 01 Test         | true             | true         | reviewer | true                       |
      | VSAML-4724 | test_b2bc_aml_co_01  | Submit Disclosure for Approval | Disclosure Pending Review   | Disclosure Pending Approval | Approval to Disclose | Disclosure Review     | Disclosure Review  | B2BC AML SAR approver/efiling/admin 01 Test | B2BC AML Compliance Officer 01 Test         | false            | false        | approver | true                       |
      | VSAML-4730 | test_b2bc_aml_sar_01 | Approve                        | Disclosure Pending Approval | Disclosure Approved         | Approve Disclosure   | Disclosure Review     | Disclosure Review  |                                             | B2BC AML SAR approver/efiling/admin 01 Test | false            | false        |          | false                      |


  @Outline_RtmDisclosureD
  Scenario: VSAML-4720 Verify that user is able to Assign a disclosure
    Given I log into NetReveal as "test_b2bc_aml_sar_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    And I click on search button on all disclosures page
    When I select first disclosure checkbox from All Disclosures page
    And I click on Assign button in All Disclosures page
    And I search and select user "B2BC AML Compliance Officer 01 Test" on the Search EIM User Page for Assign Disclosure
    And I fill reason as "Change in responsibility" and comment if mandatory on Reason and Comment page
    Then I validate workflow action completion message is displayed
    When I search disclosure with text field "Disclosure ID" and value ""
    Then I assert disclosure audit log row "1" if "true"
      | fieldName    | expectedValue                               |
      | Action       | Assign                                      |
      | Performed By | B2BC AML SAR approver/efiling/admin 01 Test |
      | Reason       | Change in responsibility                    |


  @Outline_RtmDisclosureE
  Scenario: VSAML-4725 | VSAML-4734 Verify that user is able to Edit & Delete a disclosure
    Given I log into NetReveal as "test_b2bc_aml_co_01"
    And I create a disclosure if "true"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    When I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "New"
    And I validate disclosure linked case status is "Disclosure Determined" if "true"
    When I click on edit button for disclosure
    Then I validate workflow action completion message is displayed
    When I click on "Delete" button on disclosure details page
    Then I validate workflow action completion message is displayed
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    And I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "Disclosure Deleted"
    And I validate disclosure linked case status is "Activity Appears to be Unusual" if "true"
    And I assert disclosure audit log row "1" if "true"
      | fieldName    | expectedValue                       |
      | From Status  | New                                 |
      | To Status    | Disclosure Deleted                  |
      | Action       | Delete                              |
      | Performed By | B2BC AML Compliance Officer 01 Test |
      | Reason       | Disclosure not required             |


  @Outline_RtmDisclosureF
  Scenario: VSAML-4731 Verify that user is able to "Revoke Approval" for Disclosure from disclosure status "Disclosure Approved" to "Disclosure Pending Approval"
    Given I log into NetReveal as "test_b2bc_aml_co_01"
    And I create a disclosure, validate it and change status to "Disclosure Approved"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    When I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "Disclosure Approved"
    When I click on Revoke Approval button for disclosure
    And I fill reason as "Approval granted in error" and comment if mandatory on Reason and Comment page and click on "Revoke" button
    Then I validate workflow action completion message is displayed
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    And I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "Disclosure Pending Approval"
    And I assert disclosure audit log row "1" if "true"
      | fieldName    | expectedValue                               |
      | From Status  | Disclosure Approved                         |
      | To Status    | Disclosure Pending Approval                 |
      | Action       | Revoke Approval                             |
      | Performed By | B2BC AML SAR approver/efiling/admin 01 Test |
      | Reason       | Approval granted in error                   |


  @Outline_RtmDisclosureG
  Scenario: VSAML-4732 Verify that user is able to perform action Add to Efile for Disclosure from disclosure status "Disclosure Approved" to "Added to E-File"
    Given I log into NetReveal as "test_b2bc_aml_co_01"
    And I create a disclosure, validate it and change status to "Disclosure Approved"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    When I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "Disclosure Approved"
    When I select first disclosure checkbox from All Disclosures page
    And I click on Add To E-File button in All Disclosures page
    Then I validate workflow action completion message is displayed
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    And I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "Added to E-File"
    And I assert disclosure audit log row "1" if "true"
      | fieldName    | expectedValue                               |
      | From Status  | Disclosure Approved                         |
      | To Status    | Added to E-File                             |
      | Action       | Add to E-File                               |
      | Performed By | B2BC AML SAR approver/efiling/admin 01 Test |
      | Reason       | Add disclosure to E-File                    |

  @Outline_RtmDisclosureH
  Scenario Outline: <Jira Id> Verify that user is able to "<disclosureKeyAction>" from disclosure status "<disclosureFromStatus>" to "<disclosureToStatus>"
    Given I log into NetReveal as "test_b2bc_aml_co_01"
    And I create a disclosure, validate it and change status to "<disclosureFromStatus>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    When I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "<disclosureFromStatus>"
    And I validate disclosure linked case status is "<linkedCaseFromStatus>" if "true"
    When I click on edit button for disclosure
    And I click on "<disclosureKeyAction>" button on disclosure details page
    And I fill reason as "<reason>" and comment if mandatory on Reason and Comment page and click on "<buttonName>" button
    Then I validate workflow action completion message is displayed
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    And I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "<disclosureToStatus>"
    And I validate disclosure linked case status is "<linkedCaseToStatus>" if "true"
    And I assert disclosure audit log row "1" if "true"
      | fieldName    | expectedValue          |
      | From Status  | <disclosureFromStatus> |
      | To Status    | <disclosureToStatus>   |
      | Action       | <disclosureKeyAction>  |
      | Performed By | <performedBy>          |
      | Reason       | <reason>               |

    @Visa_KnownIssue @VSAML-6229
    Examples:
      | Jira Id    | disclosureKeyAction        | disclosureFromStatus      | disclosureToStatus | reason                        | linkedCaseFromStatus | linkedCaseToStatus    | performedBy                         | buttonName |
      | VSAML-4726 | Rework from Pending Review | Disclosure Pending Review | New                | Missing/Incorrect Information | Disclosure Review    | Disclosure Determined | B2BC AML Compliance Officer 01 Test | Rework     |

    @Visa_KnownIssue @VSAML-6232
    Examples:
      | Jira Id    | disclosureKeyAction         | disclosureFromStatus      | disclosureToStatus  | reason                                     | linkedCaseFromStatus | linkedCaseToStatus             | performedBy                         | buttonName |
      | VSAML-4728 | Decline from Pending Review | Disclosure Pending Review | Disclosure Declined | No SAR Filed – Suspicion Not Substantiated | Disclosure Review    | Activity Appears to be Unusual | B2BC AML Compliance Officer 01 Test | Decline    |


  @Outline_RtmDisclosureI
  Scenario Outline: <Jira Id> Verify that user is able to "<disclosureKeyAction>" from disclosure status "<disclosureFromStatus>" to "<disclosureToStatus>"
    Given I log into NetReveal as "test_b2bc_aml_co_01"
    And I create a disclosure, validate it and change status to "<disclosureFromStatus>"
    And I logout
    And I log into NetReveal as "test_b2bc_aml_sar_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    When I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "<disclosureFromStatus>"
    When I click on edit button for disclosure
    And I click on "<disclosureKeyAction>" button on disclosure details page
    And I fill reason as "<reason>" and comment if mandatory on Reason and Comment page and click on "<buttonName>" button
    Then I validate workflow action completion message is displayed
    When I logout
    And I log into NetReveal as "test_b2bc_aml_co_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I change search view to "FinCEN" on All Disclosures Page
    And I search disclosure with text field "Disclosure ID" and value ""
    Then I validate status of first disclosure is "<disclosureToStatus>"
    And I validate disclosure linked case status is "<linkedCaseToStatus>" if "true"
    And I assert disclosure audit log row "1" if "true"
      | fieldName    | expectedValue          |
      | From Status  | <disclosureFromStatus> |
      | To Status    | <disclosureToStatus>   |
      | Action       | <disclosureKeyAction>  |
      | Performed By | <performedBy>          |
      | Reason       | <reason>               |

    @Visa_KnownIssue @VSAML-6229
    Examples:
      | Jira Id    | disclosureKeyAction          | disclosureFromStatus        | disclosureToStatus | reason                  | linkedCaseFromStatus | linkedCaseToStatus    | performedBy                                 | buttonName |
      | VSAML-4727 | Rework from Pending Approval | Disclosure Pending Approval | New                | Transaction Information | Disclosure Review    | Disclosure Determined | B2BC AML SAR approver/efiling/admin 01 Test | Rework     |

    @Visa_KnownIssue @VSAML-6232
    Examples:
      | Jira Id    | disclosureKeyAction           | disclosureFromStatus        | disclosureToStatus  | reason                                     | linkedCaseFromStatus | linkedCaseToStatus             | performedBy                                 | buttonName |
      | VSAML-4729 | Decline from Pending Approval | Disclosure Pending Approval | Disclosure Declined | No SAR Filed – Suspicion Not Substantiated | Disclosure Review    | Activity Appears to be Unusual | B2BC AML SAR approver/efiling/admin 01 Test | Decline    |
