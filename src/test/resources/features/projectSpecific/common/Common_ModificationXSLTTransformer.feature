@all
@common
@P2
@Common_ModificationXSLTTransformer
Feature: [DNBPLATMIG-6128][CRR 2024] XSLT transformer shall be modified

  Background:
    Given I open environment

  @DNBPLATMIG-6128
  Scenario Outline: Send second messages
    When I log into application by login: "<login>" and password: "<password>"
    And I send "1" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | login | password | messageName                  |
      | admin | password | DNBPLATMIG-6128_Customer.xml |

  @DNBPLATMIG-6128
  Scenario: XML Report verification in GUI
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "4433225ab"
    And I click on tab with label: "CDD Risk"
    And I click on link in row: "1" in field "cell_DNB_XML_Report" in section name: "Customer CDD Risk History"
    Then I see value: "T1" in field: "pairRight"
    And I see value: "T2" in field: "pairRight"