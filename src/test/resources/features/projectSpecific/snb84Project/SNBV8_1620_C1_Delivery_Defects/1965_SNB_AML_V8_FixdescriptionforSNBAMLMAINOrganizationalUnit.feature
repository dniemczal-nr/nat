#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1965_FixdescriptionforSNBAMLMAINOrganizationalUnit" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1965_FixdescriptionforSNBAMLMAINOrganisationalUnit

Feature: SNBV8-1965 - Fix description for SNBAMLMAIN Organisational Unit

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Fix description for SNBAMLMAIN Organisational Unit: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    #And I see text: "SNB AML Main - Main Branch Level for SNB AML" in : "SNBAMLMAIN"
    #And I see values: "SNB AML Main - Main Branch Level for SNB AML" in field: "base_OrgUnitList_sort2"
    And I see value: "SNB AML Main - Main Branch Level for SNB AML" in text field: "cell_base_OrgUnitDescription"
    And I logout

    Examples:
      | user  |
      | admin |
