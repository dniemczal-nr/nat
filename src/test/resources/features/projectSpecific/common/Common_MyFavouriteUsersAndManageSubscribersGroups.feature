@all
@common
@P2
@MyFavouriteUsers
Feature: [DNBPLATMIG-6109][BASE CONFIG MERGE] Changed WLM permissions: Add "My Favourite Users" and "Queue Subscriber"

  Background:
    Given I open environment

  @DNBPLATMIG-6109
  Scenario Outline: Varification Roles and Groups
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Administration->Authorisation->Roles" to call screen
    And I enter value: "DNB My Favourite Users" to filter field: "Name"
    And I click on link in row: "1" in field "NAME" in section id: "base_RoleList"
    Then I see following values in dropdown field
      | VALUE                            | DROPDOWN FIELD NAME |
      | /Administration/MyFavouriteUsers | LIST_TO             |
    When I select menu option: "Administration->Authentication->Groups" to call screen
    And I enter value: "Prg-NR_Agrmt_Banks_ManageQueues-DNB" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section id: "DNB_base_GroupList"
    And I click element by id: "base_GroupRolestab"
    Then I see following values in table in section with following id
      | VALUE                                 | FIELD NAME  | ROW NUMBER | SECTION ID      |
      | DNB Login                             | ROLE_NAME   | 1          | base_GroupRoles |
      | WLM - Filtering Transactions          | DOMAIN_NAME | 1          | base_GroupRoles |
      | DNB Queuing and Routing Queue Manager | ROLE_NAME   | 2          | base_GroupRoles |
      | WLM - Filtering Transactions          | DOMAIN_NAME | 2          | base_GroupRoles |
      | SNA_search_search                     | ROLE_NAME   | 3          | base_GroupRoles |
      | WLM - Filtering Transactions          | DOMAIN_NAME | 3          | base_GroupRoles |

    Examples:
      | login | password |
      | admin | password |

  @DNBPLATMIG-6109
  Scenario Outline: Create Queues Manager users
    When I log into application by login: "<login>" and password: "<password>"
    Then I create user with login: "<new_login>", firstName: "<first_name>", lastName: "<last_name>", password: "<new_password>", groups: "Prg-NR_Login-DNB|Prg-NR_Agrmt_Banks_ManageQueues-DNB"

    Examples:
      | login | password | new_login      | first_name | last_name | new_password |
      | admin | password | dnb_agrb_wlmrt | agrb       | wlmrt     | Password1    |
      | admin | password | dnb_nor_wlmrt  | nor        | wlmrt     | Password1    |

  @DNBPLATMIG-6109
  Scenario Outline: Menu option verification for Queues Manager users
    When I log into application by login: "<login>" and password: "<password>"
    And I am on Main Menu
    Then I see menu option: "<menu1>"
    Then I see menu option: "<menu2>"
    Then I see menu option: "<menu3>"
    Then I see menu option: "<menu4>"
    Then I see menu option: "<menu5>"
    Then I see menu option: "<menu6>"

    Examples:
      | login          | password  | menu1                                              | menu2                                                      | menu3                                                   | menu4                                                     | menu5                                                     | menu6                                                     |
      | dnb_agrb_wlmrt | Password1 | Administration->Queuing and Routing->Manage Queues | Administration->Queuing and Routing->Manage Workflow Rules | Administration->Queuing and Routing->Manage Expressions | Administration->Queuing and Routing->Import Configuration | Administration->Queuing and Routing->Export Configuration | Administration->Queuing and Routing->Reload Configuration |
      | dnb_nor_wlmrt  | Password1 | Administration->Queuing and Routing->Manage Queues | Administration->Queuing and Routing->Manage Workflow Rules | Administration->Queuing and Routing->Manage Expressions | Administration->Queuing and Routing->Import Configuration | Administration->Queuing and Routing->Export Configuration | Administration->Queuing and Routing->Reload Configuration |

  @DNBPLATMIG-6109
  Scenario Outline: Create Subscribers Manager users
    When I log into application by login: "<login>" and password: "<password>"
    Then I create user with login: "<new_login>", firstName: "<first_name>", lastName: "<last_name>", password: "<new_password>", groups: "Prg-NR_Login-DNB|Prg-NR_Agrmt_Banks_ManageSubscribers-DNB"

    Examples:
      | login | password | new_login       | first_name | last_name | new_password |
      | admin | password | dnb_agrb2_wlmrt | agrb       | wlmrt     | Password1    |
      | admin | password | dnb_nor2_wlmrt  | nor        | wlmrt     | Password1    |

  @DNBPLATMIG-6109
  Scenario Outline: Menu option verification for Subscribers Manager users
    When I log into application by login: "<login>" and password: "<password>"
    And I am on Main Menu
    Then I see menu option: "<menu_option>"

    Examples:
      | login           | password  | menu_option                                             |
      | dnb_agrb2_wlmrt | Password1 | Administration->Queuing and Routing->Manage Subscribers |
      | dnb_nor2_wlmrt  | Password1 | Administration->Queuing and Routing->Manage Subscribers |

  @DNBPLATMIG-6109
  Scenario Outline: Menu option My Favourite Users verification
    When I log into application by login: "<login>" and password: "<password>"
    And I am on Main Menu
    Then I see menu option: "<menu_option>"

    Examples:
      | login           | password  | menu_option                                             |
      | dnb_wlm_rt      | Password1 | Administration->Authentication->My Favourite Users      |
      | wlm_batch       | Password1 | Administration->Authentication->My Favourite Users      |

  @DNBPLATMIG-6109
  Scenario Outline: Validation if list groups contains roles
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Administration->Authentication->Groups" to call screen
    And I enter value: "<group_name>" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section id: "DNB_base_GroupList"
    And I click element by id: "base_GroupRolestab"
    Then I see value: "<role1>" in field: "<role_field>" in the table
    Then I see value: "<role2>" in field: "<role_field>" in the table
    Then I see value: "<domain>" in field: "<domain_field>" in the table
    Then I see value: "<org_unit>" in field: "<org_unit_field>" in the table

    Examples:
      | login | password | group_name                                 | role1                  | role2            | role_field | domain                       | domain_field | org_unit                | org_unit_field |
      | admin | password | Prg-NR_Agrmt_Banks_WLMRT_Payment-DNB       | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Filtering Transactions | DOMAIN_NAME  | WLM Agreementbanks      | ORG_NAME       |
      | admin | password | Prg-NR_Norway_WLMRT_Payment-DNB            | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Filtering Transactions | DOMAIN_NAME  | WLM Norway              | ORG_NAME       |
      | admin | password | Prg-NR_Denmark_WLMRT_Payment-DNB           | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Filtering Transactions | DOMAIN_NAME  | WLM Denmark             | ORG_NAME       |
      | admin | password | Prg-NR_Finland_WLMRT_Payment-DNB           | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Filtering Transactions | DOMAIN_NAME  | WLM Finland             | ORG_NAME       |
      | admin | password | Prg-NR_Germany_WLMRT_Payment-DNB           | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Filtering Transactions | DOMAIN_NAME  | WLM Germany             | ORG_NAME       |
      | admin | password | Prg-NR_Sweden_WLMRT_Payment-DNB            | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Filtering Transactions | DOMAIN_NAME  | WLM Sweden              | ORG_NAME       |
      | admin | password | Prg-NR_UK_WLMRT_Payment-DNB                | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Filtering Transactions | DOMAIN_NAME  | WLM UK                  | ORG_NAME       |
      | admin | password | Prg-NR_Denmark_LC_WLMBatch-DNB             | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Denmark LC              | ORG_NAME       |
      | admin | password | Prg-NR_Denmark_PB_WLMBatch-DNB             | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Denmark PB              | ORG_NAME       |
      | admin | password | Prg-NR_Denmark_SME_WLMBatch-DNB            | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Denmark SME             | ORG_NAME       |
      | admin | password | Prg-NR_Finland_LC_WLMBatch-DNB             | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Finland LC              | ORG_NAME       |
      | admin | password | Prg-NR_Finland_PB_WLMBatch-DNB             | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Finland PB              | ORG_NAME       |
      | admin | password | Prg-NR_Finland_SME_WLMBatch-DNB            | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Finland SME             | ORG_NAME       |
      | admin | password | Prg-NR_Germany_LC_WLMBatch-DNB             | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Germany LC              | ORG_NAME       |
      | admin | password | Prg-NR_Germany_PB_WLMBatch-DNB             | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Germany PB              | ORG_NAME       |
      | admin | password | Prg-NR_Germany_SME_WLMBatch-DNB            | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Germany SME             | ORG_NAME       |
      | admin | password | Prg-NR_Norway_AssetManagement_WLMBatch-DNB | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Norway Asset Management | ORG_NAME       |
      | admin | password | Prg-NR_Norway_Eiendom_WLMBatch-DNB         | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Norway Eiendom          | ORG_NAME       |
      | admin | password | Prg-NR_Norway_LC_WLMBatch-DNB              | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Norway LC               | ORG_NAME       |
      | admin | password | Prg-NR_Norway_Livsforsikring_WLMBatch-DNB  | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Norway Livsforsikring   | ORG_NAME       |
      | admin | password | Prg-NR_Norway_Markets_WLMBatch-DNB         | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Norway Markets          | ORG_NAME       |
      | admin | password | Prg-NR_Norway_Naeringseiendom_WLMBatch-DNB | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Norway Næringseiendom   | ORG_NAME       |
      | admin | password | Prg-NR_Norway_Other_WLMBatch-DNB           | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Other                   | ORG_NAME       |
      | admin | password | Prg-NR_Norway_PB_WLMBatch-DNB              | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Norway PB               | ORG_NAME       |
      | admin | password | Prg-NR_Norway_PM_WLMBatch-DNB              | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Norway PM               | ORG_NAME       |
      | admin | password | Prg-NR_Norway_SME_WLMBatch-DNB             | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Norway SME              | ORG_NAME       |
      | admin | password | Prg-NR_Sweden_LC_WLMBatch-DNB              | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Sweden LC               | ORG_NAME       |
      | admin | password | Prg-NR_Sweden_Markets_WLMBatch-DNB         | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Sweden Markets          | ORG_NAME       |
      | admin | password | Prg-NR_Sweden_PB_WLMBatch-DNB              | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Sweden PB               | ORG_NAME       |
      | admin | password | Prg-NR_Sweden_PM_WLMBatch-DNB              | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Sweden PM               | ORG_NAME       |
      | admin | password | Prg-NR_Sweden_SME_WLMBatch-DNB             | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | Sweden SME              | ORG_NAME       |
      | admin | password | Prg-NR_UK_LC_WLMBatch-DNB                  | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | UK LC                   | ORG_NAME       |
      | admin | password | Prg-NR_UK_Markets_WLMBatch-DNB             | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | UK Markets              | ORG_NAME       |
      | admin | password | Prg-NR_UK_PB_WLMBatch-DNB                  | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | UK PB                   | ORG_NAME       |
      | admin | password | Prg-NR_UK_SME_WLMBatch-DNB                 | DNB My Favourite Users | Queue Subscriber | ROLE_NAME  | WLM - Sanctions & PEP        | DOMAIN_NAME  | UK SME                  | ORG_NAME       |