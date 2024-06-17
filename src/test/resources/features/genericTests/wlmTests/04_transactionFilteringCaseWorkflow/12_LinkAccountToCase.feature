#mvn clean verify -Dcucumber.filter.tags="@12_LinkAccountToCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmTf
@12_LinkAccountToCase
@TESTAUTOAI-633

Feature: WLM - TF - 012 - Case - Link Account to Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Link Account to Current Case from Entities->Accounts tab on Case Details Page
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
    And I navigate to "Accounts" Tab in Entities Tab on Case Details Page
    And I link Account To current Case in Accounts tab on Case Details Page
    Then I assert that remembered Account is present on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Account to Existing Case from Accounts Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I get first Account Id on Accounts Page
    And I select first Account checkbox on Accounts Page
    And I link Account to existing Case on Accounts Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Account is present on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Account to Current Case from Accounts Page (mass action)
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
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I get first Account Id on Accounts Page
    And I select first Account checkbox on Accounts Page
    And I link Account to current Case on Accounts Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Account is present on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Account to New Case from Accounts Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I get first Account Id on Accounts Page
    And I select first Account checkbox on Accounts Page
    And I link Account to new Case on Accounts Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Account is present on Case Details Page

    Examples:
      | user  |
      | admin |