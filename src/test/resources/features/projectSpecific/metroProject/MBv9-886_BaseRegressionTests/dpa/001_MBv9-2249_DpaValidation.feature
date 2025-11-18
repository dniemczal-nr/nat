#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_CDD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_DPA
@MetroBaseRegression_DPA_Validation
@Metro_DPA
  # Ticket
@MBv9-2249

Feature: DPA configuration testing

  Background:
    Given I open NetReveal Environment

  @MetroBaseRegression_DPA_Validation_Before
  Scenario: Validation before running DPA
    Then I assert that there are records to remove for DPA for table "Cases"
    And I assert that there are records to remove for DPA for table "Alerts"
    And I assert that there are records to remove for DPA for table "Notifications"
    And I assert that there are records to remove for DPA for table "Tasks"
    And I assert that there are records to remove for DPA for table "Customers"
    And I assert that there are records to remove for DPA for table "Associated Parties"
    And I assert that there are records to remove for DPA for table "Minor Groups"

  @MetroBaseRegression_DPA_Validation_After
  Scenario: Validation after running DPA
#    Then I assert that all records are successfully removed after DPA for table "Cases"
#    And I assert that all records are successfully removed after DPA for table "Alerts"
#    And I assert that all records are successfully removed after DPA for table "Notifications"
#    And I assert that all records are successfully removed after DPA for table "Tasks"
#    And I assert that all records are successfully removed after DPA for table "Customers"
    And I assert that all records are successfully removed after DPA for table "Associated Parties"
    And I assert that all records are successfully removed after DPA for table "Minor Groups"


