#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2758_CheckCustomerTypes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8-2758_CheckCustomerTypes

Feature: SNBV8-2758 - Verification of Customer Types in Administration tab

  Background:
    Given I open NetReveal Environment

  Scenario Outline: GUI validation of Customer Types table
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->Customer Types"
    And I click element by id: "EIM_Customer_Type_List_sort0"
    Then I see following values in table
      | VALUE          | FIELD NAME                  | ROW NUMBER | SECTION NAME           |
      | BNK            | cell_EIM_Customer_Type_Code | 1          | EIM_Customer_Type_List |
      | Bank           | cell_EIM_Customer_Type_Desc | 1          | EIM_Customer_Type_List |
      | BUS            | cell_EIM_Customer_Type_Code | 2          | EIM_Customer_Type_List |
      | Business       | cell_EIM_Customer_Type_Desc | 2          | EIM_Customer_Type_List |
      | C              | cell_EIM_Customer_Type_Code | 3          | EIM_Customer_Type_List |
      | Corporate      | cell_EIM_Customer_Type_Desc | 3          | EIM_Customer_Type_List |
      | IND            | cell_EIM_Customer_Type_Code | 4          | EIM_Customer_Type_List |
      | Individual     | cell_EIM_Customer_Type_Desc | 4          | EIM_Customer_Type_List |
      | P              | cell_EIM_Customer_Type_Code | 5          | EIM_Customer_Type_List |
      | Personal       | cell_EIM_Customer_Type_Desc | 5          | EIM_Customer_Type_List |
      | SMB            | cell_EIM_Customer_Type_Code | 6          | EIM_Customer_Type_List |
      | Small Business | cell_EIM_Customer_Type_Desc | 6          | EIM_Customer_Type_List |
      | UNK            | cell_EIM_Customer_Type_Code | 7          | EIM_Customer_Type_List |
      | Unknown        | cell_EIM_Customer_Type_Desc | 7          | EIM_Customer_Type_List |

    Examples:
      | user  |
      | admin |