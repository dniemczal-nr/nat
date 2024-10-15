#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1786_RemoveHyphenFromPhoneNumberPrefix" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@SNBv8_1620_C1DeliveryDefects - Defect needs to be repaired and test case rebuild according to the defect
@SNBv8_1786_RemoveHyphenFromPhoneNumberPrefix

Feature: Remove Hyphen from Phone Number prefix

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Remove Hyphen from Phone Number prefix test for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Associated Information" tab on Associated Party Details Page
    Then I assert that correct Associated Information about Phone number is present on Associated Party Details Page
    And I logout

    Examples:
      | user  |
      | admin |

  @SNBv8_1786_RemoveHyphenFromPhoneNumberPrefix_AddOnlyPhoneNumber
  Scenario Outline: Remove Hyphen from Phone Number prefix test for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Associated Information" tab on Associated Party Details Page
    Then I add Associated Information about only Phone Number on Associated Party Details Page
    And I logout

    Examples:
      | user  |
      | admin |

  @SNBv8_1786_RemoveHyphenFromPhoneNumberPrefix_AddCountryCodeAndPhoneNumber
  Scenario Outline: Remove Hyphen from Phone Number prefix test for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Associated Information" tab on Associated Party Details Page
    Then I add Associated Information about Country Code and Phone Number on Associated Party Details Page
    And I logout

    Examples:
      | user  |
      | admin |

  @SNBv8_1786_RemoveHyphenFromPhoneNumberPrefix_AddAreaCodeAndPhoneNumber
  Scenario Outline: Remove Hyphen from Phone Number prefix test for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Associated Information" tab on Associated Party Details Page
    Then I add Associated Information about Area Code and Phone Number on Associated Party Details Page
    And I logout

    Examples:
      | user  |
      | admin |