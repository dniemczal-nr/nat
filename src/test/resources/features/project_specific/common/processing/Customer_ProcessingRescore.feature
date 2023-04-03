@all
@customer
@P3
@CustomerRescore
Feature: [CUSTOMER][P3][DNBPLATMIG-3304] Customer Processing Rescore/Change Risk

  Background:
    Given I open environment

  @DNBPLATMIG-3304
  Scenario: [AC S3] Inconsistent dates in Customer CDD Risk History
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "1111075278A"
    And I store value in field: "CUSTOMER_SOURCE_REF_ID" in section name: "Biographical Summary"
    And I click element with label: "CDD Risk"
    And I see "1" rows in table with ID: "CDD_CDDScoreHistory_listTable"
    And I click button with label: "Rescore"
    And I enter value: "Test1" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore, check value with name: "Test1"
    Then I see value: "Test1" in field: "cell_CDD_Comment" in row: "1" in section name: "Customer CDD Risk History"
    When I click button with label: "Change Risk"
    And I select value: "Increased" from dropdown list with name: "NEW_ASSIGNED_RISK_LEVEL_ID" in popup section
    And I enter value: "Test2" to text field: "COMMENTS" in popup section
    And I click button with label: "Save" in popup section
    Then I see following values in table in section with following name
      | VALUE     | FIELD NAME                   | ROW NUMBER | SECTION NAME              |
      | Manual    | cell_CDD_RiskSource          | 1          | Customer CDD Risk History |
      | Increased | cell_CDD_AssignedRiskLevel_1 | 1          | Customer CDD Risk History |
      | Test2     | cell_CDD_Comment             | 1          | Customer CDD Risk History |
    When I click button with label: "Change Risk"
    And I select value: "High" from dropdown list with name: "NEW_ASSIGNED_RISK_LEVEL_ID" in popup section
    And I enter value: "Test3" to text field: "COMMENTS" in popup section
    And I click button with label: "Save" in popup section
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME                   | ROW NUMBER | SECTION NAME              |
      | Manual | cell_CDD_RiskSource          | 1          | Customer CDD Risk History |
      | High   | cell_CDD_AssignedRiskLevel_1 | 1          | Customer CDD Risk History |
      | Test3  | cell_CDD_Comment             | 1          | Customer CDD Risk History |
    When I click on link with text: "Risk Score Analysis"
    Then I see following values in table in section with following id
      | VALUE  | FIELD NAME                   | ROW NUMBER | SECTION ID                         |
      | High   | cell_CDD_AssignedRiskLevel_1 | 1          | CDD_CDDScoreHistoryLeft_listTable  |
      | Manual | cell_CDD_RiskSource_2        | 1          | CDD_CDDScoreHistoryLeft_listTable  |
      | High   | cell_CDD_AssignedRiskLevel_2 | 1          | CDD_CDDScoreHistoryRight_listTable |
      | Manual | cell_CDD_RiskSource_3        | 1          | CDD_CDDScoreHistoryRight_listTable |
    Then I see following values in table in section with following id
      | VALUE     | FIELD NAME                   | ROW NUMBER | SECTION ID                         |
      | Increased | cell_CDD_AssignedRiskLevel_1 | 2          | CDD_CDDScoreHistoryLeft_listTable  |
      | Manual    | cell_CDD_RiskSource_2        | 2          | CDD_CDDScoreHistoryLeft_listTable  |
      | Increased | cell_CDD_AssignedRiskLevel_2 | 2          | CDD_CDDScoreHistoryRight_listTable |
      | Manual    | cell_CDD_RiskSource_3        | 2          | CDD_CDDScoreHistoryRight_listTable |
    Then I see following values in table in section with following id
      | VALUE  | FIELD NAME                   | ROW NUMBER | SECTION ID                         |
      | High   | cell_CDD_AssignedRiskLevel_1 | 3          | CDD_CDDScoreHistoryLeft_listTable  |
      | System | cell_CDD_RiskSource_2        | 3          | CDD_CDDScoreHistoryLeft_listTable  |
      | High   | cell_CDD_AssignedRiskLevel_2 | 3          | CDD_CDDScoreHistoryRight_listTable |
      | System | cell_CDD_RiskSource_3        | 3          | CDD_CDDScoreHistoryRight_listTable |
    Then I see following values in table in section with following id
      | VALUE  | FIELD NAME                   | ROW NUMBER | SECTION ID                         |
      | High   | cell_CDD_AssignedRiskLevel_1 | 4          | CDD_CDDScoreHistoryLeft_listTable  |
      | System | cell_CDD_RiskSource_2        | 4          | CDD_CDDScoreHistoryLeft_listTable  |
      | High   | cell_CDD_AssignedRiskLevel_2 | 4          | CDD_CDDScoreHistoryRight_listTable |
      | System | cell_CDD_RiskSource_3        | 4          | CDD_CDDScoreHistoryRight_listTable |
    When I click element with label: "Alerts"
    And I enter value: "CDD - Customer Acceptance" to filter field: "Type/Sub-Type"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME               | ROW NUMBER | SECTION NAME      |
      | High   | cell_CDD_AlertBO_CDDRisk | 1          | CDD Score History |
      | Manual | cell_CDD_RiskSource      | 1          | CDD Score History |
    Then I see following values in table in section with following name
      | VALUE     | FIELD NAME               | ROW NUMBER | SECTION NAME      |
      | Increased | cell_CDD_AlertBO_CDDRisk | 2          | CDD Score History |
      | Manual    | cell_CDD_RiskSource      | 2          | CDD Score History |
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME               | ROW NUMBER | SECTION NAME      |
      | High   | cell_CDD_AlertBO_CDDRisk | 3          | CDD Score History |
      | System | cell_CDD_RiskSource      | 3          | CDD Score History |
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME               | ROW NUMBER | SECTION NAME      |
      | High   | cell_CDD_AlertBO_CDDRisk | 4          | CDD Score History |
      | System | cell_CDD_RiskSource      | 4          | CDD Score History |
    When I click button with label: "Rescore"
    And I enter value: "Test4" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME               | ROW NUMBER | SECTION NAME      |
      | High   | cell_CDD_AlertBO_CDDRisk | 1          | CDD Score History |
      | System | cell_CDD_RiskSource      | 1          | CDD Score History |
    When I select menu option: "Back Office->Search Customer Score" to call screen
    And I enter value: "[CUSTOMER_SOURCE_REF_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on first link in field "CUSTOMER_SOURCE_REF_ID" in section name: "Result"
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME                                     | ROW NUMBER | SECTION NAME      |
      | High   | cell_DNB_CDD_AlertBO_CDDRisk_OnSearchCustScore | 1          | CDD Score History |
      | System | cell_DNB_CDD_RiskSource_OnSearchCustScore      | 1          | CDD Score History |
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME                                     | ROW NUMBER | SECTION NAME      |
      | High   | cell_DNB_CDD_AlertBO_CDDRisk_OnSearchCustScore | 2          | CDD Score History |
      | Manual | cell_DNB_CDD_RiskSource_OnSearchCustScore      | 2          | CDD Score History |
    Then I see following values in table in section with following name
      | VALUE     | FIELD NAME                                     | ROW NUMBER | SECTION NAME      |
      | Increased | cell_DNB_CDD_AlertBO_CDDRisk_OnSearchCustScore | 3          | CDD Score History |
      | Manual    | cell_DNB_CDD_RiskSource_OnSearchCustScore      | 3          | CDD Score History |
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME                                     | ROW NUMBER | SECTION NAME      |
      | High   | cell_DNB_CDD_AlertBO_CDDRisk_OnSearchCustScore | 4          | CDD Score History |
      | System | cell_DNB_CDD_RiskSource_OnSearchCustScore      | 4          | CDD Score History |
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME                                     | ROW NUMBER | SECTION NAME      |
      | High   | cell_DNB_CDD_AlertBO_CDDRisk_OnSearchCustScore | 5          | CDD Score History |
      | System | cell_DNB_CDD_RiskSource_OnSearchCustScore      | 5          | CDD Score History |
    When I click button with label: "Rescore"
    And I enter value: "Test5" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME                                     | ROW NUMBER | SECTION NAME      |
      | High   | cell_DNB_CDD_AlertBO_CDDRisk_OnSearchCustScore | 1          | CDD Score History |
      | System | cell_DNB_CDD_RiskSource_OnSearchCustScore      | 1          | CDD Score History |
    And I logout from application






