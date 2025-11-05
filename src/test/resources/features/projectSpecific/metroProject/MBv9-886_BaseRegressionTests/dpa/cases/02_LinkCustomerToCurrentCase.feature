#mvn clean verify -Dcucumber.filter.tags="@GEN_087_LinkCustomerToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_linking
@GEN_087_LinkCustomerToCurrentCaseDpa

Feature: Permissions - 087 - Case - Link Customer(s) To Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link a customer(s) to current case (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer with id "<customerId>" on Customers Page
    #And I am searching for customer with id "<customerId>" and increment number from file "<fileName>" on Customers Page
    And I get first Customer Name on Customers Page
    And I select first Customer checkbox on Customers Page
    And I link Customer To current Case on Customers Page (Mass Action)
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page
    When I select remembered Customer on Case Details Page
    And I navigate to "Cases" tab on Customer Details Page
    Then I assert that Case with remembered Name is present on Customer Details Page
    And I logout

    # TO DO:
    # 1. Incrementation Cust id

    Examples:
      | user  | customerId                | fileName            |
      | admin | TA_DPA_CustLinkedCase_P-1 | MBv9-2249/CUSTOMERS |