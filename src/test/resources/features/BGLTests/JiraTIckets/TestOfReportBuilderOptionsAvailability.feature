#mvn clean verify -Dtags="@TestOfReportBuilderOptionsAvailability" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@TestOfReportBuilderOptionsAvailability
@BGL
@ignore
  #ignore - there were changes to the module and this test is no longer valid

Feature: Check of Report Builder options availability
  Description: Check the options for Category, Dimension and Series in Report Builder
  EBE000407-122
  EBE000407-126
  EBE000407-138
  EBE000407-139

  Background:
    Given I open NetReveal Environment

  @EBE000407-122
  Scenario: EBE000407-122
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I check are the following options available at Report Builder Page:
      | Channel | DataSource | Category               | Dimension | Metric | Series |
      | AML     | Alerts     | AML Alerts L1 active   |           |        |        |
      | AML     | Alerts     | AML Alerts L1 inactive |           |        |        |
      | AML     | Alerts     | AML Alerts L2 active   |           |        |        |
      | AML     | Alerts     | AML Alerts L2 inactive |           |        |        |
      | AML     | Alerts     | AML Alerts L3          |           |        |        |
      | AML     | Cases      | AML Cases L2 active    |           |        |        |
      | AML     | Cases      | AML Cases L3           |           |        |        |
    And I am on Main Menu
    And I am logging out

  @EBE000407-126
  Scenario: EBE000407-126
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I check are the following options available at Report Builder Page:
      | Channel | DataSource | Category | Dimension        | Metric | Series         |
      | AML     | Alerts     |          | Alert Age        |        |                |
      | AML     | Alerts     |          | Alert Date       |        |                |
      | AML     | Alerts     |          | Alert Priority   |        |                |
      | AML     | Alerts     |          | Alert Source     |        |                |
      | AML     | Alerts     |          | Alert Status     |        |                |
      | AML     | Alerts     |          | Assigned By      |        |                |
      | AML     | Alerts     |          | Assigned To      |        |                |
      | AML     | Alerts     |          | Branch           |        |                |
      | AML     | Alerts     |          | Category         |        |                |
      | AML     | Alerts     |          | Complex          |        |                |
      | AML     | Alerts     |          | Created By       |        |                |
      | AML     | Alerts     |          | KYC Segment      |        |                |
      | AML     | Alerts     |          | Orgunit          |        |                |
      | AML     | Alerts     |          | Original Score   |        |                |
      | AML     | Alerts     |          | Risk Level       |        |                |
      | AML     | Alerts     |          | Status Timestamp |        |                |
      | AML     | Alerts     |          | Sub-type         |        |                |
      | AML     | Alerts     |          | Subsegment       |        |                |
      | AML     | Alerts     |          | TF               |        |                |
      | AML     | Alerts     |          | Time             |        |                |
      | AML     | Alerts     |          | Fiscal Flag      |        |                |
      | AML     | Alerts     |          | Market           |        |                |
      | AML     | Alerts     |          | Business line    |        |                |
      | AML     | Alerts     |          | Not TF           |        |                |
      | AML     | Alerts     |          | Not complex      |        |                |
      | AML     | Alerts     |          |                  |        | Alert Age      |
      | AML     | Alerts     |          |                  |        | Alert Priority |
      | AML     | Alerts     |          |                  |        | Alert Source   |
      | AML     | Alerts     |          |                  |        | Alert Status   |
      | AML     | Alerts     |          |                  |        | Assigned By    |
      | AML     | Alerts     |          |                  |        | Assigned To    |
      | AML     | Alerts     |          |                  |        | Branch         |
      | AML     | Alerts     |          |                  |        | Category       |
      | AML     | Alerts     |          |                  |        | Complex        |
      | AML     | Alerts     |          |                  |        | Created By     |
      | AML     | Alerts     |          |                  |        | KYC Segment    |
      | AML     | Alerts     |          |                  |        | Orgunit        |
      | AML     | Alerts     |          |                  |        | Original Score |
      | AML     | Alerts     |          |                  |        | Risk Level     |
      | AML     | Alerts     |          |                  |        | Sub-type       |
      | AML     | Alerts     |          |                  |        | Subsegment     |
      | AML     | Alerts     |          |                  |        | TF             |
      | AML     | Alerts     |          |                  |        | Fiscal Flag    |
      | AML     | Alerts     |          |                  |        | Market         |
      | AML     | Alerts     |          |                  |        | Business line  |
      | AML     | Alerts     |          |                  |        | Not TF         |
      | AML     | Alerts     |          |                  |        | Not Complex    |
      | AML     | Cases      |          | Assigned By      |        |                |
      | AML     | Cases      |          | Assigned To      |        |                |
      | AML     | Cases      |          | Branch           |        |                |
      | AML     | Cases      |          | Case Age         |        |                |
      | AML     | Cases      |          | Case Priority    |        |                |
      | AML     | Cases      |          | Case Risk        |        |                |
      | AML     | Cases      |          | Case Status      |        |                |
      | AML     | Cases      |          | Closed Date      |        |                |
      | AML     | Cases      |          | Complex Flag     |        |                |
      | AML     | Cases      |          | Created By       |        |                |
      | AML     | Cases      |          | Creation Date    |        |                |
      | AML     | Cases      |          | Org Unit         |        |                |
      | AML     | Cases      |          | Risk Level       |        |                |
      | AML     | Cases      |          | Sub Type         |        |                |
      | AML     | Cases      |          | TF               |        |                |
      | AML     | Cases      |          | Time             |        |                |
      | AML     | Cases      |          | Fiscal Flag      |        |                |
      | AML     | Cases      |          | Category         |        |                |
      | AML     | Cases      |          | Market           |        |                |
      | AML     | Cases      |          | Business line    |        |                |
      | AML     | Cases      |          | Not TF           |        |                |
      | AML     | Cases      |          | Not Complex      |        |                |
      | AML     | Cases      |          | KYC Segment      |        |                |
      | AML     | Cases      |          |                  |        | Assigned By    |
      | AML     | Cases      |          |                  |        | Assigned To    |
      | AML     | Cases      |          |                  |        | Branch         |
      | AML     | Cases      |          |                  |        | Case Age       |
      | AML     | Cases      |          |                  |        | Case Priority  |
      | AML     | Cases      |          |                  |        | Case Risk      |
      | AML     | Cases      |          |                  |        | Case Status    |
      | AML     | Cases      |          |                  |        | Closed Date    |
      | AML     | Cases      |          |                  |        | Complex Flag   |
      | AML     | Cases      |          |                  |        | Created By     |
      | AML     | Cases      |          |                  |        | Creation Date  |
      | AML     | Cases      |          |                  |        | Org Unit       |
      | AML     | Cases      |          |                  |        | Risk Level     |
      | AML     | Cases      |          |                  |        | Sub Type       |
      | AML     | Cases      |          |                  |        | TF Flag        |
      | AML     | Cases      |          |                  |        | Fiscal Flag    |
      | AML     | Cases      |          |                  |        | Category       |
      | AML     | Cases      |          |                  |        | Market         |
      | AML     | Cases      |          |                  |        | Business line  |
      | AML     | Cases      |          |                  |        | Not TF         |
      | AML     | Cases      |          |                  |        | Not Complex    |
      | AML     | Cases      |          |                  |        | KYC Segment    |
      | AML     | Cases      |          |                  |        | subsegment     |
    And I am on Main Menu
    And I am logging out

  @EBE000407-138
  Scenario: EBE000407-138
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I check are the following options available at Report Builder Page:
      | Channel                 | DataSource    | Category | Dimension     | Metric        | Series        |
      | AML - Detection Reports | AML Detection |          | Branch        | Branch        | Branch        |
      | AML - Detection Reports | AML Detection |          | Market        | Market        | Market        |
      | AML - Detection Reports | AML Detection |          | Business Line | Business Line | Business Line |
      | AML - Detection Reports | AML Detection |          | Org Unit      | Org Unit      | Org Unit      |
      | AML - Detection Reports | AML Detection |          | KYC Segment   | KYC Segment   | KYC Segment   |
      | AML - Detection Reports | AML Detection |          | Risk Level    | Risk Level    | Risk Level    |
      | AML - Detection Reports | AML Detection |          | Subsegment    | Subsegment    | Subsegment    |
      | AML - Detection Reports | AML Detection |          | Sub-Type      | Sub-Type      | Sub-Type      |
    And I am on Main Menu
    And I am logging out

  @EBE000407-139
  Scenario: EBE000407-139
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I check are the following options available at Report Builder Page:
      | Channel                 | DataSource    | Category        | Dimension | Metric | Series |
      | AML - Detection Reports | AML Detection | Group           |           |        |        |
      | AML - Detection Reports | AML Detection | BGL             |           |        |        |
      | AML - Detection Reports | AML Detection | Commercial      |           |        |        |
      | AML - Detection Reports | AML Detection | Merchant        |           |        |        |
      | AML - Detection Reports | AML Detection | Private Banking |           |        |        |
      | AML - Detection Reports | AML Detection | Retail Banking  |           |        |        |
      | AML - Detection Reports | AML Detection | Employees       |           |        |        |
      | AML - Detection Reports | AML Detection | All Segments    |           |        |        |
      | AML - Detection Reports | AML Detection | False Positive  |           |        |        |
      | AML - Detection Reports | AML Detection | True Positive   |           |        |        |
      | AML - Detection Reports | AML Detection | Unknown         |           |        |        |
      | AML - Detection Reports | AML Detection | All AML Alerts  |           |        |        |
    And I am on Main Menu
    And I am logging out

