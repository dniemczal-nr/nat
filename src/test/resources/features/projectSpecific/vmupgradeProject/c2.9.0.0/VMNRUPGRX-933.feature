@vmupgrade
@c2.9.0.0
@vmnrupgrx-933
@release_c2.9.0.0

Feature: [VMNRUPGRX-933] - Viewing AML Suspicious Activity Case Details
#  As a NetReveal user
#  I want to view the AML Suspicious Activity Case Details
#  So that I can see all relevant information and perform necessary actions

   ###################### STEP 1 #############################

  Background:
    Given I open NetReveal Environment

  Scenario Outline: User views AML Suspicious Activity Case Details and verifies fields and actions
    When I log into NetReveal as "<user>"
    And I am on Main Menu

    ###################### STEP 2 #############################

    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with ValueName: "NAME"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Date From     | 01/01/2015          |
    #  In core attributes select 'create between to' From Supplementary Attributes section
    #  and  select "AML-Suspicious Activity" from Type/Sub-Type field and click search button
    And I click on supplementary attributes : "ab-section-divider"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |

    And I click element by id: "Search"
    And I see section with name: "Matching Cases"
    And I wait here for: "3" seconds
    And I select the first available case on All Cases Page

    ###################### STEP 3 #############################

    When I see section with name: "Case Details"

    And I assert that I can see any button with the following XPath "//a[@id='VMAML_CaseDetails_SAAML__CaseSummary_Cancel_v32_1_110']"
    And I assert that I can see any button with the following XPath "//span[@id='VMAML_CaseDetails_SAAML__CaseSummary_ChangeCaseType_v32_1_120_spanicon']"
    And I assert that I can see any button with the following XPath "//span[@id='VMAML_CaseDetails_SAAML__CaseSummary_Update_v32_1_110_spanicon']"

    And I see field with label: "Name" in section: "Case Details"
    And I see field with label: "Alternative Identifier" in section: "Case Details"
    And I see field with label: "Description" in section: "Case Details"
    And I see field with label: "Type/Sub-Type" in section: "Case Details"
    And I see field with label: "Organization Unit" in section: "Case Details"
    And I see field with label: "Risk" in section: "Case Details"
    And I see field with label: "Due Date" in section: "Case Details"
    And I see field with label: "Case Reason" in section: "Case Details"
    And I see field with label: "Closure Code" in section: "Case Details"
    And I see field with label: "KYC Refresh" in section: "Case Details"
    And I see field with label: "Glossary Code" in section: "Case Details"
    And I see field with label: "Code C Applied" in section: "Case Details"
    And I see field with label: "Next Task Due" in section: "Case Details"
    And I see field with label: "Priority" in section: "Case Details"
    And I see field with label: "Case Age" in section: "Case Details"
    And I see field with label: "Assigned To" in section: "Case Details"
    And I see field with label: "Created On" in section: "Case Details"
    And I see field with label: "Assigned By" in section: "Case Details"
    And I see field with label: "Closed On" in section: "Case Details"
    And I see field with label: "QA Flag" in section: "Case Details"
    And I see field with label: "QA Outcome" in section: "Case Details"
    And I see field with label: "No of Customers" in section: "Case Details"
    And I see field with label: "No of Alerts" in section: "Case Details"
    And I see field with label: "Linked to Minor Group" in section: "Case Details"

    And I see text: "Case Management" in element with XPath: "//span[@class='SectionDivider ' and text()='Case Management']"

    ###################### STEP 4 #############################
    And I see section with name: "Case Details"

    # Name
    When I enter value: "" to text field with Id: "VMAML_CaseDetails_SA__VMAML__CaseName_Edit_v32_SA"
    And I click button with label: "Update Case Details"
    And I wait for end of the processing
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I see warning containing message: "CFG-10021 - Name is mandatory."

    # Risk
    When I select first value from dropdown list with id: "VMAML_CaseDetails_SA__CASE_RISK"
    And I click button with label: "Update Case Details"
    And I wait for end of the processing
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I see warning containing message: "CFG-10021 - Risk is mandatory."

    # Due Date
    When I enter value: "" to text field with Id: "VMAML_CaseDetails_SA__VMAML__DueDate_Edit_v32_SA"
    And I click button with label: "Update Case Details"
    And I wait for end of the processing
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I see warning containing message: "CFG-10021 - Due Date is mandatory."



    ###################### STEP 5 #############################


    # Uncomment to see the last screen
    #And I wait here for: "2" seconds

    Examples:
      | user             |
      | test_lpe_inv     |
      | test_lpe_mgr     |
      | test_lpe_risksysmgr |
      | test_lpe_supr    |
      | test_lpe_snrinv  |