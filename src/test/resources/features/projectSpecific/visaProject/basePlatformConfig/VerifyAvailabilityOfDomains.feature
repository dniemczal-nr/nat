#mvn clean verify -Dtags="@WFA_SINGLE" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
#@BP @Positive_Scenario @JIRA-VSAML-506 @Visa_Regression
  
Feature: Verify availability of custom Domains

  Background:
    Given I open NetReveal Environment

  Scenario: Validate the availability of "AML" Domains
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field         | value |
      | Type/Sub-Type | AML   |
    Then I should see only alerts of type "AML" domain on All Alerts Page

  Scenario: Validate the availability of "CDD" Domains
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field         | value |
      | Type/Sub-Type | CDD   |
    Then I should see only alerts of type "CDD" domain on All Alerts Page

  @BP @Positive_Scenario @JIRA-VSAML-506 @Visa_Regression
  Scenario: Validate the availability of "WLM" Domains
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field         | value |
      | Type/Sub-Type | WLM   |
    Then I should see only alerts of type "WLM" domain on All Alerts Page

  @BP @Positive_Scenario @JIRA-VSAML-506 @Visa_Regression
  Scenario: Validate the availability of "Fraud" Domains
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field         | value |
      | Type/Sub-Type | Fraud |
    Then I should see only alerts of type "Fraud" domain on All Alerts Page
