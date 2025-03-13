#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev93 -Dcucumber.filter.tags=@SSSMP1VUIO-208
@snb_apps_93
@SSSMP1VUIO-208
@snb_apps_93_1.3.0

Feature: SSSMP1VUIO-208-Verify Functionality Of Additional Fields And Buttons on Query Team Alerts Screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if follow-up and priority fields function in search for alerts
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    #Verify contents of Follow-up and Priority
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME  |
      | Yes   | SNB_FOLLOW_UP_FLAG   |
      | No    | SNB_FOLLOW_UP_FLAG   |
      | Yes   | SNB_PRIORITY_FLAG    |
      | No    | SNB_PRIORITY_FLAG    |
    #Verify no errors when searching for alerts with Follow-up and Priority filled
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Follow-up       | No         |
      | Priority        | No        |
    And I assert that no Validation Error message is visible on All Alerts Page
    And I wait here for: "3" seconds

    Examples:

      | users |
      | admin |

  Scenario Outline: Verify if buttons in Matching Results section function correctly
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Follow-up       | No         |
      | Priority        | No         |
    #Check Add Note
    And I select first not locked Alert checkbox on All Alerts Page
    And I add a note on Alert Details Page
    #Check Notify
    And I select first not locked Alert checkbox on All Alerts Page
    And I send Notification to "%System%" on Alert Details Page
    #Check Send Email
    And I select first not locked Alert checkbox on All Alerts Page
    And I send Email to "test@mail.ai" on All Alerts Page
    #Export Results to CSV
    And I click button with label: "SNB_WLM_Query_AlertsSearchResultsSNB_WLM_QAlertsSearchResultsExpToExcel4"
    And I wait here for: "20" seconds
    And I assert that no Validation Error message is visible on All Alerts Page
    

    Examples:

      | users |
      | admin |