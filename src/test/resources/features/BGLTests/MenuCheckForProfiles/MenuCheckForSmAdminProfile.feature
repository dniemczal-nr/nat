#mvn clean verify -Dtags="@MenuCheckForSmAdminProfile" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForSmAdminProfile
@MenuCheckForProfiles
@BGL
@BGLN
@EBE000407-203
@ok

Feature: Menu Check For SM Admin Profile

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Menu Check For SM Admin Profile
    When I log into NetReveal as "demo sm admin compliance"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                                      | title                 |
      | Change Password                           | BGL                   |
      | Group Work->Alerts Technical Closure      | Request Alert Closure |
      | Back Office->Subjects->Customers          | Search Subjects       |
      | Back Office->Subjects->Associated Parties | Search Subjects       |
      | Back Office->Subjects->Counterparties     | Search Subjects       |
      | Back Office->Accounts                     | Search Accounts       |
      | Back Office->Transactions                 | Search Transactions   |
      | Back Office->Exempted Customers           | Exempted Customers    |
      | Back Office->Exempted Accounts            | Exempted Accounts     |
      | Dashboards->Alerts Dashboard              | Alerts Dashboard      |
      | Dashboards->Cases Dashboard               | Cases Dashboard       |
      | Dashboards->Detection Dashboard           | Detection Dashboard   |