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

  Scenario Outline: Providing customer
    When I send xml RT message via REST API from file "<messageName>" and store Response Info if there is no records in database table "CUSTOMERS" using condition "CUSTOMER_ID='<customerId>'"

    Examples:
      | messageName       | customerId    |
      | Test_MBv9_800.txt | TA_MBv9_800_2 |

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

  Scenario Outline: Unlocking customer when needed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked customerId "<customerId>" and unlock it if it is needed on Lock Manager Page
    And I logout

    Examples:
      | user  | customerId    |
      | admin | TA_MBv9_800_2 |

  Scenario Outline: Checking if score is performed properly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer with id "<customerId>" on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    Then I assert that value "Morocco" was triggered for check name "Country Risk" in Score Contributions on Customer Details Page
    And I assert that value "Morocco" was triggered for check name "Prohibited Country Risk" in Score Contributions on Customer Details Page
    And I logout

    Examples:
      | user  | customerId    |
      | admin | TA_MBv9_800_2 |
