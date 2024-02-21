@all
@common
@P2
@Common_AddressFieldCharLimit

Feature: [COMMON][P2][DNBPLATMIG-5622] Address field character limit

  Background:
    Given I open environment
    And I log into application by login: "dnb_aml_analyst" and password: "Password1"

  @DNBPLATMIG-5622
  Scenario: Providing data (updating customer with address 70 chars length if it's not provided)
    When I run DB update from file: "DNBPLATMIG-5622.sql"

  @DNBPLATMIG-5622
  Scenario Outline: Creating a new case and linking customer to it
    When I create new Case with narrativeCase: "DNBPLATMIG-5622", type: "AML - Suspicious Activity", organizationUnit: "Norway PB"
    And I am getting Case ID from main content on Case Details Page
    And I link Case to New Customer as Main Subject with customerId: "<custID>"
    Then I see link with field: "node noLink" and text: "<address>"
    And I logout from application

    Examples:
      | custID    | address                                                                                        |
      # if changing, change in sql as well !
      | 300105000 | 8731 RUSSIA LANE 8731 RUSSIA LANE 8731 RUSSIA LANE 8731 RUSSIA LANE 70, City, FREDERICK, 30066 |

  @DNBPLATMIG-5622
  Scenario: Creating AltInn Report
    When I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I create Altinn Report with caseReasons: "Annet"
    Then I see case status: "Altinn Review"
    And I logout from application

