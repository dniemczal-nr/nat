#mvn clean verify -Dcucumber.filter.tags="@PRO_234_WLM_Tuning_RCA_Screening_On_Personal_Customers" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_234_WLM_Tuning_RCA_Screening_On_Personal_Customers
@BHFSGEP-6553
@screenshot

Feature: Project Specific - 234 - WLM Tuning -RCA screening on Personal customers

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM Tuning -RCA screening on Personal customers
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Alerts"
    When I click on link with text: "Alerts"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "WSB23011000000049024%"
    Then I see link with text: "<wlm alert>"
    When I click on link with text: "<wlm alert>"
    Then I see text: "<check name>" in: "ab-value ab-read-only ab-text-field"
    When I click element by id: "back"
    And I click on link with text: "Network"
    Then I see link with text: "Network"

    Examples:
      | user  | id                        | wlm alert             | check name                                         |
      | admin | BAE_CUST_5882_QA_003      | WSB230110000000490242 | Delta Subject Name against Factiva PFA for SR RCAs |
      | admin | BAE_CUST_5882_QA_003_PROP | WSB230110000000490243 | Delta Subject Name against Factiva PFA for SR RCAs |