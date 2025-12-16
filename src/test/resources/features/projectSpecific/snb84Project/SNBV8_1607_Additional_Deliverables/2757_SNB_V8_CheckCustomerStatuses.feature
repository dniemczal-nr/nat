#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2757_CheckCustomerStatuses" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8-2757_CheckCustomerStatuses

Feature: SNBV8-2757 - Verification of Customer Statuses in Administration tab

  Background:
    Given I open NetReveal Environment

  Scenario Outline: GUI validation of Customer Statuses table
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->Customer Statuses"
    And I click element by id: "EIM_Customer_Status_List_sort0"
    Then I see following values in table
      | VALUE                            | FIELD NAME                    | ROW NUMBER | SECTION NAME             |
      | 000                              | cell_EIM_Customer_Status_Code | 1          | EIM_Customer_Status_List |
      | Active                           | cell_EIM_Customer_Status_Desc | 1          | EIM_Customer_Status_List |
      | 001                              | cell_EIM_Customer_Status_Code | 2          | EIM_Customer_Status_List |
      | Customer whereabout unknown      | cell_EIM_Customer_Status_Desc | 2          | EIM_Customer_Status_List |
      | 002                              | cell_EIM_Customer_Status_Code | 3          | EIM_Customer_Status_List |
      | Customer is decesed              | cell_EIM_Customer_Status_Desc | 3          | EIM_Customer_Status_List |
      | 003                              | cell_EIM_Customer_Status_Code | 4          | EIM_Customer_Status_List |
      | Customer in the follow up dept.  | cell_EIM_Customer_Status_Desc | 4          | EIM_Customer_Status_List |
      | 004                              | cell_EIM_Customer_Status_Code | 5          | EIM_Customer_Status_List |
      | Customer is bad standing         | cell_EIM_Customer_Status_Desc | 5          | EIM_Customer_Status_List |
      | 008                              | cell_EIM_Customer_Status_Code | 6          | EIM_Customer_Status_List |
      | Customer is in BLIST             | cell_EIM_Customer_Status_Desc | 6          | EIM_Customer_Status_List |
      | 009                              | cell_EIM_Customer_Status_Code | 7          | EIM_Customer_Status_List |
      | Customer is in Black List        | cell_EIM_Customer_Status_Desc | 7          | EIM_Customer_Status_List |
      | 010                              | cell_EIM_Customer_Status_Code | 8          | EIM_Customer_Status_List |
      | Customer in BLIST and Black List | cell_EIM_Customer_Status_Desc | 8          | EIM_Customer_Status_List |
      | 099                              | cell_EIM_Customer_Status_Code | 9          | EIM_Customer_Status_List |
      | 099                              | cell_EIM_Customer_Status_Desc | 9          | EIM_Customer_Status_List |
      | 100                              | cell_EIM_Customer_Status_Code | 10         | EIM_Customer_Status_List |
      | Pending                          | cell_EIM_Customer_Status_Desc | 10         | EIM_Customer_Status_List |
      | 111                              | cell_EIM_Customer_Status_Code | 11         | EIM_Customer_Status_List |
      | Closed                           | cell_EIM_Customer_Status_Desc | 11         | EIM_Customer_Status_List |
      | 222                              | cell_EIM_Customer_Status_Code | 12         | EIM_Customer_Status_List |
      | Expired                          | cell_EIM_Customer_Status_Desc | 12         | EIM_Customer_Status_List |
      | 888                              | cell_EIM_Customer_Status_Code | 13         | EIM_Customer_Status_List |
      | AML - Unknown                    | cell_EIM_Customer_Status_Desc | 13         | EIM_Customer_Status_List |
      | 997                              | cell_EIM_Customer_Status_Code | 14         | EIM_Customer_Status_List |
      | 997                              | cell_EIM_Customer_Status_Desc | 14         | EIM_Customer_Status_List |
      | 998                              | cell_EIM_Customer_Status_Code | 15         | EIM_Customer_Status_List |
      | Related Customer                 | cell_EIM_Customer_Status_Desc | 15         | EIM_Customer_Status_List |
      | 999                              | cell_EIM_Customer_Status_Code | 16         | EIM_Customer_Status_List |
      | Merged                           | cell_EIM_Customer_Status_Desc | 16         | EIM_Customer_Status_List |
      | ACTIVE                           | cell_EIM_Customer_Status_Code | 17         | EIM_Customer_Status_List |
      | Active                           | cell_EIM_Customer_Status_Desc | 17         | EIM_Customer_Status_List |
      | APPROVED                         | cell_EIM_Customer_Status_Code | 18         | EIM_Customer_Status_List |
      | Approved                         | cell_EIM_Customer_Status_Desc | 18         | EIM_Customer_Status_List |
      | Active                           | cell_EIM_Customer_Status_Code | 19         | EIM_Customer_Status_List |
      | Active Customer                  | cell_EIM_Customer_Status_Desc | 19         | EIM_Customer_Status_List |
      | Closed                           | cell_EIM_Customer_Status_Code | 20         | EIM_Customer_Status_List |
      | Closed                           | cell_EIM_Customer_Status_Desc | 20         | EIM_Customer_Status_List |
    When I click button with label: "Go To Page 2"
    Then  I see following values in table
      | VALUE    | FIELD NAME                    | ROW NUMBER | SECTION NAME             |
      | Expired  | cell_EIM_Customer_Status_Code | 1          | EIM_Customer_Status_List |
      | Expired  | cell_EIM_Customer_Status_Desc | 1          | EIM_Customer_Status_List |
      | Merged   | cell_EIM_Customer_Status_Code | 2          | EIM_Customer_Status_List |
      | Merged   | cell_EIM_Customer_Status_Desc | 2          | EIM_Customer_Status_List |
      | Pending  | cell_EIM_Customer_Status_Code | 3          | EIM_Customer_Status_List |
      | Pending  | cell_EIM_Customer_Status_Desc | 3          | EIM_Customer_Status_List |
      | REJECTED | cell_EIM_Customer_Status_Code | 4          | EIM_Customer_Status_List |
      | Rejected | cell_EIM_Customer_Status_Desc | 4          | EIM_Customer_Status_List |
      | UNK      | cell_EIM_Customer_Status_Code | 5          | EIM_Customer_Status_List |
      | Unknown  | cell_EIM_Customer_Status_Desc | 5          | EIM_Customer_Status_List |

    Examples:
      | user  |
      | admin |