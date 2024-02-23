#mvn clean verify -Dtags="@119" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@119" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64
#mvn clean verify -Dtags="@119" -Dbrowser=edge -Dmaximise=true -Dapplication.hostname=10.222.21.64

@EBE000320-3736
@ignore
@NetReveal
@Functional
@P3
@119
@AML
@EBE000320-3853
Feature: AML Investigator, AML Supervisor, MLRO Groups Users permissions as in 6.1 for disclosures

  Background:
    Given I open NetReveal Environment

#  @119-1
#    @positive
#  Scenario Outline: For approved disclosures AML Investigator <User> should not see hyperlink 'File' in 'Action' column
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Cases"
#    And I provide and submit a search criteria on All Cases screen:
#      | field                  | value               |
#      | Created Between (From) | 01/01/2000          |
#      | Status                 | Under Investigation |
#    And I open the first not locked case from the search results list on All Cases screen
#    Then I assert that screen ID of the page contains: "AML__iCaseDetails_v32"
#    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
#    Then I assert that screen ID of the page contains: "NORDEIM_CreateDisclosure"
#    When I select value: "NORDEA" from dropdown list with name: "FORM"
#    And I click button with label: "Continue"
#    Then I assert that screen ID of the page contains: "NORD_Disclosure_Narrative"
#    And I click button with label: "Save"
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    And I assert that screen ID of the page contains: "NORD_EIM_Case_Content"
#    And I assert that the case is in status "Disclosure Determined" on Case Details screen
#    When I click on link with text: "Edit"
#    Then I assert that screen ID of the page contains: "NORD_Disclosure_Narrative_Workflow"
#    When I click "Recommend for Approval" on key action section on Edit Disclosure screen
#    Then I assert that screen ID of the page contains: "NORD_SubmitForApproval"
#    When I select value: "Approval to Disclose" from dropdown list with name: "REASON_CODE"
#    And I select value: "MLRO MLRO" from dropdown list with name: "SUPERVISOR_ID"
#    And I enter a comment "<Comment for Approval>" on Common NetReveal screen
#    And I click button with label: "Perform"
#    Then I assert that screen ID of the page contains: "NORD_EIM_Case_Content"
#    And I assert that the case is in status "Disclosure Review" on Case Details screen
#    And I assert that I can't see link with text "File"
#    And I assert that I can't see link with text "Edit"
#    When I click on link with text: "Case Details"
#    Then I assert that screen ID of the page contains: "AML__iCaseDetails_v32"
#    When I note case identifier on Case Details screen
#    And I note case name on Case Details screen
#    And I am on Main Menu
#    And I log out
#    And I log into NetReveal as "qa_mlro_group"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Pending"
#    Then I assert that screen ID of the page contains: "NORDEIM__MyDisclosuresList"
#    When I click on Edit hyperlink for saved Case Name on My Disclosures screen
#    Then I assert that screen ID of the page contains: "NORDEIM_DisclosureWorflowApprover"
#    When I click button with label: "Approve Disclosure"
#    Then I assert that screen ID of the page contains: "DISC_ApproveDisclosure"
#    When I select value: "Approve Disclosure" from dropdown list with name: "REASON_CODE"
#    And I enter a comment "automated test" on Common NetReveal screen
#    And I click button with label: "Approve"
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    When I am on Main Menu
#    And I log out
#    And I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Cases"
#    And I provide and submit a search criteria on All Cases screen:
#      | field                  | value         |
#      | Created Between (From) | 01/01/2000    |
#      | Case Identifier        | saved case ID |
#    And I open the first not locked case from the search results list on All Cases screen
#    And I click on link with text: "Content"
#    Then I assert that screen ID of the page contains: "NORD_EIM_Case_Content"
#    When I click on tab with label: "Disclosures"
#    Then I assert that Disclosures table contains at least "1" row on EIM Case Content screen
#    And I assert that I can't see link with text "File"
#    And I assert that I can't see link with text "Edit"
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User      | Comment for Approval                       |
#      | qa_aml_no | Disclosure approval Norway automated test  |
#      | qa_aml_se | Disclosure approval Sweden automated test  |
#      | qa_aml_dk | Disclosure approval Denmark automated test |
#      | qa_aml_fi | Disclosure approval Finland automated test |

  @119-2
    @positive
  Scenario Outline: Verify action permissions for Create Disclosure and Edit Disclosure
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value               |
      | Created Between (From) | 01/01/2000          |
      | Status                 | Under Investigation |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that screen ID of the page contains: "AML__iCaseDetails_v32"
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    Then I assert that screen ID of the page contains: "NORDEIM_CreateDisclosure"
    When I select value: "NORDEA" from dropdown list with name: "FORM"
    And I click button with label: "Continue"
    Then I assert that screen ID of the page contains: "NORD_Disclosure_Narrative"
    When I click button with label: "Save"
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that screen ID of the page contains: "NORD_EIM_Case_Content"
    And I assert that the case is in status "Disclosure Determined" on Case Details screen
    When I click on link with text: "Edit"
    Then I assert that screen ID of the page contains: "NORD_Disclosure_Narrative_Workflow"
    When I click button with label: "Save"
    And I am on Main Menu
    And I log out

    Examples:
      | User              |
      | qa_aml_no         |
      | qa_aml_se         |
      | qa_aml_dk         |
      | qa_aml_fi         |
