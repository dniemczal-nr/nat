@all
@common
@P2
@Common_ViewXMLTemplate
Feature: [DNBPLATMIG-6162][CRR2024] View XML Template

  Background:
    Given I open environment

  @DNBPLATMIG-6162
  Scenario Outline: Send 1st message
    When I log into application by login: "<login>" and password: "<password>"
    And I send "1" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | login | password | messageName             |
      | admin | password | DNBPLATMIG-6162_1st.xml |

  @DNBPLATMIG-6162
  Scenario: 1st GUI verification
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "TEST"
    And I click on tab with label: "CDD Risk"
    And I click on link in row: "1" in field "cell_DNB_XML_Report" in section name: "Customer CDD Risk History"
    Then I see value: "Products" in field: "pairLeft2"
    And I see value: "None" in field: "pairLeft"

  @DNBPLATMIG-6162
  Scenario Outline: Send 2nd message
    When I log into application by login: "<login>" and password: "<password>"
    And I send "1" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | login | password | messageName             |
      | admin | password | DNBPLATMIG-6162_2nd.xml |

  @DNBPLATMIG-6162
  Scenario: 2nd GUI verification
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "111111"
    And I click on tab with label: "CDD Risk"
    And I click on link in row: "1" in field "cell_DNB_XML_Report" in section name: "Customer CDD Risk History"
    Then I see value: "Products" in field: "pairLeft2"
    And I see value: "CA" in field: "pairRight"