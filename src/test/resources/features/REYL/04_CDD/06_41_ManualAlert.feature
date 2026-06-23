#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-41 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_CDD
@ISPREYLGEP-41
  # TODO – Review after dev

Feature: 04 CDD - 06_41 - Manual CDD-ODD alert creation with mandate and subject enforcement
  Test mandate customer selection, subject/AML role enforcement, and automatic main customer linking
  across all organizational units.

  Background:
    Given I open NetReveal Environment

  @TC-021
  Scenario Outline: Manual CDD-ODD alert creation enforces mandate and subject selection for specific customers across org units
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I complete Create Alert step 1 with Type/Sub-Type "CDD-ODD", description "<description>" and org unit "<orgUnit>"
    And I continue to Create Alert step 2 and provide score "<score>" and due date "<dueDate>"
    Then I search and select mandate customer "<mandateCustomerId>" with customer_category "RETAIL" on Create Alert step 3
    And I search and select linked subject customer "<subjectCustomerId1>" with AML relevant role on Create Alert step 4
    When I save the new manual alert
    Then I am navigated to Manual Alert Details screen
    And customer "<mandateCustomerId>" is linked to the alert automatically as main customer
    And all customers linked to mandate "<mandateCustomerId>" are linked to the alert
    And only selected subjects have "To_Be_Reviewed" flag set to "Y"
    And alert status is "Under Investigation"
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user  | description             | orgUnit           | score | dueDate | mandateCustomerId          | subjectCustomerId1         |
      | admin | MANUAL CDD ODD ALERT 41 | Switzerland       | 1     | default | G41M11AAAAAAAAAAAAAAAAAAAA | G41S111BBBBBBBBBBBBBBBBBBB |
      | admin | MANUAL CDD ODD ALERT 41 | Dubai             | 1     | default | G41M44AAAAAAAAAAAAAAAAAAAA | G41S144BBBBBBBBBBBBBBBBBBB |
      | admin | MANUAL CDD ODD ALERT 41 | HR Swiss          | 1     | default | G41M22AAAAAAAAAAAAAAAAAAAA | G41S122BBBBBBBBBBBBBBBBBBB |
      | admin | MANUAL CDD ODD ALERT 41 | HR Dubai          | 1     | default | G41M55AAAAAAAAAAAAAAAAAAAA | G41S155BBBBBBBBBBBBBBBBBBB |
      | admin | MANUAL CDD ODD ALERT 41 | Procurement Swiss | 1     | default | G41M33AAAAAAAAAAAAAAAAAAAA | G41S133BBBBBBBBBBBBBBBBBBB |
      | admin | MANUAL CDD ODD ALERT 41 | Procurement Dubai | 1     | default | G41M66AAAAAAAAAAAAAAAAAAAA | G41S166BBBBBBBBBBBBBBBBBBB |

  @TC-022
  Scenario Outline: Risk level to consider is set when mandate-based alert is created and only increases on new mandate alert
    Given I log into NetReveal as "<user>"
    And an active CDD alert exists for mandate "<mandateCustomerId>"
    And "ALERT_HEADER.RISK_LEVEL_TO_CONSIDER" stores the initial mandate risk level

    Given I increment endofday by one for default orgunit
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I save the current timestamp from the database
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/06-41/second_load/CUSTOMERS_YYYYMMDD.txt               |
      | ./testFiles/CDD/06-41/second_load/CUSTOMER_CUSTOMER_LINKS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish

    Then "ALERT_HEADER.RISK_LEVEL_TO_CONSIDER" is equal to the "High" risk level
    When mandate risk level decreases while the same CDD alert remains active
    Then "ALERT_HEADER.RISK_LEVEL_TO_CONSIDER" is not decreased
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user  | mandateCustomerId          |
      | admin | G41M11AAAAAAAAAAAAAAAAAAAA |

  @TC-023
  Scenario Outline: Selected subjects are automatically linked to alert during creation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I complete Create Alert step 1 with Type/Sub-Type "CDD-ODD", description "<description>" and org unit "<orgUnit>"
    And I continue to Create Alert step 2 and provide score "<score>" and due date "<dueDate>"
    Then I search and select mandate customer "<mandateCustomerId>" with customer_category "RETAIL" on Create Alert step 3
    And I search and select linked subject customer "<subjectCustomerId1>" with AML relevant role on Create Alert step 4
    And I search and select linked subject customer "<subjectCustomerId2>" with AML relevant role on Create Alert step 4
    When I save the new manual alert
    Then linking records are created for the selected items
    And alert status is "Under Investigation"
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user  | description                     | orgUnit     | score | dueDate | mandateCustomerId          | subjectCustomerId1         | subjectCustomerId2         |
      | admin | MANUAL CDD ODD ALERT 41 LINKING | Switzerland | 1     | default | G41M11AAAAAAAAAAAAAAAAAAAA | G41S111BBBBBBBBBBBBBBBBBBB | G41S211CCCCCCCCCCCCCCCCCCC |
