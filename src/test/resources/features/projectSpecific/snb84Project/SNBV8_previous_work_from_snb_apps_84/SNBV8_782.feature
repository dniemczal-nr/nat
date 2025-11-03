#mvn clean verify -Dcucumber.filter.tags="@SNBV8_782" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_782
@MStag
Feature: SNBV8-782 - All of WLM Lists selected customer will have alerting subject records in Alerting Subject

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"
    And I see column: "<string>" in section: "<string>"

    Examples:
      | user  | message            |
      | admin | SNBV8-782_CUST.txt |

  Scenario Outline: All of WLM Lists selected customer will have alerting subject records in Alerting Subject
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I wait here for: "5" seconds
    And I click element with label: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "<SubjectCIF>" to text field with Id: "EIM_AlertingSubjects_interactiveListTable_EIM_AlertingSubjects_ID_filterCell_0"
    And I wait here for: "2" seconds
    Then I see value: "<customerName>" in field: " SUBJECT_NAME"

    Examples:
      | users | customerName  | SubjectCIF     |
      | admin | Sergei SHOIGU | AS_CUST_ID_001 |