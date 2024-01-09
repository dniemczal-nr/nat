@all
@screen
@P2
@Screen_CustIdToBeStoredInAlertHeaderTable
Feature: [BASE][P2][DNBPLATMIG-3397] Screen WLM - CustomerId needs to be stored in AlertHeader table for WLM Payment alerts against DS_XX datasources

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3397
  Scenario Outline: [AC S7] Sending message for the next scenarios
    When I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName                     |
      | DNBPLATMIG-3397_Customer.xml |
      | DNBPLATMIG-3397_Alert.xml    |


  @DNBPLATMIG-3397
  Scenario Outline: [AC S7] Validating alert
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see page with title: "EIM: WLM - Sanctions & PEP screening Alert:"
    And I logout from application

    Examples:
      | custID              |
      | 02096044844_TEST_92 |

  @DNBPLATMIG-3397
  Scenario Outline: [AC S7] Comparing values between DB and GUI going directly from Search Customer Page
    When I go to Customer with id: "<custID>"
    And I select value: "CUSTOMER_SOURCE_REF_ID" from "CUSTOMERS" where "CUSTOMER_ID='<custIDInDB>'"
    Then I see value: "[CUSTOMER_SOURCE_REF_ID]" in field: "pairRight fieldspan_EIM_BioSummary_CustRefId"
    When I select value: "CUSTOMER_NAME" from "CUSTOMERS" where "customer_id = '<custIDInDB>'"
    Then I see value: "[CUSTOMER_NAME]" in field: "pairRight fieldspan_EIM_BioSummary_name"
    And I see value: "WLM Norway" in field: "pairRight fieldspan_EIM_BioSummary_orgUnit"
    When I select value: "CUSTOMER_SEGMENT" from "(SELECT CUSTOMER_SOURCE_REF_ID,CUSTOMER_NAME,CUSTOMER_ORGUNIT_ID,CUSTOMER_SEGMENT,CUSTOMER_PEP_FLAG,CUSTOMER_CDD_RISK,CUSTOMER_PREVIOUSLY_REPORTED,CUSTOMER_CATEGORY_CODE,CUSTOMER_TYPE_CODE,CUSTOMER_COUNTRY_OF_RESIDENCE,SUBJECT_SOURCE_REF_ID,SUBJECT_NAME,SUBJECT_ORGUNIT_ID,SUBJECT_SOURCE,CUSTOMER_ID FROM ALERT_HEADER)" where "CUSTOMER_ID = '<custIDInDB>'"
    Then I see value: "[CUSTOMER_SEGMENT]" in field: "pairRight fieldspan_EIM_BioSummary_segment"
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_CustomerIsPEP"
    And I see value: "Low" in field: "pairRight fieldspan_EIM_CustomerCDDRisk"
    And I see value: "No" in field: "pairRight fieldspan_EIM_BioSummary_ResidensInForeign_Personal"
    And I see value: "Norway" in field: "pairRight fieldspan_EIM_BioSummary_CountryOfResidence_Personal"
    When I select value: "SUBJECT_SOURCE_REF_ID" from "(SELECT CUSTOMER_SOURCE_REF_ID,CUSTOMER_NAME,CUSTOMER_ORGUNIT_ID,CUSTOMER_SEGMENT,CUSTOMER_PEP_FLAG,CUSTOMER_CDD_RISK,CUSTOMER_PREVIOUSLY_REPORTED,CUSTOMER_CATEGORY_CODE,CUSTOMER_TYPE_CODE,CUSTOMER_COUNTRY_OF_RESIDENCE,SUBJECT_SOURCE_REF_ID,SUBJECT_NAME,SUBJECT_ORGUNIT_ID,SUBJECT_SOURCE,CUSTOMER_ID FROM ALERT_HEADER)" where "CUSTOMER_ID = '<custIDInDB>'"
    Then I see value: "[SUBJECT_SOURCE_REF_ID]" in field: "pairRight fieldspan_EIM_BioSummary_CustRefId"
    When I select value: "SUBJECT_NAME" from "(SELECT CUSTOMER_SOURCE_REF_ID,CUSTOMER_NAME,CUSTOMER_ORGUNIT_ID,CUSTOMER_SEGMENT,CUSTOMER_PEP_FLAG,CUSTOMER_CDD_RISK,CUSTOMER_PREVIOUSLY_REPORTED,CUSTOMER_CATEGORY_CODE,CUSTOMER_TYPE_CODE,CUSTOMER_COUNTRY_OF_RESIDENCE,SUBJECT_SOURCE_REF_ID,SUBJECT_NAME,SUBJECT_ORGUNIT_ID,SUBJECT_SOURCE,CUSTOMER_ID FROM ALERT_HEADER)" where "CUSTOMER_ID = '<custIDInDB>'"
    Then I see value: "[SUBJECT_NAME]" in field: "pairRight fieldspan_EIM_BioSummary_name"
    And I see value: "Customer" in field: "pairRight fieldspan_EIM_CustomerCategoryDesc"
    And I logout from application

    Examples:
      | custID              | custIDInDB              |
      | 02096044844_TEST_92 | PMNODN2102115100_PI_007 |

  @DNBPLATMIG-3397
  Scenario Outline: [AC S7] Comparing values between DB and GUI through going to the customer by alert
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<custID>" to text field: "SUBJECT_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    And I select value: "CUSTOMER_SOURCE_REF_ID" from "(SELECT CUSTOMER_SOURCE_REF_ID,CUSTOMER_NAME,CUSTOMER_ORGUNIT_ID,CUSTOMER_SEGMENT,CUSTOMER_PEP_FLAG,CUSTOMER_CDD_RISK,CUSTOMER_PREVIOUSLY_REPORTED,CUSTOMER_CATEGORY_CODE,CUSTOMER_TYPE_CODE,CUSTOMER_COUNTRY_OF_RESIDENCE,SUBJECT_SOURCE_REF_ID,SUBJECT_NAME,SUBJECT_ORGUNIT_ID,SUBJECT_SOURCE,CUSTOMER_ID FROM ALERT_HEADER)" where "customer_id = '<custIDInDB>'"
    Then I see value: "[CUSTOMER_SOURCE_REF_ID]" in field: "pairRight fieldspan_EIM_BioSummary_CustRefId"
    When I select value: "CUSTOMER_NAME" from "(SELECT CUSTOMER_SOURCE_REF_ID,CUSTOMER_NAME,CUSTOMER_ORGUNIT_ID,CUSTOMER_SEGMENT,CUSTOMER_PEP_FLAG,CUSTOMER_CDD_RISK,CUSTOMER_PREVIOUSLY_REPORTED,CUSTOMER_CATEGORY_CODE,CUSTOMER_TYPE_CODE,CUSTOMER_COUNTRY_OF_RESIDENCE,SUBJECT_SOURCE_REF_ID,SUBJECT_NAME,SUBJECT_ORGUNIT_ID,SUBJECT_SOURCE,CUSTOMER_ID FROM ALERT_HEADER)" where "customer_id = '<custIDInDB>'"
    Then I see value: "[CUSTOMER_NAME]" in field: "pairRight fieldspan_EIM_BioSummary_name"
    And I see value: "WLM Norway" in field: "pairRight fieldspan_EIM_BioSummary_orgUnit"
    When I select value: "CUSTOMER_SEGMENT" from "(SELECT CUSTOMER_SOURCE_REF_ID,CUSTOMER_NAME,CUSTOMER_ORGUNIT_ID,CUSTOMER_SEGMENT,CUSTOMER_PEP_FLAG,CUSTOMER_CDD_RISK,CUSTOMER_PREVIOUSLY_REPORTED,CUSTOMER_CATEGORY_CODE,CUSTOMER_TYPE_CODE,CUSTOMER_COUNTRY_OF_RESIDENCE,SUBJECT_SOURCE_REF_ID,SUBJECT_NAME,SUBJECT_ORGUNIT_ID,SUBJECT_SOURCE,CUSTOMER_ID FROM ALERT_HEADER)" where "CUSTOMER_ID = '<custIDInDB>'"
    Then I see value: "[CUSTOMER_SEGMENT]" in field: "pairRight fieldspan_EIM_BioSummary_segment"
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_CustomerIsPEP"
    And I see value: "Low" in field: "pairRight fieldspan_EIM_CustomerCDDRisk"
    And I see value: "No" in field: "pairRight fieldspan_EIM_BioSummary_ResidensInForeign_Personal"
    And I see value: "Norway" in field: "pairRight fieldspan_EIM_BioSummary_CountryOfResidence_Personal"
    When I select value: "SUBJECT_SOURCE_REF_ID" from "(SELECT CUSTOMER_SOURCE_REF_ID,CUSTOMER_NAME,CUSTOMER_ORGUNIT_ID,CUSTOMER_SEGMENT,CUSTOMER_PEP_FLAG,CUSTOMER_CDD_RISK,CUSTOMER_PREVIOUSLY_REPORTED,CUSTOMER_CATEGORY_CODE,CUSTOMER_TYPE_CODE,CUSTOMER_COUNTRY_OF_RESIDENCE,SUBJECT_SOURCE_REF_ID,SUBJECT_NAME,SUBJECT_ORGUNIT_ID,SUBJECT_SOURCE,CUSTOMER_ID FROM ALERT_HEADER)" where "CUSTOMER_ID = '<custIDInDB>'"
    Then I see value: "[SUBJECT_SOURCE_REF_ID]" in field: "pairRight fieldspan_EIM_BioSummary_CustRefId"
    When I select value: "SUBJECT_NAME" from "(SELECT CUSTOMER_SOURCE_REF_ID,CUSTOMER_NAME,CUSTOMER_ORGUNIT_ID,CUSTOMER_SEGMENT,CUSTOMER_PEP_FLAG,CUSTOMER_CDD_RISK,CUSTOMER_PREVIOUSLY_REPORTED,CUSTOMER_CATEGORY_CODE,CUSTOMER_TYPE_CODE,CUSTOMER_COUNTRY_OF_RESIDENCE,SUBJECT_SOURCE_REF_ID,SUBJECT_NAME,SUBJECT_ORGUNIT_ID,SUBJECT_SOURCE,CUSTOMER_ID FROM ALERT_HEADER)" where "CUSTOMER_ID = '<custIDInDB>'"
    Then I see value: "[SUBJECT_NAME]" in field: "pairRight fieldspan_EIM_BioSummary_name"
    And I see value: "Customer" in field: "pairRight fieldspan_EIM_CustomerCategoryDesc"
    And I logout from application

    Examples:
      | custID              | custIDInDB              |
      | 02096044844_TEST_92 | PMNODN2102115100_PI_007 |