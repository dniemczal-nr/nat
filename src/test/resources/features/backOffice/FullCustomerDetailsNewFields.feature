#mvn clean verify -Dtags="@AXAGC-809" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-809" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-409
@AXAGC-809
@GoldenCode
@NoTimeToFail

Feature: Checks if new fields are displayed and tabs connected to transactions are hidden for CustomerFullDetails screens

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  Scenario Outline: For "<Customer Type>" customer check if new fields are displayed and tabs related to transactions are hidden
    When I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the screen ID of the page contains: "Customer_Search"
    When I select "<Customer Type>" customer from Customer Type dropdown on Customers Page
    And I am providing and submitting a search criteria on Customers:
      | field       | value |
      | Customer ID | %1%   |
    And I click on first not locked account id link on Customers
    Then I assert that the screen ID of the page contains: "<Screen ID>"
    When I click view full details on Customers Summary Page
    Then I assert that the screen ID of the page contains: "<Screen ID2>"
    And I assert that Full Customer Record section contains following fields on Corporate Customer Full Details Page:
      | Country of HQ            |
      | Country of Operations    |
      | Country of Tax Residence |
    And I assert that following tabs are not present on Customer Full Details Page:
      | Transactions    |
      | CB Transactions |
    And I log out

    Examples:
      | Customer Type | Screen ID                     | Screen ID2                        |
      | Corporate     | INS__CorporateCustomerSummary | INS__CorporateCustomerFullDetails |
      | Personal      | INS__PersonalCustomerSummary  | INS__PersonalCustomerFullDetails  |