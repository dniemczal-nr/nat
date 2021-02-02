#mvn clean verify -Dtags="@AXAGC-809" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-809" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@AXAGC-1550

Feature: Checks if new CDD Risk tab is displayed in Customer Detail screens

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu

  Scenario: For customer check if new CDD Risk tab is present
    When I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the screen ID of the page contains: "Customer_Search"
    And I am providing and submitting a search criteria on Customers:
      | field       | value |
      | Customer ID | %1%   |
    And I click on first not locked account id link on Customers
    Then I assert that the screen ID of the page contains: "INS__PersonalCustomerSummary"
    And I assert that following tabs are present on Customer Full Details Page:
      | CDD Risk |
    And I log out