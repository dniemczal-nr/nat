#mvn clean verify -Dtags="@EBE000407-122" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-122
@BGL
@BGLN
@JIRA

Feature: EBE000407-122
  Description: Check AML reports options

  Background:
    Given I open NetReveal Environment

  Scenario: Check AML Reports options
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And At Report Builder Page I check are the following options available:
      | Channel | DataSource | Category               | Dimension | Series |
      | AML     | Alerts     | AML Alerts L1 active   |           |        |
      | AML     | Alerts     | AML Alerts L1 inactive |           |        |
      | AML     | Alerts     | AML Alerts L2 active   |           |        |
      | AML     | Alerts     | AML Alerts L2 inactive |           |        |
      | AML     | Alerts     | AML Alerts L3          |           |        |
      | AML     | Cases      | AML Cases L2 active    |           |        |
      | AML     | Cases      | AML Cases L3           |           |        |
    And I am on Main Menu
    And I am logging out