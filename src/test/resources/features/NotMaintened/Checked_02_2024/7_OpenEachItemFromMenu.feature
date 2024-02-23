#mvn clean verify -Dtags="@7" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@7

Feature: 7 Open each item from menu

  Background:
    Given I open NetReveal Environment

  @7-4
  @Permissions
  @MainMenu
  @AML
  @BasePlat
  @Positive
  @TabVisibility
  Scenario Outline: 7-4 Open <Page> item from menu and verify that <Tab> tab is visible
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the page contains "<Tab>" tab
    And I am on Main Menu
    And I log out

  @EBE000320-1036
  @Roles
  @AmlSupervisorRole
    Examples:
      | User Role           | Page                                      | Tab                           |
      | AML Supervisor Role | My Work->My Disclosures->Pending          | My Pending Disclosures        |
      | AML Supervisor Role | My Work->My Disclosures->Previous         | My Previous Disclosures       |
      | AML Supervisor Role | Back Office->Subjects->Customers          | Search for Customers          |
      | AML Supervisor Role | Back Office->Subjects->Associated Parties | Search for Associated Parties |

  @EBE000320-3537
  @Roles
  @AmlSupervisorRole
    Examples:
      | User Role           | Page                  | Tab                           |
      | AML Supervisor Role | Back Office->Subjects | Search for Customers          |
      | AML Supervisor Role | Back Office->Subjects | Search for Associated Parties |

  @EBE000320-1036
  @Roles
  @AmlReadOnlyRole
    Examples:
      | User Role          | Page                                      | Tab                           |
      | AML Read-Only Role | My Work->My Disclosures->Previous         | My Previous Disclosures       |
      | AML Read-Only Role | My Work->My Disclosures->Pending          | My Pending Disclosure         |
      | AML Read-Only Role | Back Office->Subjects->Customers          | Search for Customers          |
      | AML Read-Only Role | Back Office->Subjects->Associated Parties | Search for Associated Parties |
      | AML Read-Only Role | Back Office->Subjects-> Counterparties    | Search for  Counterparties    |

  @EBE000320-3537
  @Roles
  @AmlReadOnlyRole
    Examples:
      | User Role          | Page                  | Tab                           |
      | AML Read-Only Role | Back Office->Subjects | Search for Customers          |
      | AML Read-Only Role | Back Office->Subjects | Search for Associated Parties |

  @EBE000320-3537
  @Roles
  @AmlInvestigatorRole
    Examples:
      | User Role             | Page                  | Tab                           |
      | AML Investigator Role | Back Office->Subjects | Search for Customers          |
      | AML Investigator Role | Back Office->Subjects | Search for Associated Parties |

  @EBE000320-1036
  @Roles
  @AmlInvestigatorRole
    Examples:
      | User Role             | Page                                       | Tab                           |
      | AML Investigator Role | Back Office->Subjects->Customers           | Search for Customers          |
      | AML Investigator Role | Back Office->Subjects-> Associated Parties | Search for Associated Parties |
      | AML Investigator Role | Back Office->Subjects->Counterparties      | Search for Counterparties     |

  @EBE000320-3488
  @Groups
  @AmlInvestigatorNordeaBankGroup
    Examples:
      | User Role                          | Page                  | Tab                           |
      | AML Investigator Nordea Bank Group | Back Office->Subjects | Search for Customers          |
      | AML Investigator Nordea Bank Group | Back Office->Subjects | Search for Associated Parties |

  @EBE000320-3478
  @Groups
  @MlroGroup
    Examples:
      | User Role  | Page                  | Tab                           |
      | MLRO Group | Back Office->Subjects | Search for Customers          |
      | MLRO Group | Back Office->Subjects | Search for Associated Parties |

  @EBE000320-3411
  @Groups
  @AmlSupervisorNordeaBankGroup
    Examples:
      | User Role                        | Page                  | Tab                           |
      | AML Supervisor Nordea Bank Group | Back Office->Subjects | Search for Customers          |
      | AML Supervisor Nordea Bank Group | Back Office->Subjects | Search for Associated Parties |