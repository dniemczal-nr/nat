#mvn clean verify -Dtags="@69" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@69
@AssociatedPartiesDetailsScreen
@AssociatedParties
@NetReveal

Feature: 69 Associated Parties Details Screen

  Background:
    Given I open NetReveal Environment

  @69-1
    @ignore
    @P3
    @Functional
    @Positive
    @Permissions
    @Screens
    @BasePlat
  Scenario Outline: 69-1 Verify that "<User>" can open associated parties details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field                     | value            |
      | Associated Party Name     | <Name>           |
      | Associated Party Type     | <Type>           |
      | Associated Party Category | <Category>       |
      | Subject Type              | Associated Party |
    And I select first matched associated party on EIM Search Subjects screen
    Then I assert that I do not see any error or warning message
    And I assert that the title of the page contains: "EIM: Associated Party:"
    And I am on Main Menu
    And I log out

    @EBE000320-1630
    Examples:
      | User                          | Name | Type | Category |
      | L2 Investigator Role          | k%   |      |          |
      | L2 Trainee Role               | k%   |      |          |
      | L3 Sanction Investigator Role | k%   |      |          |
      | L3 Fraud Investigator Role    | k%   |      |          |
      | L3 Sanction Trainee Role      | k%   |      |          |
      | L3 Fraud Trainee Role         | k%   |      |          |

    @EBE000320-1652
    Examples:
      | User                                             | Name | Type | Category |
      | L2 TSS Investigator DK group                     | k%   |      |          |
      | L2 TSS Trainee DK group                          | k%   |      |          |
      | L3 TSS Sanction Investigator DK group            | k%   |      |          |
      | L3 TSS Fraud Investigator DK group               | k%   |      |          |
      | L3 TSS Sanction Trainee DK group                 | k%   |      |          |
      | L3 TSS Fraud Trainee DK group                    | k%   |      |          |
      | L3 TSS International Units Investigator GB group | k%   |      |          |
      | L3 TSS International Units Investigator CN group | k%   |      |          |

    @EBE000320-3408
    Examples:
      | User                             | Name | Type      | Category        |
      | AML Supervisor Nordea Bank Group | %a%  | Personal  | Other           |
      | AML Supervisor Nordea Bank Group | %a%  | Corporate | Other           |
      | AML Supervisor Nordea Bank Group | %a%  | Personal  | Connected Party |
      | AML Supervisor Nordea Bank Group | %a%  | Corporate | Connected Party |

    @EBE000320-3793
    Examples:
      | User                  | Name | Type      | Category        |
      | AML Investigator role | %a%  | Personal  | Other           |
      | AML Investigator role | %a%  | Corporate | Other           |
      | AML Investigator role | %a%  | Personal  | Connected Party |
      | AML Investigator role | %a%  | Corporate | Connected Party |

  @69-2
    @ignore
    @P3
    @Functional
    @Positive
    @Permissions
    @Screens
    @BasePlat
  Scenario Outline: 69-2 Verify that the "<User>" user can open the "<Tab>" tab on the Associated Party Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field                     | value            |
      | Associated Party Name     | %a%              |
      | Associated Party Category | Connected Party  |
      | Subject Type              | Associated Party |
    And I select first matched associated party on EIM Search Subjects screen
    And I open the "<Tab>" tab on the Associated Party Details screen
    Then I assert that I do not see any error or warning message
    And I assert that the footer of the page contains: "<Footer>"
    And I am on Main Menu
    And I log out

    @EBE000320-3408
    Examples:
      | User                             | Tab       | Footer                              |
      | AML Supervisor Nordea Bank Group | Alerts    | EIM_AssociatedParties_AlertsScreen  |
      | AML Supervisor Nordea Bank Group | Content   | EIM_AssociatedParty_Content         |
      | AML Supervisor Nordea Bank Group | Subjects  | EIM_AssociatedParty_SummarySubjects |
      | AML Supervisor Nordea Bank Group | CDD Risk  | CDD__AssocPartyCDDRisk              |
      | AML Supervisor Nordea Bank Group | Audit Log | EIM_AssociatedParty_AuditLog        |
      | AML Supervisor Nordea Bank Group | Network   | EIM__AssocParty_Keylines            |

    @EBE000320-3793
    Examples:
      | User                  | Tab       | Footer                              |
      | AML Investigator role | Alerts    | EIM_AssociatedParties_AlertsScreen  |
      | AML Investigator role | Content   | EIM_AssociatedParty_Content         |
      | AML Investigator role | Subjects  | EIM_AssociatedParty_SummarySubjects |
      | AML Investigator role | CDD Risk  | CDD__AssocPartyCDDRisk              |
      | AML Investigator role | Audit Log | EIM_AssociatedParty_AuditLog        |
      | AML Investigator role | Network   | EIM__AssocParty_Keylines            |

  @69-3
    @ignore
    @P3
    @Functional
    @Positive
    @Permissions
    @Screens
    @BasePlat
  Scenario Outline: 69-3 Verify that the "<User>" user can switch the CDD view to: "<View>" on the Associated Party Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field                     | value            |
      | Associated Party Name     | %a%              |
      | Associated Party Category | Connected Party  |
      | Subject Type              | Associated Party |
    And I select first matched associated party on EIM Search Subjects screen
    And I open the "CDD Risk" tab on the Associated Party Details screen
    And I switch the CDD view to: "<View>" on the Associated Party Details screen
    Then I assert that the footer of the page contains: "<Footer>"
    And I am on Main Menu
    And I log out

    @EBE000320-3408
    Examples:
      | User                             | View                | Footer                      |
      | AML Supervisor Nordea Bank Group | Risk Score Analysis | CDD__AssocPartyRiskAnalysis |

    @EBE000320-3793
    Examples:
      | User                  | View                | Footer                      |
      | AML Investigator role | Risk Score Analysis | CDD__AssocPartyRiskAnalysis |