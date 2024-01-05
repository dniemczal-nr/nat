#mvn clean verify -Dcucumber.filter.tags="@PRO_233_NegativeTest_Active_Profiles_WLM_Alert_Generated" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_233_NegativeTest_Active_Profiles_WLM_Alert_Generated
@BHFSGEP-6556
@screenshot

Feature: Project Specific - 233 - Negative Test - Active profiles - WLM alert generated

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Negative Test - Active profiles - WLM alert generated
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
    And I clear and enter with alertid: "WSB2301090000004862%"
    Then I see link with text: "<wlm alert>"
    When I click on link with text: "<wlm alert>"
    Then I see text: "<check name>" in: "ab-value ab-read-only ab-text-field"

    Examples:
      | user  | id                   | wlm alert             | check name                                         |
      | admin | BHS_CUST_3891_QA_008 | WSB230109000000486245 | Delta Subject Name against Factiva PFA for HR PEPS |
      | admin | BHS_CUST_3891_QA_009 | WSB230109000000486246 | Delta Subject Name against DJ Applicable Sanctions |
      | admin | BHS_CUST_3891_QA_010 | WSB230109000000486252 | Delta Subject Name against Factiva PFA for SR RCAs |