#      | qa_aml_supervisor_role |
#      | qa_mlro_group           |

  @119-3
    @positive
  Scenario Outline: Verify action permissions for Delete Disclosure
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value                 |
      | Created Between (From) | 01/01/2000            |
      | Status                 | Disclosure Determined |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that screen ID of the page contains: "AML__iCaseDetails_v32"
    And I assert that the case is in status "Disclosure Determined" on Case Details screen
    When I click on link with text: "Content"
    Then I assert that screen ID of the page contains: "NORD_EIM_Case_Content"
    When I click on tab with label: "Disclosures"
    Then I assert that Disclosures table contains at least "1" row on EIM Case Content screen
    When I click on Edit or Remove Action on EIM Case Content screen
    Then I assert that screen ID of the page contains: "NORD_Disclosure_Narrative_Workflow"
    When I click "Delete Disclosure" on key action section on Edit Disclosure screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that screen ID of the page contains: "NORD_EIM_Case_Content"
    And I assert that the case is in status "Under Investigation" on Case Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User              |
      | qa_aml_no         |
      | qa_aml_se         |
      | qa_aml_dk         |
      | qa_aml_fi         |
#      | qa_aml_supervisor_role |
#      | qa_mlro_group           |

  @119-4
    @positive
  Scenario Outline: Verify action permissions for Recommend Disclosure for Approval
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value               |
      | Created Between (From) | 01/01/2000          |
      | Status                 | Under Investigation |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that screen ID of the page contains: "AML__iCaseDetails_v32"
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    Then I assert that screen ID of the page contains: "NORDEIM_CreateDisclosure"
    When I select value: "NORDEA" from dropdown list with name: "FORM"
    And I click button with label: "Continue"
    Then I assert that screen ID of the page contains: "NORD_Disclosure_Narrative"
    When I click button with label: "Save"
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that screen ID of the page contains: "NORD_EIM_Case_Content"
    And I assert that the case is in status "Disclosure Determined" on Case Details screen
    When I click on link with text: "Edit"
    Then I assert that screen ID of the page contains: "NORD_Disclosure_Narrative_Workflow"
    When I click "Recommend for Approval" on key action section on Edit Disclosure screen
    Then I assert that screen ID of the page contains: "NORD_SubmitForApproval"
    And I assert that I don't see "<Approver non grata>" in the Approver dropdown on EIM Submit Disclosure for Approval screen
    When I select value: "Approval to Disclose" from dropdown list with name: "REASON_CODE"
    And I select value: "<Approver>" from dropdown list with name: "SUPERVISOR_ID"
    And I enter a comment "<Comment for Approval>" on Common NetReveal screen
    And I click button with label: "Perform"
    Then I assert that screen ID of the page contains: "NORD_EIM_Case_Content"
    And I assert that the case is in status "Disclosure Review" on Case Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User              | Approver                   | Approver non grata         |
      | qa_aml_no         | MLRO MLRO                  | qa_aml no                  |
      | qa_aml_se         | qa_aml_supervisor_role lastname | qa_aml se                  |
      | qa_aml_dk         | MLRO MLRO                  | qa_aml dk                  |
      | qa_aml_fi         | qa_aml_supervisor_role lastname | qa_aml fi                  |
