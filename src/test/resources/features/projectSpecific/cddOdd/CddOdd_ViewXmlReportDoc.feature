@all
@cdd_odd
@P2
@CddOdd_ViewXmlReportDoc

Feature: [CRR 2024][DNBPLATMIG-6053] View XML Report Documentation

  @DNBPLATMIG-6053
  Scenario Outline: Validation of presence of new values on View XML Report Page
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on link in row: "1" in field "cell_DNB_XML_Report" in section name: "Customer CDD Risk History"
    # Validation on View XML Report Page on hold until missing Agnieszka's changes on QA will be fixed

    Examples:
      | custID            |
      # Retail cust
      | DNBPLATMIG6053R   |
      # Corporate cust
      | 00DNBPLATMIG6053C |

  @DNBPLATMIG-6053
  Scenario Outline: Validation of values in XML files - without Income
    Then I assert that there is a value: "<value>" under tag: "<tag>" at index: "<index>" in XML file with name: "<fileName>" with starting tag: "CicGeneral"

    Examples:
      | fileName                                  | index | value        | tag             |
      # Retail
      | DNBPLATMIG-6053_RetailCustUnenveloped.xml | 4     | N            | Deleted         |
      | DNBPLATMIG-6053_RetailCustUnenveloped.xml | 7     | 202402221544 | FromTimestamp   |
      | DNBPLATMIG-6053_RetailCustUnenveloped.xml | 7     | 999912312359 | ToTimestamp     |
      | DNBPLATMIG-6053_RetailCustUnenveloped.xml | 1     | B            | incomedeclarNew |
      | DNBPLATMIG-6053_RetailCustUnenveloped.xml | 5     | N            | Deleted         |
      | DNBPLATMIG-6053_RetailCustUnenveloped.xml | 8     | 202402221544 | FromTimestamp   |
      | DNBPLATMIG-6053_RetailCustUnenveloped.xml | 8     | 999912312359 | ToTimestamp     |
      # Corp
      | DNBPLATMIG-6053_CorpCustUnenveloped.xml   | 1     | N            | Deleted         |
      | DNBPLATMIG-6053_CorpCustUnenveloped.xml   | 6     | 202402221544 | FromTimestamp   |
      | DNBPLATMIG-6053_CorpCustUnenveloped.xml   | 6     | 999912312359 | ToTimestamp     |
      | DNBPLATMIG-6053_CorpCustUnenveloped.xml   | 1     | RI           | prisourInc      |
      | DNBPLATMIG-6053_CorpCustUnenveloped.xml   | 2     | N            | Deleted         |
      | DNBPLATMIG-6053_CorpCustUnenveloped.xml   | 7     | 202402221544 | FromTimestamp   |
      | DNBPLATMIG-6053_CorpCustUnenveloped.xml   | 7     | 999912312359 | ToTimestamp     |
