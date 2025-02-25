#mvn clean verify -Dcucumber.filter.tags="@MBv9-800" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroLinkedToBaseRegression
@MetroLinkedToBaseRegression_CDD
  # Main tickets
@MBv9-205
@MBv9-332
  # Zephyr Test
@MBv9-800

Feature: Test: Place of Birth and Tax Number added to CDD Datasource

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Confirmation that PlaceofBirth and TaxNumberIssuedBy are visible on Query Builder
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click on the Configuration in Production on CDD Scenario Manager Page
    Then I assert that data field "PlaceofBirth" is visible on Query Builder on CDD Configuration Page
    And I assert that data field "TaxNumberIssuedBy" is visible on Query Builder on CDD Configuration Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Checking if score is performed properly
    When I am changing customer id in xml message for incrementing one in file "<messageName>"
    And I send xml RT messages via REST API from file "<messageName>" and store Response Info
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer with id "<customerId>" and incremented number on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    Then I assert that value "Morocco" was triggered for check name "Country Risk" in Score Contributions on Customer Details Page
    And I assert that value "Morocco" was triggered for check name "Prohibited Country Risk" in Score Contributions on Customer Details Page
    And I logout

    Examples:
      | user  | customerId  | messageName       |
      | admin | TA_MBv9_800 | Test_MBv9_800.txt |
