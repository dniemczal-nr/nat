#mvn clean verify -Dtags="@Batch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Batch
@NetReveal
@NetRevealSanity
@NoWLM
@P1
@ignore
Feature: NetReveal sanity tests - Batch Of Swift Messages Processing Via Gui

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When On "NORDEA_QA_BATCH/data/acquisition" I open file "endofday.txt" and save date in the file as "endDate"
    And On "NORDEA_QA_BATCH/data/acquisition/test_data" I copy "CUSTOMERS_somedate.txt" file
    And I change the name of file from "CUSTOMERS_somedate.txt" to "CUSTOMERS_endDate.txt"
    And I upload file to: "NORDEA_QA_BATCH/data/acquisition/waiting"
    And I wait for server to process Batch Job
    Then I check if file was moved from "waiting" to "done" folder
    When I open menu item: "Group Work->All Alerts"
    And I choose "current date" in "Core Attributes"
    And I choose "Batch" as "Alert Source" in "Supplementary Attributes"
    And I click element by id: "Search Button ID"
    And Click on an alert hyperlink in "Matching Alerts" section
    Then The alert appeared

