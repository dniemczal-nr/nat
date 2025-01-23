@all
@common
@P2
@Common_MissingGropus

Feature: [DNBPLATMIG-5993][PERMISSIONS] Add missing groups (reverting back the old config)

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Groups" to call screen

  @DNBPLATMIG-5993
  Scenario Outline: DNB AML SLA Dashboard Administration
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB SLA Admin             | ROLE_NAME   | 1          | Roles        |
      | AML - External            | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                 | ORG_NAME    | 1          | Roles        |
      | DNB SLA Admin             | ROLE_NAME   | 2          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                 | ORG_NAME    | 2          | Roles        |

    Examples:
      | group                                                         | orgunit           |
      | Prg-NR_Singapore_Markets_AML_Dashboard_SLA_Administration-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_AML_Dashboard_SLA_Administration-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_AML_Dashboard_SLA_Administration-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_AML_Dashboard_SLA_Administration-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_AML_Dashboard_SLA_Administration-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB AML Dashboard
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Alert Dashboard       | ROLE_NAME   | 1          | Roles        |
      | AML - Manual              | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                 | ORG_NAME    | 1          | Roles        |
      | DNB Alert Dashboard       | ROLE_NAME   | 2          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                 | ORG_NAME    | 2          | Roles        |
      | DNB Alert Dashboard       | ROLE_NAME   | 3          | Roles        |
      | AML - External            | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                 | ORG_NAME    | 3          | Roles        |

    Examples:
      | group                                      | orgunit           |
      | Prg-NR_Singapore_Markets_AML_Dashboard-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_AML_Dashboard-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_AML_Dashboard-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_AML_Dashboard-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_AML_Dashboard-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB AML Alerts Employee
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB AML Alerts          | ROLE_NAME   | 1          | Roles        |
      | AML - Employee          | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>               | ORG_NAME    | 1          | Roles        |
      | DNB AML Alerts          | ROLE_NAME   | 2          | Roles        |
      | AML - External Employee | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>               | ORG_NAME    | 2          | Roles        |
      | DNB Back Office         | ROLE_NAME   | 3          | Roles        |
      | AML - External Employee | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>               | ORG_NAME    | 3          | Roles        |
      | DNB Back Office         | ROLE_NAME   | 4          | Roles        |
      | AML - Employee          | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>               | ORG_NAME    | 4          | Roles        |
      | Queue Subscriber        | ROLE_NAME   | 5          | Roles        |
      | AML - External Employee | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>               | ORG_NAME    | 5          | Roles        |

    Examples:
      | group                                     | orgunit           |
      | Prg-NR_Singapore_Markets_AML_Employee-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_AML_Employee-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_AML_Employee-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_AML_Employee-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_AML_Employee-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB AML Alerts
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB AML Alerts            | ROLE_NAME   | 1          | Roles        |
      | AML - Manual              | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                 | ORG_NAME    | 1          | Roles        |
      | DNB AML Alerts            | ROLE_NAME   | 2          | Roles        |
      | AML - External            | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                 | ORG_NAME    | 2          | Roles        |
      | DNB AML Alerts            | ROLE_NAME   | 3          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                 | ORG_NAME    | 3          | Roles        |
      | DNB Back Office           | ROLE_NAME   | 4          | Roles        |
      | AML - Manual              | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                 | ORG_NAME    | 4          | Roles        |
      | DNB Back Office           | ROLE_NAME   | 5          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                 | ORG_NAME    | 5          | Roles        |
      | DNB Back Office           | ROLE_NAME   | 6          | Roles        |
      | AML - External            | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                 | ORG_NAME    | 6          | Roles        |
      | Queue Subscriber          | ROLE_NAME   | 7          | Roles        |
      | AML - External            | DOMAIN_NAME | 7          | Roles        |
      | <orgunit>                 | ORG_NAME    | 7          | Roles        |
      | Queue Subscriber          | ROLE_NAME   | 8          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 8          | Roles        |
      | <orgunit>                 | ORG_NAME    | 8          | Roles        |

    Examples:
      | group                            | orgunit           |
      | Prg-NR_Singapore_Markets_AML-DNB | Singapore Markets |
      | Prg-NR_UK_Markets_AML-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_AML-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_AML-DNB          | MINC USA          |

    @DNBPLATMIG-5993
  Scenario Outline: DNB AML Alerts Sweden
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB AML Alerts            | ROLE_NAME   | 1          | Roles        |
      | AML - Manual              | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                 | ORG_NAME    | 1          | Roles        |
      | DNB AML Alerts            | ROLE_NAME   | 2          | Roles        |
      | AML - External            | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                 | ORG_NAME    | 2          | Roles        |
      | DNB AML Alerts            | ROLE_NAME   | 3          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                 | ORG_NAME    | 3          | Roles        |
      | DNB Back Office           | ROLE_NAME   | 4          | Roles        |
      | AML - Manual              | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                 | ORG_NAME    | 4          | Roles        |
      | DNB Back Office           | ROLE_NAME   | 5          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                 | ORG_NAME    | 5          | Roles        |
      | DNB Back Office           | ROLE_NAME   | 6          | Roles        |
      | AML - External            | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                 | ORG_NAME    | 6          | Roles        |
      | Queue Subscriber          | ROLE_NAME   | 7          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 7          | Roles        |
      | <orgunit>                 | ORG_NAME    | 7          | Roles        |
      | Queue Subscriber          | ROLE_NAME   | 8          | Roles        |
      | AML - External            | DOMAIN_NAME | 8          | Roles        |
      | <orgunit>                 | ORG_NAME    | 8          | Roles        |

    Examples:
      | group                         | orgunit        |
      | Prg-NR_Sweden_Markets_AML-DNB | Sweden Markets |

  @DNBPLATMIG-5993
  Scenario Outline: DNB Cases Dashboard
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB CDD Case Dashboard    | ROLE_NAME   | 1          | Roles        |
      | CDD - Customer Acceptance | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                 | ORG_NAME    | 1          | Roles        |
      | DNB Case Dashboard        | ROLE_NAME   | 2          | Roles        |
      | AML - Manual              | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                 | ORG_NAME    | 2          | Roles        |
      | DNB Case Dashboard        | ROLE_NAME   | 3          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                 | ORG_NAME    | 3          | Roles        |
      | DNB Case Dashboard        | ROLE_NAME   | 4          | Roles        |
      | AML - External            | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                 | ORG_NAME    | 4          | Roles        |
      | DNB ODD Case Dashboard    | ROLE_NAME   | 5          | Roles        |
      | CDD - ODD                 | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                 | ORG_NAME    | 5          | Roles        |
      | DNB WLM Case Dashboard    | ROLE_NAME   | 6          | Roles        |
      | WLM - Sanctions & PEP     | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                 | ORG_NAME    | 6          | Roles        |

    Examples:
      | group                                       | orgunit           |
      | Prg-NR_Singapore_Markets_Case_Dashboard-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_Case_Dashboard-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_Case_Dashboard-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_Case_Dashboard-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_Case_Dashboard-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB AML Cases Employee
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB  Read only Case Comment | ROLE_NAME   | 1          | Roles        |
      | CDD - Employee              | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                   | ORG_NAME    | 1          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 2          | Roles        |
      | WLM - Employee              | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                   | ORG_NAME    | 2          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 3          | Roles        |
      | ODD - Employee              | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                   | ORG_NAME    | 3          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 4          | Roles        |
      | AML - External Employee     | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                   | ORG_NAME    | 4          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 5          | Roles        |
      | AML - Employee              | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                   | ORG_NAME    | 5          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 6          | Roles        |
      | AML - External Employee     | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                   | ORG_NAME    | 6          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 7          | Roles        |
      | AML - Employee              | DOMAIN_NAME | 7          | Roles        |
      | <orgunit>                   | ORG_NAME    | 7          | Roles        |
      | DNB Back Office             | ROLE_NAME   | 8          | Roles        |
      | AML - External Employee     | DOMAIN_NAME | 8          | Roles        |
      | <orgunit>                   | ORG_NAME    | 8          | Roles        |
      | DNB Back Office             | ROLE_NAME   | 9          | Roles        |
      | AML - Employee              | DOMAIN_NAME | 9          | Roles        |
      | <orgunit>                   | ORG_NAME    | 9          | Roles        |
      | DNB CDD Cases               | ROLE_NAME   | 10         | Roles        |
      | CDD - Employee              | DOMAIN_NAME | 10         | Roles        |
      | <orgunit>                   | ORG_NAME    | 10         | Roles        |
      | DNB ODD Cases               | ROLE_NAME   | 11         | Roles        |
      | ODD - Employee              | DOMAIN_NAME | 11         | Roles        |
      | <orgunit>                   | ORG_NAME    | 11         | Roles        |
      | DNB WLM Cases               | ROLE_NAME   | 12         | Roles        |
      | WLM - Employee              | DOMAIN_NAME | 12         | Roles        |
      | <orgunit>                   | ORG_NAME    | 12         | Roles        |

    Examples:
      | group                                      | orgunit           |
      | Prg-NR_Singapore_Markets_Case_Employee-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_Case_Employee-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_Case_Employee-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_Case_Employee-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_Case_Employee-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB AML Cases
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB  Read only Case Comment | ROLE_NAME   | 1          | Roles        |
      | AML - Manual                | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                   | ORG_NAME    | 1          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 2          | Roles        |
      | CDD - ODD                   | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                   | ORG_NAME    | 2          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 3          | Roles        |
      | CDD - Customer Acceptance   | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                   | ORG_NAME    | 3          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 4          | Roles        |
      | WLM - Sanctions & PEP       | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                   | ORG_NAME    | 4          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 5          | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                   | ORG_NAME    | 5          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 6          | Roles        |
      | AML - External              | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                   | ORG_NAME    | 6          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 7          | Roles        |
      | AML - External              | DOMAIN_NAME | 7          | Roles        |
      | <orgunit>                   | ORG_NAME    | 7          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 8          | Roles        |
      | AML - Manual                | DOMAIN_NAME | 8          | Roles        |
      | <orgunit>                   | ORG_NAME    | 8          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 9          | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 9          | Roles        |
      | <orgunit>                   | ORG_NAME    | 9          | Roles        |
      | DNB Back Office             | ROLE_NAME   | 10         | Roles        |
      | AML - External              | DOMAIN_NAME | 10         | Roles        |
      | <orgunit>                   | ORG_NAME    | 10         | Roles        |
      | DNB Back Office             | ROLE_NAME   | 11         | Roles        |
      | AML - Manual                | DOMAIN_NAME | 11         | Roles        |
      | <orgunit>                   | ORG_NAME    | 11         | Roles        |
      | DNB Back Office             | ROLE_NAME   | 12         | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 12         | Roles        |
      | <orgunit>                   | ORG_NAME    | 12         | Roles        |
      | DNB CDD Cases               | ROLE_NAME   | 13         | Roles        |
      | CDD - Customer Acceptance   | DOMAIN_NAME | 13         | Roles        |
      | <orgunit>                   | ORG_NAME    | 13         | Roles        |
      | DNB ODD Cases               | ROLE_NAME   | 14         | Roles        |
      | CDD - ODD                   | DOMAIN_NAME | 14         | Roles        |
      | <orgunit>                   | ORG_NAME    | 14         | Roles        |
      | DNB WLM Cases               | ROLE_NAME   | 15         | Roles        |
      | WLM - Sanctions & PEP       | DOMAIN_NAME | 15         | Roles        |
      | <orgunit>                   | ORG_NAME    | 15         | Roles        |

    Examples:
      | group                             | orgunit           |
      | Prg-NR_Singapore_Markets_Case-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_Case-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_Case-DNB        | UK Markets        |

  @DNBPLATMIG-5993
  Scenario Outline: DNB AML Cases USA_Markets
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB  Read only Case Comment | ROLE_NAME   | 1          | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                   | ORG_NAME    | 1          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 2          | Roles        |
      | AML - External              | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                   | ORG_NAME    | 2          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 3          | Roles        |
      | AML - Manual                | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                   | ORG_NAME    | 3          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 4          | Roles        |
      | WLM - Sanctions & PEP       | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                   | ORG_NAME    | 4          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 5          | Roles        |
      | CDD - Customer Acceptance   | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                   | ORG_NAME    | 5          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 6          | Roles        |
      | CDD - ODD                   | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                   | ORG_NAME    | 6          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 7          | Roles        |
      | AML - External              | DOMAIN_NAME | 7          | Roles        |
      | <orgunit>                   | ORG_NAME    | 7          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 8          | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 8          | Roles        |
      | <orgunit>                   | ORG_NAME    | 8          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 9          | Roles        |
      | AML - Manual                | DOMAIN_NAME | 9          | Roles        |
      | <orgunit>                   | ORG_NAME    | 9          | Roles        |
      | DNB Back Office             | ROLE_NAME   | 10         | Roles        |
      | AML - External              | DOMAIN_NAME | 10         | Roles        |
      | <orgunit>                   | ORG_NAME    | 10         | Roles        |
      | DNB Back Office             | ROLE_NAME   | 11         | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 11         | Roles        |
      | <orgunit>                   | ORG_NAME    | 11         | Roles        |
      | DNB Back Office             | ROLE_NAME   | 12         | Roles        |
      | AML - Manual                | DOMAIN_NAME | 12         | Roles        |
      | <orgunit>                   | ORG_NAME    | 12         | Roles        |
      | DNB CDD Cases               | ROLE_NAME   | 13         | Roles        |
      | CDD - Customer Acceptance   | DOMAIN_NAME | 13         | Roles        |
      | <orgunit>                   | ORG_NAME    | 13         | Roles        |
      | DNB ODD Cases               | ROLE_NAME   | 14         | Roles        |
      | CDD - ODD                   | DOMAIN_NAME | 14         | Roles        |
      | <orgunit>                   | ORG_NAME    | 14         | Roles        |
      | DNB WLM Cases               | ROLE_NAME   | 15         | Roles        |
      | WLM - Sanctions & PEP       | DOMAIN_NAME | 15         | Roles        |
      | <orgunit>                   | ORG_NAME    | 15         | Roles        |

    Examples:
      | group                       | orgunit     |
      | Prg-NR_USA_Markets_Case-DNB | USA Markets |

  @DNBPLATMIG-5993
  Scenario Outline: DNB AML Cases USA_MINC
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB  Read only Case Comment | ROLE_NAME   | 1          | Roles        |
      | AML - External              | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                   | ORG_NAME    | 1          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 2          | Roles        |
      | AML - Manual                | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                   | ORG_NAME    | 2          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 3          | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                   | ORG_NAME    | 3          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 4          | Roles        |
      | WLM - Sanctions & PEP       | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                   | ORG_NAME    | 4          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 5          | Roles        |
      | CDD - Customer Acceptance   | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                   | ORG_NAME    | 5          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 6          | Roles        |
      | CDD - ODD                   | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                   | ORG_NAME    | 6          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 7          | Roles        |
      | AML - External              | DOMAIN_NAME | 7          | Roles        |
      | <orgunit>                   | ORG_NAME    | 7          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 8          | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 8          | Roles        |
      | <orgunit>                   | ORG_NAME    | 8          | Roles        |
      | DNB AML Cases               | ROLE_NAME   | 9          | Roles        |
      | AML - Manual                | DOMAIN_NAME | 9          | Roles        |
      | <orgunit>                   | ORG_NAME    | 9          | Roles        |
      | DNB Back Office             | ROLE_NAME   | 10         | Roles        |
      | AML - External              | DOMAIN_NAME | 10         | Roles        |
      | <orgunit>                   | ORG_NAME    | 10         | Roles        |
      | DNB Back Office             | ROLE_NAME   | 11         | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 11         | Roles        |
      | <orgunit>                   | ORG_NAME    | 11         | Roles        |
      | DNB Back Office             | ROLE_NAME   | 12         | Roles        |
      | AML - Manual                | DOMAIN_NAME | 12         | Roles        |
      | <orgunit>                   | ORG_NAME    | 12         | Roles        |
      | DNB CDD Cases               | ROLE_NAME   | 13         | Roles        |
      | CDD - Customer Acceptance   | DOMAIN_NAME | 13         | Roles        |
      | <orgunit>                   | ORG_NAME    | 13         | Roles        |
      | DNB ODD Cases               | ROLE_NAME   | 14         | Roles        |
      | CDD - ODD                   | DOMAIN_NAME | 14         | Roles        |
      | <orgunit>                   | ORG_NAME    | 14         | Roles        |
      | DNB WLM Cases               | ROLE_NAME   | 15         | Roles        |
      | WLM - Sanctions & PEP       | DOMAIN_NAME | 15         | Roles        |
      | <orgunit>                   | ORG_NAME    | 15         | Roles        |

    Examples:
      | group                    | orgunit  |
      | Prg-NR_USA_MINC_Case-DNB | MINC USA |

  @DNBPLATMIG-5993
  Scenario Outline: DNB CDD Dashboards
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB CDD Dashboard         | ROLE_NAME   | 1          | Roles        |
      | CDD - Customer Acceptance | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                 | ORG_NAME    | 1          | Roles        |

    Examples:
      | group                                      | orgunit           |
      | Prg-NR_Singapore_Markets_CDD_Dashboard-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_CDD_Dashboard-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_CDD_Dashboard-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_CDD_Dashboard-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_CDD_Dashboard-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB CDD Employee
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE             | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB CDD           | ROLE_NAME   | 1          | Roles        |
      | CDD - Employee    | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>         | ORG_NAME    | 1          | Roles        |
      | SNA_search_search | ROLE_NAME   | 2          | Roles        |
      | CDD - Employee    | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>         | ORG_NAME    | 2          | Roles        |

    Examples:
      | group                                     | orgunit           |
      | Prg-NR_Singapore_Markets_CDD_Employee-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_CDD_Employee-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_CDD_Employee-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_CDD_Employee-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_CDD_Employee-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB CDD
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB CDD                   | ROLE_NAME   | 1          | Roles        |
      | CDD - Customer Acceptance | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                 | ORG_NAME    | 1          | Roles        |
      | SNA_search_search         | ROLE_NAME   | 2          | Roles        |
      | CDD - Customer Acceptance | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                 | ORG_NAME    | 2          | Roles        |

    Examples:
      | group                            | orgunit           |
      | Prg-NR_Singapore_Markets_CDD-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_CDD-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_CDD-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_CDD-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_CDD-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB Command And Control Builder
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                           | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Command And Control Builder | ROLE_NAME   | 1          | Roles        |
      | AML - External                  | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                       | ORG_NAME    | 1          | Roles        |
      | DNB Command And Control Builder | ROLE_NAME   | 2          | Roles        |
      | AML - Manual                    | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                       | ORG_NAME    | 2          | Roles        |
      | DNB Command And Control Builder | ROLE_NAME   | 3          | Roles        |
      | AML - Suspicious Activity       | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                       | ORG_NAME    | 3          | Roles        |

    Examples:
      | group                                                  | orgunit           |
      | Prg-NR_Singapore_Markets_CommandControlBuilder_AML-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_CommandControlBuilder_AML-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_CommandControlBuilder_AML-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_CommandControlBuilder_AML-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_CommandControlBuilder_AML-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB ODD Dashboards
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE             | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB ODD Dashboard | ROLE_NAME   | 1          | Roles        |
      | CDD - ODD         | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>         | ORG_NAME    | 1          | Roles        |

    Examples:
      | group                                      | orgunit           |
      | Prg-NR_Singapore_Markets_ODD_Dashboard-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_ODD_Dashboard-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_ODD_Dashboard-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_ODD_Dashboard-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_ODD_Dashboard-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB ODD Employee
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE             | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB ODD           | ROLE_NAME   | 1          | Roles        |
      | ODD - Employee    | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>         | ORG_NAME    | 1          | Roles        |
      | SNA_search_search | ROLE_NAME   | 2          | Roles        |
      | ODD - Employee    | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>         | ORG_NAME    | 2          | Roles        |

    Examples:
      | group                                     | orgunit           |
      | Prg-NR_Singapore_Markets_ODD_Employee-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_ODD_Employee-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_ODD_Employee-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_ODD_Employee-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_ODD_Employee-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB ODD
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE             | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB ODD           | ROLE_NAME   | 1          | Roles        |
      | CDD - ODD         | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>         | ORG_NAME    | 1          | Roles        |
      | SNA_search_search | ROLE_NAME   | 2          | Roles        |
      | CDD - ODD         | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>         | ORG_NAME    | 2          | Roles        |

    Examples:
      | group                            | orgunit           |
      | Prg-NR_Singapore_Markets_ODD-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_ODD-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_ODD-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_ODD-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_ODD-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB Read Only AML
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB Back Office Read only | ROLE_NAME   | 1          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                 | ORG_NAME    | 1          | Roles        |
      | DNB Back Office Read only | ROLE_NAME   | 2          | Roles        |
      | AML - External            | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                 | ORG_NAME    | 2          | Roles        |
      | DNB Back Office Read only | ROLE_NAME   | 3          | Roles        |
      | AML - Manual              | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                 | ORG_NAME    | 3          | Roles        |
      | DNB Read only AML Alerts  | ROLE_NAME   | 4          | Roles        |
      | AML - External            | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                 | ORG_NAME    | 4          | Roles        |
      | DNB Read only AML Alerts  | ROLE_NAME   | 5          | Roles        |
      | AML - Manual              | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                 | ORG_NAME    | 5          | Roles        |
      | DNB Read only AML Alerts  | ROLE_NAME   | 6          | Roles        |
      | AML - Suspicious Activity | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                 | ORG_NAME    | 6          | Roles        |

    Examples:
      | group                                     | orgunit           |
      | Prg-NR_Singapore_Markets_ReadOnly_AML-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_ReadOnly_AML-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_ReadOnly_AML-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_ReadOnly_AML-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_ReadOnly_AML-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB Read Only Case Employee
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB  Read only Case Comment | ROLE_NAME   | 1          | Roles        |
      | CDD - Employee              | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                   | ORG_NAME    | 1          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 2          | Roles        |
      | AML - External Employee     | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                   | ORG_NAME    | 2          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 3          | Roles        |
      | AML - Employee              | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                   | ORG_NAME    | 3          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 4          | Roles        |
      | WLM - Employee              | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                   | ORG_NAME    | 4          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 5          | Roles        |
      | ODD - Employee              | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                   | ORG_NAME    | 5          | Roles        |
      | DNB Back Office Read only   | ROLE_NAME   | 6          | Roles        |
      | AML - Employee              | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                   | ORG_NAME    | 6          | Roles        |
      | DNB Back Office Read only   | ROLE_NAME   | 7          | Roles        |
      | AML - External Employee     | DOMAIN_NAME | 7          | Roles        |
      | <orgunit>                   | ORG_NAME    | 7          | Roles        |
      | DNB CDD Cases Read Only     | ROLE_NAME   | 8          | Roles        |
      | CDD - Employee              | DOMAIN_NAME | 8          | Roles        |
      | <orgunit>                   | ORG_NAME    | 8          | Roles        |
      | DNB ODD Cases Read Only     | ROLE_NAME   | 9          | Roles        |
      | ODD - Employee              | DOMAIN_NAME | 9          | Roles        |
      | <orgunit>                   | ORG_NAME    | 9          | Roles        |
      | DNB Read Only AML Cases     | ROLE_NAME   | 10         | Roles        |
      | AML - Employee              | DOMAIN_NAME | 10         | Roles        |
      | <orgunit>                   | ORG_NAME    | 10         | Roles        |
      | DNB Read Only AML Cases     | ROLE_NAME   | 11         | Roles        |
      | AML - External Employee     | DOMAIN_NAME | 11         | Roles        |
      | <orgunit>                   | ORG_NAME    | 11         | Roles        |
      | DNB WLM Cases Read Only     | ROLE_NAME   | 12         | Roles        |
      | WLM - Employee              | DOMAIN_NAME | 12         | Roles        |
      | <orgunit>                   | ORG_NAME    | 12         | Roles        |

    Examples:
      | group                                               | orgunit           |
      | Prg-NR_Singapore_Markets_ReadOnly_Case_Employee-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_ReadOnly_Case_Employee-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_ReadOnly_Case_Employee-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_ReadOnly_Case_Employee-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_ReadOnly_Case_Employee-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB Read Only Case Comment
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB  Read only Case Comment | ROLE_NAME   | 1          | Roles        |
      | AML - External              | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                   | ORG_NAME    | 1          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 2          | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                   | ORG_NAME    | 2          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 3          | Roles        |
      | AML - Manual                | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                   | ORG_NAME    | 3          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 4          | Roles        |
      | WLM - Sanctions & PEP       | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                   | ORG_NAME    | 4          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 5          | Roles        |
      | CDD - Customer Acceptance   | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                   | ORG_NAME    | 5          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 6          | Roles        |
      | CDD - ODD                   | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                   | ORG_NAME    | 6          | Roles        |

    Examples:
      | group                                             | orgunit           |
      | Prg-NR_Singapore_Markets_ReadOnly_CaseComment-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_ReadOnly_CaseComment-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_ReadOnly_CaseComment-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_ReadOnly_CaseComment-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_ReadOnly_CaseComment-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB Read Only Case
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB  Read only Case Comment | ROLE_NAME   | 1          | Roles        |
      | WLM - Sanctions & PEP       | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                   | ORG_NAME    | 1          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 2          | Roles        |
      | CDD - ODD                   | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                   | ORG_NAME    | 2          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 3          | Roles        |
      | CDD - Customer Acceptance   | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                   | ORG_NAME    | 3          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 4          | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                   | ORG_NAME    | 4          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 5          | Roles        |
      | AML - External              | DOMAIN_NAME | 5          | Roles        |
      | <orgunit>                   | ORG_NAME    | 5          | Roles        |
      | DNB  Read only Case Comment | ROLE_NAME   | 6          | Roles        |
      | AML - Manual                | DOMAIN_NAME | 6          | Roles        |
      | <orgunit>                   | ORG_NAME    | 6          | Roles        |
      | DNB Back Office Read only   | ROLE_NAME   | 7          | Roles        |
      | AML - External              | DOMAIN_NAME | 7          | Roles        |
      | <orgunit>                   | ORG_NAME    | 7          | Roles        |
      | DNB Back Office Read only   | ROLE_NAME   | 8          | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 8          | Roles        |
      | <orgunit>                   | ORG_NAME    | 8          | Roles        |
      | DNB Back Office Read only   | ROLE_NAME   | 9          | Roles        |
      | AML - Manual                | DOMAIN_NAME | 9          | Roles        |
      | <orgunit>                   | ORG_NAME    | 9          | Roles        |
      | DNB CDD Cases Read Only     | ROLE_NAME   | 10         | Roles        |
      | CDD - Customer Acceptance   | DOMAIN_NAME | 10         | Roles        |
      | <orgunit>                   | ORG_NAME    | 10         | Roles        |
      | DNB ODD Cases Read Only     | ROLE_NAME   | 11         | Roles        |
      | CDD - ODD                   | DOMAIN_NAME | 11         | Roles        |
      | <orgunit>                   | ORG_NAME    | 11         | Roles        |
      | DNB Read Only AML Cases     | ROLE_NAME   | 12         | Roles        |
      | AML - Manual                | DOMAIN_NAME | 12         | Roles        |
      | <orgunit>                   | ORG_NAME    | 12         | Roles        |
      | DNB Read Only AML Cases     | ROLE_NAME   | 13         | Roles        |
      | AML - Suspicious Activity   | DOMAIN_NAME | 13         | Roles        |
      | <orgunit>                   | ORG_NAME    | 13         | Roles        |
      | DNB Read Only AML Cases     | ROLE_NAME   | 14         | Roles        |
      | AML - External              | DOMAIN_NAME | 14         | Roles        |
      | <orgunit>                   | ORG_NAME    | 14         | Roles        |
      | DNB WLM Cases Read Only     | ROLE_NAME   | 15         | Roles        |
      | WLM - Sanctions & PEP       | DOMAIN_NAME | 15         | Roles        |
      | <orgunit>                   | ORG_NAME    | 15         | Roles        |

    Examples:
      | group                                      | orgunit           |
      | Prg-NR_Singapore_Markets_ReadOnly_Case-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_ReadOnly_Case-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_ReadOnly_Case-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_ReadOnly_Case-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_ReadOnly_Case-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB CDD Read Only
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB CDD Read only         | ROLE_NAME   | 1          | Roles        |
      | CDD - Customer Acceptance | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                 | ORG_NAME    | 1          | Roles        |
      | SNA_search_search         | ROLE_NAME   | 2          | Roles        |
      | CDD - Customer Acceptance | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                 | ORG_NAME    | 2          | Roles        |

    Examples:
      | group                                     | orgunit           |
      | Prg-NR_Singapore_Markets_ReadOnly_CDD-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_ReadOnly_CDD-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_ReadOnly_CDD-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_ReadOnly_CDD-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_ReadOnly_CDD-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB ODD Read Only
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE             | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB ODD Read only | ROLE_NAME   | 1          | Roles        |
      | CDD - ODD         | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>         | ORG_NAME    | 1          | Roles        |
      | SNA_search_search | ROLE_NAME   | 2          | Roles        |
      | CDD - ODD         | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>         | ORG_NAME    | 2          | Roles        |

    Examples:
      | group                                     | orgunit           |
      | Prg-NR_Singapore_Markets_ReadOnly_ODD-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_ReadOnly_ODD-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_ReadOnly_ODD-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_ReadOnly_ODD-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_ReadOnly_ODD-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB WLM Batch Read Only
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB WLM Batch Read only | ROLE_NAME   | 1          | Roles        |
      | WLM - Sanctions & PEP   | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>               | ORG_NAME    | 1          | Roles        |
      | SNA_search_search       | ROLE_NAME   | 2          | Roles        |
      | WLM - Sanctions & PEP   | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>               | ORG_NAME    | 2          | Roles        |

    Examples:
      | group                                          | orgunit           |
      | Prg-NR_Singapore_Markets_ReadOnly_WLMBatch-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_ReadOnly_WLMBatch-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_ReadOnly_WLMBatch-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_ReadOnly_WLMBatch-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_ReadOnly_WLMBatch-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB SLA Dashboards
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB PEP SLA Admin         | ROLE_NAME   | 1          | Roles        |
      | CDD - Customer Acceptance | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>                 | ORG_NAME    | 1          | Roles        |
      | DNB PEP SLA Admin         | ROLE_NAME   | 2          | Roles        |
      | CDD - Employee            | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>                 | ORG_NAME    | 2          | Roles        |
      | DNB PEP SLA Admin         | ROLE_NAME   | 3          | Roles        |
      | WLM - Employee            | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>                 | ORG_NAME    | 3          | Roles        |
      | DNB PEP SLA Admin         | ROLE_NAME   | 4          | Roles        |
      | WLM - Sanctions & PEP     | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>                 | ORG_NAME    | 4          | Roles        |

    Examples:
      | group                                                                 | orgunit           |
      | Prg-NR_Singapore_Markets_WLM_CDD_PEP_Dashboard_SLA_Administration-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_WLM_CDD_PEP_Dashboard_SLA_Administration-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_WLM_CDD_PEP_Dashboard_SLA_Administration-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_WLM_CDD_PEP_Dashboard_SLA_Administration-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_WLM_CDD_PEP_Dashboard_SLA_Administration-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB WLM Batch Dashboards
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                   | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB WLM Batch Dashboard | ROLE_NAME   | 1          | Roles        |
      | WLM - Sanctions & PEP   | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>               | ORG_NAME    | 1          | Roles        |

    Examples:
      | group                                           | orgunit           |
      | Prg-NR_Singapore_Markets_WLMBatch_Dashboard-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_WLMBatch_Dashboard-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_WLMBatch_Dashboard-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_WLMBatch_Dashboard-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_WLMBatch_Dashboard-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB WLM Batch Employee
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE             | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB WLM Batch     | ROLE_NAME   | 1          | Roles        |
      | WLM - Employee    | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>         | ORG_NAME    | 1          | Roles        |
      | SNA_search_search | ROLE_NAME   | 2          | Roles        |
      | WLM - Employee    | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>         | ORG_NAME    | 2          | Roles        |

    Examples:
      | group                                          | orgunit           |
      | Prg-NR_Singapore_Markets_WLMBatch_Employee-DNB | Singapore Markets |
      | Prg-NR_Sweden_Markets_WLMBatch_Employee-DNB    | Sweden Markets    |
      | Prg-NR_UK_Markets_WLMBatch_Employee-DNB        | UK Markets        |
      | Prg-NR_USA_Markets_WLMBatch_Employee-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_WLMBatch_Employee-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB WLM Batch
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                 | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB WLM Batch         | ROLE_NAME   | 1          | Roles        |
      | WLM - Sanctions & PEP | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>             | ORG_NAME    | 1          | Roles        |
      | SNA_search_search     | ROLE_NAME   | 2          | Roles        |
      | WLM - Sanctions & PEP | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>             | ORG_NAME    | 2          | Roles        |

    Examples:
      | group                                 | orgunit           |
      | Prg-NR_Singapore_Markets_WLMBatch-DNB | Singapore Markets |
      | Prg-NR_USA_Markets_WLMBatch-DNB       | USA Markets       |
      | Prg-NR_USA_MINC_WLMBatch-DNB          | MINC USA          |

  @DNBPLATMIG-5993
  Scenario Outline: DNB WLM Batch for Sweden and UK only
    When I enter value: "<group>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    Then I see following values in table in section with following name
      | VALUE                  | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | DNB My Favourite Users | ROLE_NAME   | 1          | Roles        |
      | WLM - Sanctions & PEP  | DOMAIN_NAME | 1          | Roles        |
      | <orgunit>              | ORG_NAME    | 1          | Roles        |
      | DNB WLM Batch          | ROLE_NAME   | 2          | Roles        |
      | WLM - Sanctions & PEP  | DOMAIN_NAME | 2          | Roles        |
      | <orgunit>              | ORG_NAME    | 2          | Roles        |
      | Queue Subscriber       | ROLE_NAME   | 3          | Roles        |
      | WLM - Sanctions & PEP  | DOMAIN_NAME | 3          | Roles        |
      | <orgunit>              | ORG_NAME    | 3          | Roles        |
      | SNA_search_search      | ROLE_NAME   | 4          | Roles        |
      | WLM - Sanctions & PEP  | DOMAIN_NAME | 4          | Roles        |
      | <orgunit>              | ORG_NAME    | 4          | Roles        |

    Examples:
      | group                              | orgunit        |
      | Prg-NR_Sweden_Markets_WLMBatch-DNB | Sweden Markets |
      | Prg-NR_UK_Markets_WLMBatch-DNB     | UK Markets     |