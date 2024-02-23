#mvn clean verify -Dtags="@134" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@134
@NetReveal
@AmlCaseSubjectsScreen
@AML


Feature: 134 AML Case Subjects Screen

  Background:
    Given I open NetReveal Environment

  @134-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 134-1 Verify that the "<User>" user can access the AML Case Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Subjects"
    Then I assert that screen ID of the page contains: "EIM_Case_SubjectsView"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @134-2
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 134-2 Verify that the "<User>" user can access the "<Tab>" tab on the AML Case Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Subjects"
    Then I assert that screen ID of the page contains: "EIM_Case_SubjectsView"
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

  @134-3
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 134-3 Verify that the "<User>" user cannot see any active workflow action button under the "<Tab>" tab on the AML Case Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Subjects"
    And I click on tab with label: "<Tab>"
    Then I assert that I cannot see any active workflow action button under the "<Tab>" tab on the AML Case Subjects screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab       |
      | AML Read-Only Nordea Bank group | Customers |
      | AML Read-Only Nordea Bank group | Employees |

  @134-4
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 134-4 Verify that the "<User>" user cannot see the "<Action>" action button under the "<Tab>" tab on the AML Case Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Subjects"
    And I click on tab with label: "<Tab>"
    Then I assert that I cannot see the "<Action>" action button on the AML Case Subjects screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab                      | Action                                               |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Attach new Note to selected Associated Parties       |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Create Case on selected Associated Parties           |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Link selected Associated Parties to the Current Case |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Link Associated Parties to an existing case          |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Create Alert on selected Associated Parties          |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Link to Current Alert                                |

#  @134-5
#    @ignore
#    @Functional
#    @Negative
#    @AML
#    @BasePlat
#    @Permissions
#    @Visibility
#    @ActionUnavailable
#  Scenario Outline: 134-5 Verify that the "<User>" user cannot click on the "<Action>" action button on the AML Case Subjects screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Cases"
#    And I provide and submit a search criteria on All Cases screen:
#      | field           | value             |
#      | Case Identifier | <Case Identifier> |
#    And I open the first not locked case from the search results list on All Cases screen
#    And I click button with label: "Subjects"
#    And I click on tab with label: "<Tab>"
#    Then I assert that the "<Action>" action button is inactive on the AML Case Subjects screen
#    And I am on Main Menu
#    And I log out
#
#    @P3
#    @EBE000320-3737
#    Examples:
#      | User                            | Case Identifier | Tab                      | Action                  |
#      | AML Read-Only Nordea Bank group | C210401388      | Customers                | Unlink                  |
#      | AML Read-Only Nordea Bank group | C210401388      | Employees                | Unlink                  |
#      | AML Read-Only Nordea Bank group | C210401388      | Other Associated Parties | Unlink                  |
#      | AML Read-Only Nordea Bank group | C210401388      | Other Associated Parties | Generate Correspondence |
#      | AML Read-Only Nordea Bank group | C210401388      | All Subjects: Tree View  | Link Employee           |
#      | AML Read-Only Nordea Bank group | C210401388      | All Subjects: Tree View  | Link Customer           |
#      | AML Read-Only Nordea Bank group | C210401388      | All Subjects: Tree View  | Link Associated Party   |

  @134-6
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 134-6 Verify that the "<User>" user cannot perform the "<Action>" action on the AML Case Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Subjects"
    And I click on tab with label: "<Tab>"
    And I click on the "<Action>" action button on the AML Case Subjects screen
    Then I assert that the "Submit" action button is inactive on the AML Case Subjects screen
    And I click on the "Cancel" action button on the AML Case Subjects screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab                      | Action                            |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Create Personal Associated Party  |
      | AML Read-Only Nordea Bank group | Other Associated Parties | Create Corporate Associated Party |
      | AML Read-Only Nordea Bank group | All Subjects: Tree View  | Add Personal Associated Party     |
      | AML Read-Only Nordea Bank group | All Subjects: Tree View  | Add Corporate Associated Party    |

  @134-7
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 134-7 Verify that the "<User>" user cannot perform the "Link another Associated Party" action under the "Other Associated Parties" tab on the AML Case Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Subjects"
    And I click on tab with label: "Other Associated Parties"
    And I click on the "Link another Associated Party" action button on the AML Case Subjects screen
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field                 | value            |
      | Associated Party Name | %a%              |
      | Subject Type          | Associated Party |
    And I select first matched associated party on EIM Search Subjects screen
    Then I assert that below options in Main Action Button dropdown are not clickable on Common NetReveal screen:
      | Link to Current Case |
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

#  @134-8
#    @ignore
#    @Functional
#    @Positive
#    @AML
#    @BasePlat
#    @Permissions
#  Scenario Outline: 134-8 Verify that the "<User>" user can access the <Subject> Details screen from the AML Case Subjects screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Cases"
#    And I provide and submit a search criteria on All Cases screen:
#      | field           | value             |
#      | Case Identifier | <Case Identifier> |
#    And I open the first not locked case from the search results list on All Cases screen
#    And I click button with label: "Subjects"
#    And I click on tab with label: "<Tab>"
#    And I click on the first name in the "<Tab>" table on the AML Case Subjects screen
#    Then I assert that screen ID of the page contains: "<Screen ID>"
#    And I am on Main Menu
#    And I log out
#
#    @P3
#    @EBE000320-3737
#    Examples:
#      | User                            | Case Identifier | Tab                      | Subject          | Screen ID                             |
#      | AML Read-Only Nordea Bank group | C210401388      | Customers                | Customer         | EIM__CorporateCustomerSummary         |
#      | AML Read-Only Nordea Bank group | C210401388      | Employees                | Employee         | EIM_Employee_Details                  |
#      | AML Read-Only Nordea Bank group | C210401388      | Other Associated Parties | Associated Party | EIM__CorporateAssociatedParty_Details |