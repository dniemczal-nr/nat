#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1758 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1758
@snb_apps_93_1.8.0
@snb_apps_93_006
@afterfixtest


Feature: SSSMP1VUIO-1758-Groups and their access to Domains for Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Testing all groups that have access to only one domain
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I maximise SEARCH FOR ALERTS section
    And I see only following values in dropdown field
      | VALUE    | DROPDOWN FIELD NAME |
      | <Domain> | DOMAIN_ID           |
    Then I am logging out

    Examples:
      | users                    | Domain             |
      | aml_supervisor           | AML                |
      | aml_investigator         | AML                |
      | payment_ops_supervisor   | Payment Operations |
      | payment_ops_investigator | Payment Operations |
      | ssu_supervisor           | SSU                |
      | ssu_investigator         | SSU                |

  Scenario Outline: Testing compliance groups that have access to 3 domains
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I maximise SEARCH FOR ALERTS section
    And I see only following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | <Domain1>  | DOMAIN_ID           |
      | <Domain2>  | DOMAIN_ID           |
      | <Domain3>  | DOMAIN_ID           |
      | <Domain4>  | DOMAIN_ID           |
      | <Domain5>  | DOMAIN_ID           |
      | <Domain6>  | DOMAIN_ID           |
      | <Domain7>  | DOMAIN_ID           |
      | <Domain8>  | DOMAIN_ID           |
      | <Domain9>  | DOMAIN_ID           |
      | <Domain10> | DOMAIN_ID           |
    Then I am logging out

    Examples:
      | users                   | Domain1 | Domain2    | Domain3            | Domain4   | Domain5       | Domain6   | Domain7   | Domain8       | Domain9    | Domain10     |
      | compliance_supervisor   | AML     | Compliance | Payment Operations | Export LC | Incoming Coll | Import LC | Inward LG | Outgoing Coll | Outward LG | PreScreening |
      | compliance_investigator | AML     | Compliance | Payment Operations | Export LC | Incoming Coll | Import LC | Inward LG | Outgoing Coll | Outward LG | PreScreening |

  Scenario: Testing Query Team group that have access to all domains
    When I log into NetReveal as "query_user"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field         | value      |
      | Date From     | 01/05/2009 |
      | Type/Sub Type | AML        |
    And I see only following values in dropdown field
      | VALUE              | DROPDOWN FIELD NAME |
      | AML                | DOMAIN_ID           |
      | Compliance         | DOMAIN_ID           |
      | Payment Operations | DOMAIN_ID           |
      | SSU                | DOMAIN_ID           |
      | Export LC          | DOMAIN_ID           |
      | Incoming Coll      | DOMAIN_ID           |
      | Import LC          | DOMAIN_ID           |
      | Inward LG          | DOMAIN_ID           |
      | Outgoing Coll      | DOMAIN_ID           |
      | Outward LG         | DOMAIN_ID           |
      | PreScreening       | DOMAIN_ID           |
      | Fraud              | DOMAIN_ID           |
      | Legal              | DOMAIN_ID           |
    Then I am logging out

      #Testing that the user can access all domains that it needs
  Scenario Outline: Testing PayOpsAMLSSU that have access to 3 domains
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
        And I maximise SEARCH FOR ALERTS section
    And I see only following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | <Domain1>  | DOMAIN_ID           |
      | <Domain2>  | DOMAIN_ID           |
      | <Domain3>  | DOMAIN_ID           |
    Then I am logging out

    Examples:
      | users                                   | Domain1 | Domain2            | Domain3 |
      | payment_operations_aml_ssu_query_user   | AML     | Payment Operations | SSU     |





