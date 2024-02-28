#mvn clean verify -Dcucumber.filter.tags="@349_IDV_Detailed_Reasons_CloseFail_action" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@349_IDV_Detailed_Reasons_CloseFail_action
@BHFS-4550
@screenshot

Feature: Project Specific - 349 - Check if Close Fail has detailed reasons

  Background:
    Given I open NetReveal Environment

  @BHFS-4642
  Scenario Outline: Check if Close Fail has detailed reasons
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4439_IDV.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4439_IDV.xml" and store Response Info
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I run action: "Assign To Me"
    And I run action: "Recommend to Fail" with reason: "Fail-customer to resubmit ID&V"
    And I logout
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Recommend to Fail" from dropdown list with name: "STATUS_ID"
    And I enter value: "0" to text field with Id: "EIMBHFS_AlertsSearchResults_interactiveListTable_EIMBHFS_AgeInDays_2_filterCell_0"
    And I enter value: "0" to text field with Id: "EIMBHFS_AlertsSearchResults_interactiveListTable_EIMBHFS_AgeInDays_2_filterCell_1"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action "Close Fail" on WLM Alert Details Page
    Then I see value: "Fail" in dropdown list with name: "ID_VER_RESULT"
    And I see value: "N/A" in dropdown list with name: "ID_VER_RESULT"
    And I see value: "Pass" in dropdown list with name: "ID_VER_RESULT"
    And I see value: "Fail" in dropdown list with name: "ADDRESS_VER_RESULT"
    And I see value: "N/A" in dropdown list with name: "ADDRESS_VER_RESULT"
    And I see value: "Pass" in dropdown list with name: "ADDRESS_VER_RESULT"
    And I see value: "Fail" in dropdown list with name: "BANK_ACCOUNT_VER_RESULT"
    And I see value: "N/A" in dropdown list with name: "BANK_ACCOUNT_VER_RESULT"
    And I see value: "Pass" in dropdown list with name: "BANK_ACCOUNT_VER_RESULT"
    And I see value: "ID document not valid" in dropdown list with name: "ID_VER_RESUB_REASON"
    And I see value: "Image of ID document is not clear enough" in dropdown list with name: "ID_VER_RESUB_REASON"
    And I see value: "Image of face detected is not a live facial image" in dropdown list with name: "ID_VER_RESUB_REASON"
    And I see value: "Image of face detected is not clear enough" in dropdown list with name: "ID_VER_RESUB_REASON"
    And I see value: "Technical issue with document upload which requires resubmission" in dropdown list with name: "ID_VER_RESUB_REASON"
    And I see value: "Document does not contain residential address" in dropdown list with name: "ADD_VER_RESUB_REASON"
    And I see value: "Document does not contain the individuals name" in dropdown list with name: "ADD_VER_RESUB_REASON"
    And I see value: "Image of proof of address document is not clear enough to validate" in dropdown list with name: "ADD_VER_RESUB_REASON"
    And I see value: "Name on document does not match the individuals name held on file" in dropdown list with name: "ADD_VER_RESUB_REASON"
    And I see value: "Proof of address document is not dated within 6 months" in dropdown list with name: "ADD_VER_RESUB_REASON"
    And I see value: "Proof of address document provided is not from an acceptable source" in dropdown list with name: "ADD_VER_RESUB_REASON"
    And I see value: "Residential address on proof of address document does not match the address provided" in dropdown list with name: "ADD_VER_RESUB_REASON"
    And I see value: "Technical issue with document upload which requires resubmission" in dropdown list with name: "ADD_VER_RESUB_REASON"
    And I see value: "Bank account details do not match the bank account details held on file" in dropdown list with name: "BANK_ACC_VER_RESUB_REASON"
    And I see value: "Document does not contain the individuals name" in dropdown list with name: "BANK_ACC_VER_RESUB_REASON"
    And I see value: "Document is not dated within 6 months" in dropdown list with name: "BANK_ACC_VER_RESUB_REASON"
    And I see value: "Document is not from an acceptable source" in dropdown list with name: "BANK_ACC_VER_RESUB_REASON"
    And I see value: "Image of document is not clear enough" in dropdown list with name: "BANK_ACC_VER_RESUB_REASON"
    And I see value: "Name on document does not match the individuals name held on file" in dropdown list with name: "BANK_ACC_VER_RESUB_REASON"
    And I see value: "Technical issue with document upload which requires resubmission" in dropdown list with name: "BANK_ACC_VER_RESUB_REASON"
    When I enter the comment on Action Comment Section on Alert Details Page
    And I continue last action by clicking Save only on Alert Details Page
    Then I assert that Alert status is "Closed-IDV Review Failed"
    When I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    Then I see text: "BEAST comment" in: ""

    Examples:
     | user                  |
     | test-cddsupervisor    |

