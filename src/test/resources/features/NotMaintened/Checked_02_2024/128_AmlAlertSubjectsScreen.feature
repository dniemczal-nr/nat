#mvn clean verify -Dtags="@128" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@128
@NetReveal
@AmlAlertSubjectsScreen
@AML

Feature: 128 AML Alert Subjects Screen

  Background:
    Given I open NetReveal Environment

  @128-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 128-1 Verify that the "<User>" user can access the AML Alert Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Subjects"
    Then I assert that screen ID of the page contains: "EIM_Alert_AssociatedCustomers"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @128-2
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 128-2 Verify that the "<User>" user can access the "<Tab>" tab on the AML Alert Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Subjects"
    Then I assert that screen ID of the page contains: "EIM_Alert_AssociatedCustomers"
    When I click on tab with label: "<Tab>"
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab                      |
      | AML Read-Only Nordea Bank group | Customers                |
      | AML Read-Only Nordea Bank group | Employees                |
      | AML Read-Only Nordea Bank group | Other Associated Parties |

  @128-3
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 128-3 Verify that the "<User>" user cannot see the "<Action>" action button under the "<Tab>" tab on the AML Alert Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Subjects"
    And I click on tab with label: "<Tab>"
    Then I assert that I cannot see the "<Action>" action button on the AML Alert Subjects screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab                      | Action                                               |
      | AML Read-Only Nordea Bank group | Customers                | Attach new Note to selected customer(s)              |
      | AML Read-Only Nordea Bank group | Customers                | Create case on selected customer(s)                  |
      | AML Read-Only Nordea Bank group | Customers                | Link selected customer(s) to the current case        |
      | AML Read-Only Nordea Bank group | Customers                | Link customer(s) to an existing case                 |
      | AML Read-Only Nordea Bank group | Customers                | Create Alert on selected customer(s)                 |
      | AML Read-Only Nordea Bank group | Customers                | Link to Current Alert                                |
      | AML Read-Only Nordea Bank group | Customers                | Link Customer To Alert                               |
      | AML Read-Only Nordea Bank group | Employees                | Attach new Note to selected employee(s)              |
      | AML Read-Only Nordea Bank group | Employees                | Create case on selected employee(s)                  |
      | AML Read-Only Nordea Bank group | Employees                | Link selected employee(s) to the current case        |
      | AML Read-Only Nordea Bank group | Employees                | Link employee(s) to an existing case                 |
      | AML Read-Only Nordea Bank group | Employees                | Create alert on selected employee(s)                 |
      | AML Read-Only Nordea Bank group | Employees                | Link Employee                                        |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Attach new Note to selected Associated Parties       |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Create Case on selected Associated Parties           |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Link selected Associated Parties to the Current Case |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Link Associated Parties to an existing case          |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Create Alert on selected Associated Parties          |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Link to Current Alert                                |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Create Associated Party                              |

#  @128-4
#    @ignore
#    @Functional
#    @Negative
#    @AML
#    @BasePlat
#    @Permissions
#    @Visibility
#    @ActionUnavailable
#  Scenario Outline: 128-4 Verify that the "<User>" user cannot click on the "<Action>" action button on the AML Alert Subjects screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Generic"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field    | value      |
#      | Alert ID | <Alert ID> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I click button with label: "Subjects"
#    And I click on tab with label: "<Tab>"
#    Then I assert that the "<Action>" action button is inactive on the AML Alert Subjects screen
#    And I am on Main Menu
#    And I log out
#
#    @P3
#    @EBE000320-3737
#    Examples:
#      | User                            | Alert ID    | Tab                      | Action                |
#      | AML Read-Only Nordea Bank group | A2104026927 | Customers                | Unlink                |
#      | AML Read-Only Nordea Bank group | A2104026927 | Employees                | Unlink                |
#      | AML Read-Only Nordea Bank group | A2104026927 | Other Associated Parties | Unlink                |
#      | AML Read-Only Nordea Bank group | A2104026927 | All Subjects: Tree View  | Link Employee         |
#      | AML Read-Only Nordea Bank group | A2104026927 | All Subjects: Tree View  | Link Customer         |
#      | AML Read-Only Nordea Bank group | A2104026927 | All Subjects: Tree View  | Link Associated Party |

  @128-5
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 128-5 Verify that the "<User>" user cannot perform the "<Action>" action in the "All Subjects: Tree View" section on the AML Alert Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Subjects"
    And I click on the "<Action>" action button on the AML Alert Subjects screen
    Then I assert that the "Submit" action button is inactive on the AML Alert Subjects screen
    And I click on the "Cancel" action button on the AML Alert Subjects screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Action                         |
      | AML Read-Only Nordea Bank group | Add Personal Associated Party  |
      | AML Read-Only Nordea Bank group | Add Corporate Associated Party |

  @128-6
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 128-6 Verify that the "<User>" user cannot perform the "Link another Associated Party" action under the "Other Associated Parties" tab on the AML Alert Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Subjects"
    And I click on tab with label: "Other Associated Parties"
    And I click on the "Link another Associated Party" action button on the AML Alert Subjects screen
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field                 | value            |
      | Associated Party Name | %a%              |
      | Subject Type          | Associated Party |
    And I select first matched associated party on EIM Search Subjects screen
    Then I assert that below options in Main Action Button dropdown are not clickable on Common NetReveal screen:
      | Link to Current Alert |
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

#  @128-7
#    @ignore
#    @Functional
#    @Positive
#    @AML
#    @BasePlat
#    @Permissions
#  Scenario Outline: 128-7 Verify that the "<User>" user can access the <Subject> Details screen from the AML Alert Subjects screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Generic"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field    | value      |
#      | Alert ID | <Alert ID> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I click button with label: "Subjects"
#    And I click on tab with label: "<Tab>"
#    And I click on the first name in the "<Tab>" table on the AML Alert Subjects screen
#    Then I assert that screen ID of the page contains: "<Screen ID>"
#    And I am on Main Menu
#    And I log out
#
#    @P3
#    @EBE000320-3737
#    Examples:
#      | User                            | Alert ID    | Tab                      | Subject          | Screen ID                            |
#      | AML Read-Only Nordea Bank group | A2104026927 | Customers                | Customer         | EIM__CorporateCustomerSummary        |
#      | AML Read-Only Nordea Bank group | A2104026927 | Employees                | Employee         | EIM_Employee_Details                 |
#      | AML Read-Only Nordea Bank group | A2104026927 | Other Associated Parties | Associated Party | EIM__PersonalAssociatedParty_Details |