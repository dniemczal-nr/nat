#mvn clean verify -Dtags="@117" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@117" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64

@EBE000320-2562
@ignore
@NetReveal
@Functional
@P3
@117
@EBE000320-2674

Feature: Checking access to free text search for admin roles

  Background:
    Given I open NetReveal Environment

  @117-1
  Scenario Outline: Verify searching for Customer via free text search
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the customer: "CLARA RAMBO" exists
    When I search for "<name>" using free text search
    Then I assert that "<name>" as "<type>" is present on Free Text Search screen
    And I assert that I am able to open and close the show more section of the free text search
    And I am on Main Menu
    And I log out

    @EBE000320-2562
    Examples:
      | user                                  | name        | type     |
#      | qa_admin_at                           | CLARA RAMBO | Customer |
      | qa_administrator_nordea_group_level   | CLARA RAMBO | Customer |
      | qa_local_administrator_nordea_bank_cn | CLARA RAMBO | Customer |
      | qa_local_administrator_nordea_bank_gb | CLARA RAMBO | Customer |
      | qa_local_administrator_nordea_bank_dk | CLARA RAMBO | Customer |
      | qa_local_administrator_nordea_bank_fi | CLARA RAMBO | Customer |
      | qa_local_administrator_nordea_bank_se | CLARA RAMBO | Customer |
      | qa_local_administrator_nordea_bank_no | CLARA RAMBO | Customer |
      | qa_facp_admin_and_support             | CLARA RAMBO | Customer |
      | qa_facp_applications_support          | CLARA RAMBO | Customer |

  @117-2
  Scenario Outline: Verify searching for Account via free text search
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    Then I assert that the account: "JESSICAA BARAJAS-1-20010511" exists
    When I search for "<name>" using free text search
    Then I assert that "<name>" as "<type>" is present on Free Text Search screen
    And I assert that I am able to open and close the show more section of the free text search
    And I am on Main Menu
    And I log out

    @Regression
    Examples:
      | user        | name                        | type    |
      | qa_admin_at | JESSICAA BARAJAS-1-20010511 | Account |