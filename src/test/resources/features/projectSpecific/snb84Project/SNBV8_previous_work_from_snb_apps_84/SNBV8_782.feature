#mvn clean verify -Dcucumber.filter.tags="@SNBV8_782" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_782

Feature: SNBV8-782 - All of WLM Lists selected customer will have alerting subject records in Alerting Subject

  Scenario Outline: All of WLM Lists selected customer will have alerting subject records in Alerting Subject
    Given I open NetReveal Environment
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I wait here for: "2" seconds
    And I click element by id: "ToolTables_EIM_AlertingSubjects_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertingSubjects_interactiveListTable_4"
    And I enter value: "<SubjectCIF>" to text field with Id: "EIM_AlertingSubjects_interactiveListTable_EIM_AlertingSubjects_ID_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "<customerName>" in field: " SUBJECT_NAME"

    Examples:
      | users | customerName     | SubjectCIF          |
      | admin | Shantilal SURANA  | AUTO-DRHSWHN-519776 |
      | admin | Sanctqa Persalert | CUSTQA-SNBV8-521002 |
      #| admin | Marc Stevens     | AUTO-AMCJINR-700552 |
      #| admin | Lucy Hill        | AUTO-AQSGPOD-245592 |
      #| admin | Marie Jones-Bull | AUTO-LKGQDGS-935353 |
