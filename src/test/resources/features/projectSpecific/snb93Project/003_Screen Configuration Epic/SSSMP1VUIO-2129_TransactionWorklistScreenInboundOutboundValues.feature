#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2129 -Dheadless=false


@snb_apps_93
@SSSMP1VUIO-2129
@snb_apps_93_2.04.0
@snb_apps_93_004

Feature: SSSMP1VUIO-2129-Verify I/O field if is presenting correct calculated value

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify I/O field if is presenting correct calculated value
    When I send unique messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <svnFile> |

    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I see page with title: "Transaction Worklist"
    And I apply the following search criteria on Transaction Worklist Page:
      | field           | value               |
      | Date From       | 01/05/2009          |
    And I wait for end of the processing
    And I click on link with text: "All Transactions"
    And I add the "Message Id" column to the result section on Transaction Worklist if not visible
    And I apply the following filters on Transaction Worklist Page:
    | field               | value                |
    | Message Id          | remembered           |
#    And I wait here for: "2" seconds
    And I see value: "<ExpectedValue>" in column: "I/O" in row: "1" in section name: "All Transactions" on Transaction Worklist Page


    Examples:
      | svnFile             | ExpectedValue |
      | 2129_SWIFTMX_T0.xml |               |
      | 2129_SWIFTMX_T1.xml | I             |
      | 2129_SWIFTMX_T2.xml | I             |
      | 2129_SWIFTMX_T3.xml | I             |
      | 2129_SWIFTMX_T4.xml | O             |
      | 2129_SWIFTMX_T5.xml | O             |
      | 2129_SWIFTMX_T6.xml | O             |
      | 2129_SWIFTMX_T7.xml |               |
      | 2129_SARIEMX_T0.xml |               |
      | 2129_SARIEMX_T1.xml | I             |
      | 2129_SARIEMX_T2.xml | I             |
      | 2129_SARIEMX_T3.xml | I             |
      | 2129_SARIEMX_T4.xml | O             |
      | 2129_SARIEMX_T5.xml | O             |
      | 2129_SARIEMX_T6.xml | O             |
      | 2129_SARIEMX_T7.xml |               |
