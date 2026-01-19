#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-961 -Dheadless=false

@VMNRUPGRX-959
@ncadisclosures_regression
@full_regression

Feature: [VMNRUPGRX-959] AML Suspicious Activity Investigations->12.7. Viewing AML Manual SAR Case Details

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Viewing AML Manual SAR Case Details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "01/01/2016" to text field with Id: "VMEIM_SearchCase__VMEIM_SearchCreatedDate__FROM"
    And I click element by id: "Search"
    #And I click element by id: "checkedRow4041_listRow0"
    And I click on element with XPath: "//a[normalize-space(text())='New Case']"
       And I assert that I can see any element with the following texts
      | Name            |
      | Alternative Identifier |
      | Description        |
      | Type/Sub-Type      |
      | Organization Unit   |
      | Risk            |
      | Due Date        |
      | Product Code    |
      | Closure Code    |
      | Reporting Segment |
      | Reporting Location  |
      | Reporting Member of Staff |
      | Q6 Code                   |
      | Case Reason   |
      | RAG Status |
       | Type of SAR |
      | Glossary Code |
      | KYC Refresh |
      | Code C Applied |
    And I wait here for: "7" seconds
    #And I click element by text: "Expand"
    And I click button with label: "Expand"
    #And I click element by id: "VMAML__CaseDetails_CaseManagement_RO_v32_SAR"
    #And I assert that field "VMAML__CaseDetails_CaseManagement_RO_v32_SAR" is expanded
    And I assert that I can see any element with the following texts
      | Assigned To    |
      | Assigned By     |
      | QA Flag |
      | No of Customers  |
      | Linked to Minor Group |
      | Created On   |
      | Closed On    |
      | QA Outcome  |
      | No of Alerts |
      | Next Task Due |
      | Case Age      |
    And I assert that I can see any element with the following texts
      | Cancel |
      | Change Case Type |
      | Update Case Details |
    #-------stop -> step 4
    And I enter value: "" to text field: "CASE_NAME"
    And I click button with label: "Update Case Details"
    And I assert that I can see any element with the following texts
      | CFG-10059 - There were validation errors, see below. CFG-10021 - Name is mandatory. |
    And I enter value: "" to text field: "CASE_DESCRIPTION"
    And I click button with label: "Update Case Details"
    And I assert that I can see any element with the following texts
      | CFG-10059 - There were validation errors, see below. CFG-10021 - Description is mandatory. |
    And I enter value: "" to text field: "CASE_RISK"
    And I click button with label: "Update Case Details"
    And I assert that I can see any element with the following texts
      | CFG-10059 - There were validation errors, see below. CFG-10021 - Description is mandatory. |
    And I enter value: "" to text field: "VM_AML_REPORTING_SEGMENT"
    And I click button with label: "Update Case Details"
    And I assert that I can see any element with the following texts
      | CFG-10059 - There were validation errors, see below. CFG-10021 - Reporting Segment is mandatory. |
    And I enter value: "" to text field: "DUE_DATE"
    And I click button with label: "Update Case Details"
    And I assert that I can see any element with the following texts
      | CFG-10059 - There were validation errors, see below. CFG-10021 - Due Date is mandatory. |
