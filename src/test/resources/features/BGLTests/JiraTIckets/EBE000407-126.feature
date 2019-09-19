#mvn clean verify -Dtags="@EBE000407-126" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-126
@BGL
@BGLN
@JIRA


Feature: EBE000407-126
  Description: Check AML reports options

  Background:
    Given I open NetReveal Environment

  Scenario: Check AML Reports options
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And At Report Builder Page I check are the following options available:
      | Channel | DataSource | Category | Dimension        | Series         |
      | AML     | Alerts     |          | Alert Age        |                |
      | AML     | Alerts     |          | Alert Date       |                |
      | AML     | Alerts     |          | Alert Priority   |                |
      | AML     | Alerts     |          | Alert Source     |                |
      | AML     | Alerts     |          | Alert Status     |                |
      | AML     | Alerts     |          | Assigned By      |                |
      | AML     | Alerts     |          | Assigned To      |                |
      | AML     | Alerts     |          | Branch           |                |
      | AML     | Alerts     |          | Category         |                |
      | AML     | Alerts     |          | Complex          |                |
      | AML     | Alerts     |          | Created By       |                |
      | AML     | Alerts     |          | KYC Segment      |                |
      | AML     | Alerts     |          | Orgunit          |                |
      | AML     | Alerts     |          | Original Score   |                |
      | AML     | Alerts     |          | Risk Level       |                |
      | AML     | Alerts     |          | Status Timestamp |                |
      | AML     | Alerts     |          | Sub-type         |                |
      | AML     | Alerts     |          | Subsegment       |                |
      | AML     | Alerts     |          | TF               |                |
      | AML     | Alerts     |          | Time             |                |
#missing dimensions
      | AML     | Alerts     |          | Fiscal Flag      |                |
      | AML     | Alerts     |          | Market           |                |
      | AML     | Alerts     |          | Business line    |                |
      | AML     | Alerts     |          | Not TF           |                |
      | AML     | Alerts     |          | Not complex      |                |

      | AML     | Alerts     |          |                  | Alert Age      |
      | AML     | Alerts     |          |                  | Alert Priority |
      | AML     | Alerts     |          |                  | Alert Source   |
      | AML     | Alerts     |          |                  | Alert Status   |
      | AML     | Alerts     |          |                  | Assigned By    |
      | AML     | Alerts     |          |                  | Assigned To    |
      | AML     | Alerts     |          |                  | Branch         |
      | AML     | Alerts     |          |                  | Category       |
      | AML     | Alerts     |          |                  | Complex        |
      | AML     | Alerts     |          |                  | Created By     |
      | AML     | Alerts     |          |                  | KYC Segment    |
      | AML     | Alerts     |          |                  | Orgunit        |
      | AML     | Alerts     |          |                  | Original Score |
      | AML     | Alerts     |          |                  | Risk Level     |
      | AML     | Alerts     |          |                  | Sub-type       |
      | AML     | Alerts     |          |                  | Subsegment     |
      | AML     | Alerts     |          |                  | TF             |
#missing series
      | AML     | Alerts     |          |                  | Fiscal Flag    |
      | AML     | Alerts     |          |                  | Market         |
      | AML     | Alerts     |          |                  | Business line  |
      | AML     | Alerts     |          |                  | Not TF         |
      | AML     | Alerts     |          |                  | Not Complex    |

      | AML     | Cases      |          | Assigned By      |                |
      | AML     | Cases      |          | Assigned To      |                |
      | AML     | Cases      |          | Branch           |                |
      | AML     | Cases      |          | Case Age         |                |
      | AML     | Cases      |          | Case Priority    |                |
      | AML     | Cases      |          | Case Risk        |                |
      | AML     | Cases      |          | Case Status      |                |
      | AML     | Cases      |          | Closed Date      |                |
      #| AML     | Cases      |         | Complex          |               |
      | AML     | Cases      |          | Complex Flag     |                |
      | AML     | Cases      |          | Created By       |                |
      | AML     | Cases      |          | Creation Date    |                |
      | AML     | Cases      |          | Org Unit         |                |
      | AML     | Cases      |          | Risk Level       |                |
      | AML     | Cases      |          | Sub Type         |                |
      #| AML     | Cases      |         | TF Flag          |               |
      | AML     | Cases      |          | TF               |                |
      | AML     | Cases      |          | Time             |                |
#missing dimensions
      | AML     | Cases      |          | Fiscal Flag      |                |
      | AML     | Cases      |          | Category         |                |
      | AML     | Cases      |          | Market           |                |
      | AML     | Cases      |          | Business line    |                |
      | AML     | Cases      |          | Not TF           |                |
      | AML     | Cases      |          | Not Complex      |                |
      | AML     | Cases      |          | KYC segment      |                |

      | AML     | Cases      |          |                  | Assigned By    |
      | AML     | Cases      |          |                  | Assigned To    |
      | AML     | Cases      |          |                  | Branch         |
      | AML     | Cases      |          |                  | Case Age       |
      | AML     | Cases      |          |                  | Case Priority  |
      | AML     | Cases      |          |                  | Case Risk      |
      | AML     | Cases      |          |                  | Case Status    |
      | AML     | Cases      |          |                  | Closed Date    |
      #| AML     | Cases      |         |                 | Complex        |
      | AML     | Cases      |          |                  | Complex Flag   |
      | AML     | Cases      |          |                  | Created By     |
      | AML     | Cases      |          |                  | Creation Date  |
      | AML     | Cases      |          |                  | Org Unit       |
      | AML     | Cases      |          |                  | Risk Level     |
      | AML     | Cases      |          |                  | Sub Type       |
      #| AML     | Cases      |         |                 | TF             |
      | AML     | Cases      |          |                  | TF Flag        |
#missing series
      | AML     | Cases      |          |                  | Fiscal Flag    |
      | AML     | Cases      |          |                  | Category       |
      | AML     | Cases      |          |                  | Market         |
      | AML     | Cases      |          |                  | Business line  |
      | AML     | Cases      |          |                  | Not TF         |
      | AML     | Cases      |          |                  | Not Complex    |
      | AML     | Cases      |          |                  | KYC segment    |
      | AML     | Cases      |          |                  | subsegment     |
    And I am on Main Menu
    And I am logging out