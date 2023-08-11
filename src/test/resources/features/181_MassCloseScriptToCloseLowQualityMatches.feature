#mvn clean verify -Dtags="@181" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.209 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=49

@181
@NetReveal
@MassClose
@Sanity
@WLM

Feature: 181 Mass Close Script To Close Low Quality Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Mass Close Low Quality Alerts CSS
    When I log into NetReveal as "admin"
    And I am on Main Menu
    When I open menu item: "Back Office->Subjects->Customers"
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field        | value    |
      | Customer Id  | <Id>     |
      | Subject Type | Customer |
    And I open first customer from search results list on EIM Search Subjects screen
    And I click on tab with label: "Alerts"
    And I click on the first Alert Identifier
    Then I execute mass close query for alert type: "<Type>" and matched name: "<Name>":
    And I am on Main Menu
    When I open menu item: "Back Office->Subjects->Customers"
    And I wait here for: "120" seconds
    And I open last closed alert on Customers page
    Then I assert that I see alert in status "L1 Closed" on Alert Details screen
    Then I assert that latest entry in the Audit Log contains following data on CSS Batch Alert Details screen:
      | Action  | From Status | To Status | Reason                   |
      | Outcome | L1 New      | L1 New    | Not presented for review |
    And I am on Main Menu
    And I log out

    Examples:
      | Id                  | Type | Name               |
      | RT_UQID_CUST_7864 | CSS  | Stefano Cianciotta |

  Scenario Outline: Mass Close Low Quality Alerts TSS
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Data Source            | SWIFT_MX   |
      | Active/Inactive        | Active     |
      | Status                 | L1 New     |
    And I filter results by "Description" column with "<Name>" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to "Alert Details" tab on Alert Details screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    Then I execute mass close query for alert type: "<Type>" and matched name: "<Name>":
    And I am on Main Menu
    When I open menu item: "Back Office->Subjects->Customers"
    And I wait here for: "120" seconds
    And I open last closed alert on Customers page
    Then I assert that I see alert in status "L1 Released" on Alert Details screen
    And I go to Audit Log tab
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action  | From Status | To Status | Reason                   |
      | Outcome | L1 New      | L1 New    | Not presented for review |
    And I am on Main Menu
    And I log out

    Examples:
      | Type | Name                |
      | TSS  | FRANCESCO SCHIAVONE |