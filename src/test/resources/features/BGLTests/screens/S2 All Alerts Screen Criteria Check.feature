#mvn clean verify -Dtags="@S2AllAlertsScreenCriteriaCheck" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@S2AllAlertsScreenCriteriaCheck
@BGL
@SCREENS
@todo
  #todo: wkow - zagwarantować istnienie alertu dla testu

Feature: S2 Check criteria on All Alerts Screen

  Background:
    Given I open NetReveal Environment

  @AllAlertsKYCSegment
  Scenario: Check KYC Segment criteria and perform search on the criteria
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field       | value                            |
      | KYC Segment | PEP - Politically Exposed Person |
    Then I am on "all alerts" page and I assert that matching alerts properties are correct:
      | KYC Segment | PEP |
    And I am on Main Menu
    And I am logging out

  @AllAlertsBusinessLine
  Scenario: Check Business Line criteria and perform search on the criteria
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I find in database Business Line list and I assert that list is not empty
    Then I am on "all alerts" page and I assert that "business Line" dropdown contains only options from database table
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Business Line |       |
    Then I am on "all alerts" page and I assert that matching alerts properties are correct:
      | Business Line |  |
    And I am on Main Menu
    And I am logging out

  @AllAlertsBusinessGroup
  Scenario: Check Business Group is not visible
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I am on "all alerts" page and I assert that "business group" field is not visible
    And I am on Main Menu
    And I am logging out

  @AllAlertsQ24
  Scenario: Check Business Group is not visible
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I am on "all alerts" page and I assert that "q24" field is not visible
    And I am on Main Menu
    And I am logging out

  @AllAlertsRapatFlag
  Scenario: Check Business Group is not visible
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I am on "all alerts" page and I assert that "rapat flag" field is not visible
    And I am on Main Menu
    And I am logging out

  @AllAlertsSubCategory
  Scenario: Check Business Group is not visible
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I am on "all alerts" page and I assert that "sub-category" field is not visible
    And I am on Main Menu
    And I am logging out

  @AllAlertsFiscalFlag
  Scenario: Check KYC Segment criteria and perform search on the criteria
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I am on "all alerts" page and I assert that "fiscal flag" dropdown contains only options:
      | Yes   |
      | Empty |
      |       |
    And I am providing and submitting a search criteria on All Alerts:
      | field       | value |
      | fiscal flag | Yes   |
    Then I am on "all alerts" page and I assert that matching alerts properties are correct:
      | fiscal flag | Yes |
    When I am providing and submitting a search criteria on All Alerts:
      | field       | value |
      | fiscal flag | Empty |
    Then I am on "all alerts" page and I assert that matching alerts properties are correct:
      | fiscal flag |  |
    And I am on Main Menu
    And I am logging out

  @AllAlertsBranch
  Scenario: Check KYC Segment criteria and perform search on the criteria
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I find in database Branch list and I assert that list is not empty
    And I am on "all alerts" page and I assert that "branch" dropdown contains only options from database table
    When I am providing and submitting a search criteria on All Alerts:
      | field  | value              |
      | branch | 000010 BRANCH 0010 |
    Then I am on "all alerts" page and I assert that matching alerts properties are correct:
      | branch | BRANCH 0010 |
    And I am on Main Menu
    And I am logging out

  @AllAlertsMarket
  Scenario: Check KYC Segment criteria and perform search on the criteria
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I find in database BGL market list and I assert that list is not empty
    And I am on "all alerts" page and I assert that "market" dropdown contains only options from database table
    When I am providing and submitting a search criteria on All Alerts:
      | field  | value |
      | market |       |
    Then I am on "all alerts" page and I assert that matching alerts properties are correct:
      | market |  |
    And I am on Main Menu
    And I am logging out

  @AllAlertsOrgUnit
  Scenario: Check KYC Segment criteria and perform search on the criteria
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I am on "all alerts" page and I assert that "org unit" dropdown contains only options:
      | FRTSLUCML |
      | Shared    |
      |           |
    And I am providing and submitting a search criteria on All Alerts:
      | field    | value     |
      | org unit | FRTSLUCML |
    Then I am on "all alerts" page and I assert that matching alerts properties are correct:
      | org unit | Commercial |
    And I am on Main Menu
    And I am logging out




