#mvn clean verify -Dtags="@AXAGC-34" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@messagecomparison" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@FistfulOfCommits
@TESTAUTOAI-334
@AXAGC-34

Feature: Tests alert comparison feature

  Background:
    Given I open NetReveal Environment

  @AXAGC-34-comparing_alerts_other_than_WLM-negative
  Scenario: Trying to compare other alerts than WLM
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value           |
      | Date From     | 01/10/2009      |
      | Type/Sub-Type | AML - Insurance |
    And I select check box for first "2" alerts in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert I receive following warning message on All Alerts page:
      | AXAWRN0001 - You must select 2 WLM Alerts to run a comparison |
    When I am on Main Menu
    And I am logging out

  @AXAGC-34-comparing_WLM_alerts_without_selection-negative
  Scenario: Trying to compare WLM alerts without selecting any alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I click Compare button on All Alerts page
    Then I assert I receive following warning message on All Alerts page:
      | CFG-10033 - No items are selected. |
    When I am on Main Menu
    And I am logging out

  @AXAGC-34-comparing_one_WLM_alert-negative
  Scenario: Trying to compare WLM alerts selecting only one alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I select check box for first "1" alerts in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert I receive following warning message on All Alerts page:
      | AXAWRN0001 - You must select 2 WLM Alerts to run a comparison |
    Then I am on Main Menu
    And I am logging out

  @AXAGC-34_comparing_more_than_two_WLM_alerts-negative
  Scenario: Comparing WLM alerts selecting more than two alerts
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I select check box for first "3" alerts in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert I receive following warning message on All Alerts page:
      | AXAWRN0001 - You must select 2 WLM Alerts to run a comparison |
    When I am on Main Menu
    And I am logging out

  @AXAGC-34_comparing_two_WLM_alerts
  Scenario: Comparing WLM alerts selecting two alerts
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I select check box for first "2" alerts in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert that the screen ID of the page contains: "AXA_GC_Alert_Comparison"
    And I assert that below sections are duplicated on Alerts Comparison page:
      | All Alert Details    |
      | All Details Customer |
      | Customer Alert Data  |
      | Correspondences      |
      | Watch List           |
    And I assert that All Alert Details sections are containing following fields on Alerts Comparison page:
      | Alert Identifier:  |
      | Creation Date:     |
      | Original Score:    |
      | Scenario:          |
      | Priority:          |
      | Case ID:           |
      | Case Name:         |
      | Group:             |
      | Employee:          |
      | Status:            |
      | Modification Date: |
      | Assigned To:       |
      | Source of Alert:   |
      | Customer:          |
      | Customer Segment:  |
      | Org.Unit:          |
      | Correspondence:    |
    And I assert that All Details Customer sections are containing following fields on Alerts Comparison page:
      | Customer ID:                  |
      | Name:                         |
      | Suffix:                       |
      | First Name:                   |
      | Sort Code:                    |
      | Nationality:                  |
      | Country/Place of Birth:       |
      | Country of Residence:         |
      | Residence in Foreign Country: |
      | Tax Number:                   |
      | Occupation:                   |
      | Organization Unit:            |
      | Segment:                      |
      | Incorporation Date:           |
      | Employee:                     |
      | Acquisition Date:             |
      | Customer#:                    |
      | Branch Name:                  |
      | Address:                      |
      | Last Name:                    |
      | Date of Birth:                |
      | Gender:                       |
      | Special attention Requested:  |
      | Customer Status:              |
      | Employer:                     |
      | Monitored:                    |
      | Exempted:                     |
      | Pep Flag:                     |
      | Blacklisted:                  |
      | Cancelled Date:               |
    And I assert that Customer Alert Data sections are containing following fields on Alerts Comparison page:
      | Name:           |
      | City:           |
      | Country:        |
      | Date of Birth:  |
      | Type Code:      |
      | Role:           |
      | Party Type:     |
      | Address:        |
      | Country Code:   |
      | Place of Birth: |
      | Source:         |
      | Org.Unit:       |
    And I assert that Watch List sections are containing following fields on Alerts Comparison page:
      | UID:                    |
      | Last Name:              |
      | First Name:             |
      | Aliases:                |
      | Alternative Spelling:   |
      | Category:               |
      | Title:                  |
      | Sub Category:           |
      | Position:               |
      | Age:                    |
      | Dob:                    |
      | Dobs:                   |
      | Place of Birth:         |
      | Deceased:               |
      | Passports:              |
      | SSN:                    |
      | Identification numbers: |
      | Locations:              |
      | Countries:              |
      | Citizenship:            |
      | E/I:                    |
      | Further Information:    |
      | Keywords:               |
      | Linked To:              |
      | Companies:              |
      | External Sources:       |
      | Entered:                |
      | Updated:                |
      | Editor:                 |
      | Age Date(As of Date):   |
    And I assert that there are text areas next to Further Information fields on Alerts Comparison page
    And I assert that there is section Alert Comparison Summary on Alerts Comparison page
    When I am on Main Menu
    And I am logging out

  @AXAGC-34_comparing_two_WLM_alerts_with_saved_alert_ids
  Scenario: Comparing WLM alerts selecting two alerts and checking correctness of section
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I select check box for first "2" alerts in Matching Alerts section on All Alerts page
    And I save alert identifier values for first "2" alerts in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert that Alert Comparison Summary table contains saved alert id on Alerts Comparison page
    When I am on Main Menu
    And I am logging out
