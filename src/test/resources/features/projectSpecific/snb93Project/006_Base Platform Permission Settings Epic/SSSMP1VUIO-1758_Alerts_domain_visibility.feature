#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev293 -Dcucumber.filter.tags=@SSSMP1VUIO-1758

@Background

@snb_apps_93
@SSSMP1VUIO-1758
@snb_apps_93_1.8.0
@snb_apps_93_006


Feature: SSSMP1VUIO-1758-Groups and their access to Domains for Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Testing all groups that have access to only one domain
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I maximise SEARCH FOR ALERTS section
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
    And I see only following values in dropdown field
      | VALUE    | DROPDOWN FIELD NAME |
      | <Domain> | DOMAIN_ID           |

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
    And I maximise SEARCH FOR ALERTS section
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
    And I see only following values in dropdown field
      | VALUE     | DROPDOWN FIELD NAME |
      | <Domain1> | DOMAIN_ID           |
      | <Domain2> | DOMAIN_ID           |
      | <Domain3> | DOMAIN_ID           |

    Examples:
      | users                   | Domain1 | Domain2    | Domain3            |
      | compliance_supervisor   | AML     | Compliance | Payment Operations |
      | compliance_investigator | AML     | Compliance | Payment Operations |

  Scenario: Testing Query Team group that have access to 3 domains
    When I log into NetReveal as "query_user"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Type/Sub Type   | AML        |
    And I see only following values in dropdown field
      | VALUE              | DROPDOWN FIELD NAME |
      | AML                | DOMAIN_ID           |
      | Compliance         | DOMAIN_ID           |
      | Payment Operations | DOMAIN_ID           |
      | SSU                | DOMAIN_ID           |










