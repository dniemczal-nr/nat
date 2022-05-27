#mvn clean verify -Dtags="@15" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@15

Feature: 15 Main Menu Negative

  Background:
    Given I open NetReveal Environment

  @15-18
  @Permissions
  @MainMenu
  @EIM
  @BasePlat
  @Negative
  @TabVisibility
  Scenario Outline: 15-18 Open <Page> item from menu and verify that <Tab> tab is not visible
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "<Page>"
    Then I assert that the page does not contain "<Tab>" tab
    And I am on Main Menu
    And I log out

    @EBE000320-3537
    @Roles
    @AmlInvestigatorRole
    Examples:
      | User Role             | Page                  | Tab                       |
      | AML Investigator Role | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3488
    @Groups
    @AmlInvestigatorNordeaBankGroup
    Examples:
      | User Role                          | Page                  | Tab                       |
      | AML Investigator Nordea Bank Group | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3537
    @Roles
    @AmlSupervisorRole
    Examples:
      | User Role             | Page                  | Tab                       |
      | AML Supervisor Role   | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3411
    @Groups
    @AmlSupervisorNordeaBankGroup
    Examples:
      | User Role                        | Page                  | Tab                       |
      | AML Supervisor Nordea Bank Group | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3537
    @Roles
    @AmlReadOnlyRole
    Examples:
      | User Role             | Page                  | Tab                       |
      | AML Read-Only Role    | Back Office->Subjects | Search for Counterparties |

    @EBE000320-3478
    @Groups
    @MlroGroup
    Examples:
      | User Role  | Page                  | Tab                       |
      | MLRO Group | Back Office->Subjects | Search for Counterparties |