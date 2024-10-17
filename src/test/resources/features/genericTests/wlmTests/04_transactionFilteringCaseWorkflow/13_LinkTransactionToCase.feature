#mvn clean verify -Dcucumber.filter.tags="@13_LinkTransactionToCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmTf
@13_LinkTransactionToCase
@TESTAUTOAI-634

Feature: WLM - TF - 013 - Case - Link Transaction to Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Link Transaction to Current Case from Entities->Transactions tab on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Date From     | 01/05/2009            |
      | Status        | Under Investigation   |
    And I select the first available case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    And I click link Another Transaction to the Case in Transactions tab on Transactions Page
    And I search all Transactions on Transactions Page
    And I get first available Transactions Id on Transactions Page
    And I select first available Transactions checkbox on Transactions Page
    And I link Transaction to current Case on Transactions Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Transaction is present on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Transaction to Existing Case from Transactions Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I search all Transactions on Transactions Page
    And I get first available Transactions Id on Transactions Page
    And I select first available Transactions checkbox on Transactions Page
    And I link Transaction to existing Case on Transactions Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Transaction is present on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Transaction to Current Case from Transactions Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Date From     | 01/05/2009            |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Under Investigation   |
    And I store first available Case Name on All Cases Page
    And I select the first available case on All Cases Page
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I search all Transactions on Transactions Page
    And I get first available Transactions Id on Transactions Page
    And I select first available Transactions checkbox on Transactions Page
    And I link Transaction to current Case on Transactions Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Transaction is present on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Transaction to New Case from Transactions Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I search all Transactions on Transactions Page
    And I get first available Transactions Id on Transactions Page
    And I select first available Transactions checkbox on Transactions Page
    And I link Transaction to new Case on Transactions Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Transaction is present on Case Details Page

    Examples:
      | user  |
      | admin |