#
    When I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I select value: "TACT" from dropdown list with name: "NCA_REPORT_TYPE"
    And I select value: "Approved" from dropdown list with name: "STATUS_ID"
    And I select value: "Awaiting DAML" from dropdown list with name: "STATUS_ID"
    And I select value: "DAML Assumed" from dropdown list with name: "STATUS_ID"
    And I select value: "DAML Declined" from dropdown list with name: "STATUS_ID"
    And I select value: "DAML Declined - Asset Restriction" from dropdown list with name: "STATUS_ID"
    And I select value: "DAML Granted" from dropdown list with name: "STATUS_ID"
    And I select value: "Disclosure Deleted" from dropdown list with name: "STATUS_ID"
    And I select value: "Moratorium" from dropdown list with name: "STATUS_ID"
    And I select value: "NCA Failure" from dropdown list with name: "STATUS_ID"
    And I select value: "NCA Rework Required" from dropdown list with name: "STATUS_ID"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Pending Approval" from dropdown list with name: "STATUS_ID"
    And I select value: "Rejected - Overturned" from dropdown list with name: "STATUS_ID"
    And I select value: "Reported And Closed" from dropdown list with name: "STATUS_ID"
    And I select value: "Rework Required" from dropdown list with name: "STATUS_ID"
    And I select value: "Submitted" from dropdown list with name: "STATUS_ID"
    Then I click button with label: "clear"
    When I select value: "AML - DAML" from dropdown list with name: "DOMAIN_ID"
    And I select value: "AML - Manual SAR" from dropdown list with name: "DOMAIN_ID"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    Then I click button with label: "clear"
    When I select value: "Group" from dropdown list with name: "ORGUNIT_CODE"
    And I select value: "Shared" from dropdown list with name: "ORGUNIT_CODE"
    And I select value: "Virgin Money AMLA" from dropdown list with name: "ORGUNIT_CODE"
    And I select value: "Virgin Money Beneficial Owners" from dropdown list with name: "ORGUNIT_CODE"
    And I select value: "Virgin Money Employees" from dropdown list with name: "ORGUNIT_CODE"
    And I select value: "Virgin Money UK" from dropdown list with name: "ORGUNIT_CODE"
    Then I click button with label: "clear"
    When I select value: "XXCVDXX - Relating to any suspicious activity connected to COVID-19" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXD7XX - International PEPs" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXD8XX - Domestic PEPs" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXD9XX - Bribery and corruption" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXDRUXX - Illegal supply of drugs" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXF1XX - Proceeds from benefit fraud" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXF2XX - Excise evasion (duty on alcohol, tobacco, fuel etc.)" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXF3XX - Corporate tax evasion (tax evasion by businesses, corporations)" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXF4XX - Personal tax evasion (tax evasion by individuals e.g. income tax)" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXF5XX - VAT fraud e.g. carousel - Missing Trader Intra-Community (MTIC) Fraud" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXF9XX - Frauds against private sector" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXFIREXX - Firearms" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXGPSXX - Relating to suspected fraudulent use of Government Priority Schemes established as a result of COVID-19" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXGVTXX - Request for a defence under POCA for 3,000 pounds sterling or less" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXILTXX - Illegal lotteries - operating or facilitating illegal lotteries" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXMLTMXX - Money laundering through markets" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXMSHTXX - Modern slavery and human trafficking" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXOICXX - Organised immigration crime" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXPCPXX - Counter-proliferation" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXPRFXX - Rel. to person(s) providing prof. services or specialist knowledge that wittingly or unwittingly facilitates money laundering" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXPROPXX - Relates to purchases and rental of real estate property" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXS99XX - Request for a defence under POCA" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXSATXX - Relating to suspected fraudulent use of the HMRC" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXSNEXX - Money laundering and linked to sanctioned entities" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXTBMLXX - Trade-based money laundering" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXTEOSXX - Tax evasion offshore" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXTEUKXX - Tax evasion UK-based" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXV2XX - Risk to vulnerable adults" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXV3XX - Risk to children - including sexual abuse and exploitation" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXVAXX - Virtual assets" from dropdown list with name: "GLOSSARY_CODE"
    And I select value: "XXVICTXX - Where the purpose of the activity is to return money to a victim of crime" from dropdown list with name: "GLOSSARY_CODE"
    Then I click button with label: "clear"
    When I select value: "No" from dropdown list with name: "DEFENCE_REQUESTED"
    And I select value: "Yes" from dropdown list with name: "DEFENCE_REQUESTED"
    Then I click button with label: "clear"
    #6
    When I enter current date value to text field with id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__TO"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "clear"
    Then I ensure that dropdown list with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__STATUS_ID" has no value select
    And I ensure that value in field with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCreatedBetween_1__TO" is empty
    When I enter value: "%c%" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    Then I get table with name "DISC_VM_SearchDisclosuresSearchDisclosuresMatching_1_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field             | value    |
      | Case Name         | New Case |
      | Disclosure Status | New      |
    And I click button with label: "clear"
    When I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "DFRMWRN002 - You must specify at least ONE field in the CORE ATTRIBUTES region in this screen. The * wild card symbol can be used within a search string in place of one or more letters."
    When I enter value: "%c%" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1"
    And I enter value: "A while back I needed to count the amount of letters that a piece of text in an email template had (to avoid passing any character limits)" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresAssignedTo_1"
    And I click button with label: "Search"
    Then I see value: "A while back I needed to count the amount of letters that a piece of text in an email template had (to avoid passing any character limits)" in element with xpath: "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresAssignedTo_1']"
    And I click button with label: "clear"
    When I enter value: "%c%" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1"
    And I enter value: "A while back I needed to count the amount of letters that a piece of text in an email template had (to avoid passing any character limits). Unfortunately, I could not think of a quick way to do so on my macbook and I therefore turned to the Internet." to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresAssignedTo_1"
    And I click button with label: "Search"
    Then I see value: "A while back I needed to count the amount of letters that a piece of text in an email template had (to avoid passing any character limits). Unfortunately, I could not think of a quick way to do so on" in element with xpath: "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresAssignedTo_1']"
    And I click button with label: "clear"
    When I enter value: "%c%" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1"
    And I enter value: "E" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresAssignedTo_1"
    And I click button with label: "Search"
    Then I see value: "E" in element with xpath: "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresAssignedTo_1']"
    And I click button with label: "clear"
    When I enter value: "%c%" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1"
    And I enter value: "" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresAssignedTo_1"
    And I click button with label: "Search"
    Then I ensure that value in field with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresAssignedTo_1" is empty
    #8
    When I enter value: "A while back I needed to count the amount of letters that a piece of text in an email template had (to avoid passing any character limits)" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1"
    And I click button with label: "Search"
    Then I see value: "A while back I needed to count the amount of letters that a piece of text in an email template had (to avoid passing any character limits)" in element with xpath: "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1']"
    And I click button with label: "clear"
    When I enter value: "A while back I needed to count the amount of letters that a piece of text in an email template had (to avoid passing any character limits). Unfortunately, I could not think of a quick way to do so on my macbook and I therefore turned to the Internet Unfortunately, I could not think of a quick way to do so on my macbook and I therefore turned to the Internet" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1"
    And I click button with label: "Search"
    Then I see value: "A while back I needed to count the amount of letters that a piece of text in an email template had (to avoid passing any character limits). Unfortunately, I could not think of a quick way to do so on my macbook and I therefore turned to the Internet Unfor" in element with xpath: "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1']"
    And I click button with label: "clear"
    When I enter value: "W" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1"
    And I click button with label: "Search"
    Then I see value: "W" in element with xpath: "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1']"
    And I click button with label: "clear"
    When I enter value: "" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1"
    And I click button with label: "Search"
    Then I ensure that value in field with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseName_1" is empty
    #9
    When I enter value: "A while back I needed to count t" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseId_1"
    And I click button with label: "Search"
    Then I see value: "A while back I needed to count t" in element with xpath: "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseId_1']"
    And I click button with label: "clear"
    When I enter value: "A while back I needed to count the amount of letters that a piece of text in an email template" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseId_1"
    And I click button with label: "Search"
    Then I see value: "A while back I needed to count t" in element with xpath: "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseId_1']"
    And I click button with label: "clear"
    When I enter value: "T" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseId_1"
    And I click button with label: "Search"
    Then I see value: "T" in element with xpath: "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseId_1']"
    And I click button with label: "clear"
    When I enter value: "" to text field with Id: "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseId_1"
    And I click button with label: "Search"
    Then I ensure that value in field with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseId_1" is empty
    And I logout

    Examples:
      | user            |
      | test_lpe_inv    |
      #| test_lpe_mgr    |
      #|test_lpe_risksymgr|
      #| test_lpe_snrinv |
      #| test_lpe_supr   |