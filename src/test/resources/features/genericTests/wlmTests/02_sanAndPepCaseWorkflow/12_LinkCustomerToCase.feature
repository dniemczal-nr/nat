#mvn clean verify -Dcucumber.filter.tags="@12_LinkCustomerToCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmCases
@WlmSanAndPep
@12_LinkCustomerToCase
@TESTAUTOAI-689

Feature: WLM - S&P - 012 - Case - Link Customer to Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Link Customer to Case from Subject->Customers tab on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | Sanctions & PEP     |
      | Date From     | 01/05/2009          |
      | Status        | Under Investigation |
    And I select the first available case on All Cases Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page

    Examples:
      | user  |
      | admin |

  @aaa
  Scenario Outline: Link Customer to Existing Case from Customers Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                  |
      | Name              | TF Case Test timestamp |
      | Description       | Test Create TF Case    |
      | Type/Sub-Type     | Sanctions & PEP        |
      | Organization Unit | Group                  |
    Then I see successfully created Case on case Details Page
    When I am getting Case ID from main content on Case Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select first Customer checkbox on Customers Page
    And I get and store first Customer Id on Customers Page
    And I link Customer to remembered Existing Case on Customers Page (Mass Action)
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I apply the following filters in Customers view on Case Details Page:
      | field      | value                |
      | customerId | rememberedCustomerId |
    Then I assert that remembered Customer Id is present on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Customer to Current Case from Customers Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | Sanctions & PEP     |
      | Date From     | 01/05/2009          |
      | Status        | Under Investigation |
    And I store first available Case Name on All Cases Page
    And I select the first available case on All Cases Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I get first Customer Name on Customers Page
    And I select first Customer checkbox on Customers Page
    And I link Customer To current Case on Customers Page (Mass Action)
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Customer to New Case from Customers Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I get first Customer Name on Customers Page
    And I select first Customer checkbox on Customers Page
    And I link Customer To new "Sanctions & PEP" Case on Customers Page - Mass Action
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page

    Examples:
      | user  |
      | admin |