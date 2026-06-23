#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-38 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_CDD
@ISPREYLGEP-38
@ignore

Feature: 08 CDD - 38 - Periodic Review

  Background:
    Given I open NetReveal Environment

  @TC-034
  Scenario Outline: NRD expiry triggers periodic review and recalculates NRD from risk level
    When I update next review date to past for customer "<customerId>"
    Given I save the current timestamp from the database
    And I wait for the batch job "NRD_EXPIRY_JOB" to run
    Then customer "<customerId>" has NRD based on risk level "<riskLevel>"

    Examples:
      | customerId           | riskLevel   |
      | GEP38_CUST_LOW_0001  | Low         |
      | GEP38_CUST_MEDLOW_01 | Medium-Low  |
      | GEP38_CUST_MEDHGH_01 | Medium-High |
      | GEP38_CUST_HIGH_0001 | High        |

  @TC-035
  Scenario Outline: Triggered customer gets To_be_reviewed set to Y when linked via AML-relevant role
    Given I link customer "<customerId>" to mandate "<mandateId>" with CCS role "AML_ROLE"
    When I update next review date to past for customer "<customerId>"
    And I save the current timestamp from the database
    And I wait for the batch job "NRD_EXPIRY_JOB" to run
    Then I verify the to be reviewed flag is "Y" for customer "<customerId>"

    Examples:
      | customerId           | mandateId                  |
      | GEP38_CUST_HIGH_0001 | MANDATE_PERIODIC_REVIEW_01 |

  @TC-036
  Scenario Outline: Customers linked to the same mandate are linked to generated alert
    When I update next review date to past for customer "<triggerCustomerId>"
    Given I save the current timestamp from the database
    And I wait for the batch job "NRD_EXPIRY_JOB" to run
    Then all customers linked to mandate "<mandateId>" are linked to the alert

    Examples:
      | triggerCustomerId    | mandateId                  |
      | GEP38_CUST_HIGH_0001 | MANDATE_PERIODIC_REVIEW_01 |

  @TC-037
  Scenario Outline: Co-linked customers expiring within 12 months are marked for review
    Given I update the customer with ID "<linkedCustomerId>" to have NRD set to "<linkedNrdDays>" days from today
    When I update next review date to past for customer "<triggerCustomerId>"
    And I save the current timestamp from the database
    And I wait for the batch job "NRD_EXPIRY_JOB" to run
    Then I verify the to be reviewed flag is "<expectedFlag>" for customer "<linkedCustomerId>"

    Examples:
      | triggerCustomerId    | linkedCustomerId     | linkedNrdDays | expectedFlag |
      | GEP38_CUST_HIGH_0001 | GEP38_CUST_MEDHGH_01 | 300           | Y            |
      | GEP38_CUST_HIGH_0001 | GEP38_CUST_MEDLOW_01 | 500           | N            |