#      | qa_aml_supervisor_role | MLRO MLRO                  | qa_aml_supervisor_role lastname |
#      | qa_mlro_group           | qa_aml_supervisor_role lastname | MLRO MLRO                  |

#  @119-5
#    @positive
#  Scenario Outline: Verify action permissions for disclosure's Approve
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Pending"
#    Then I assert that screen ID of the page contains: "NORDEIM__MyDisclosuresList"
#    When I click on select check box in row: "1" in section: "NORDEIM_MyPendingDisclosures_listTable"
#    And I click button with label: "Approve"
#    Then I assert that screen ID of the page contains: "DISC_ApproveDisclosure"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDEIM__MyDisclosuresList"
#    When I click on Edit hyperlink for first Disclosure on My Disclosures screen
#    Then I assert that screen ID of the page contains: "NORDEIM_DisclosureWorflowApprover"
#    When I click button with label: "Approve Disclosure"
#    Then I assert that screen ID of the page contains: "DISC_ApproveDisclosure"
#    When I select value: "Approve Disclosure" from dropdown list with name: "REASON_CODE"
#    And I enter a comment "automated test" on Common NetReveal screen
#    And I click button with label: "Approve"
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User              |
#      | qa_mlro_group           |
#      | qa_aml_supervisor_role |

#  @119-6
#    @positive
#  Scenario Outline: Verify action permissions for disclosure's Rework
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Pending"
#    Then I assert that screen ID of the page contains: "NORDEIM__MyDisclosuresList"
#    When I click on select check box in row: "1" in section: "NORDEIM_MyPendingDisclosures_listTable"
#    And I click button with label: "Rework"
#    Then I assert that screen ID of the page contains: "DISC_SubmitForRework"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDEIM__MyDisclosuresList"
#    When I click on Edit hyperlink for first Disclosure on My Disclosures screen
#    Then I assert that screen ID of the page contains: "NORDEIM_DisclosureWorflowApprover"
#    When I click button with label: "Rework Disclosure"
#    Then I assert that screen ID of the page contains: "DISC_SubmitForRework"
#    When I select value: "Missing/Incorrect Information" from dropdown list with name: "REASON_CODE"
#    And I enter a comment "automated test" on Common NetReveal screen
#    And I click button with label: "Rework"
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User              |
#      | qa_mlro_group           |
#      | qa_aml_supervisor_role |

#  @119-7
#    @positive
#  Scenario Outline: Verify action permissions for disclosure's Decline
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Pending"
#    Then I assert that screen ID of the page contains: "NORDEIM__MyDisclosuresList"
#    When I click on select check box in row: "1" in section: "NORDEIM_MyPendingDisclosures_listTable"
#    And I click button with label: "Decline"
#    Then I assert that screen ID of the page contains: "DISC_DeclineDisclosure"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDEIM__MyDisclosuresList"
#    When I click on Edit hyperlink for first Disclosure on My Disclosures screen
#    Then I assert that screen ID of the page contains: "NORDEIM_DisclosureWorflowApprover"
#    When I click button with label: "Decline Disclosure"
#    Then I assert that screen ID of the page contains: "DISC_DeclineDisclosure"
#    When I select value: "More investigation required" from dropdown list with name: "REASON_CODE"
#    And I enter a comment "automated test" on Common NetReveal screen
#    And I click button with label: "Decline"
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User              |
#      | qa_mlro_group           |
#      | qa_aml_supervisor_role |

  @119-8
    @negative
  Scenario Outline: Verify action permissions for disclosure's Approval/Rework/Decline is not available for <User>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "My Work->My Disclosures"
    And I assert that I cannot open menu item: "My Work->My Disclosures->Pending"
    And I log out

    Examples:
      | User      |
      | qa_aml_no |
      | qa_aml_se |
      | qa_aml_dk |
      | qa_aml_fi |