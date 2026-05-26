#mvn clean verify -Dtags="@WFA_SINGLE" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
@BP @Positive_Scenario @JIRA-VSAML-506
Feature: Verify the Organisation Units structure.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify "<Code>" Organisation Units structure.
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    And I click on link with text: "<Code>"
    Then I verify that the Edit Organization Unit has the following properties
      | <Name> | <Code> | <Description> | <IsChecked> |
    And I check for presence of the following Child OrgUnits on edit orgUnit screen
      | B2BC | B2BC   |
      | CC   | CC     |
      | SHA  | Shared |
      | VPL  | VPL    |

    Examples:
      | Name  | Code | Description                                                   | IsChecked |
      | Group | GRO  | Highest Level of the Group of Banks (Parent for all children) | checked   |

  Scenario Outline: Verify "<Code>" Organisation Units structure.
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    And I click on link with text: "<Code>"
    Then I verify that the Edit Organization Unit has the following properties
      | <Name> | <Code> | <Description> | <IsChecked> |
    And I check for presence of the following Parent OrgUnits on edit orgUnit screen
      | B2BC | B2BC  |
      | CC   | CC    |
      | GRO  | Group |
      | VPL  | VPL   |

    Examples:
      | Name   | Code | Description                                                          | IsChecked |
      | Shared | SHA  | Shared organization - accessible to all orgs (child of all children) | checked   |

  @Visa_Regression @Visa_Smoke @Visa_Regression_Small
  Scenario Outline: Verify "<Code>" Organisation Units structure.
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    And I click on link with text: "<Code>"
    Then I verify that the Edit Organization Unit has the following properties
      | <Name> | <Code> | <Description> | <IsChecked> |
    And I check for presence of the following Parent OrgUnits on edit orgUnit screen
      | GRO | Group |
    And I check for presence of the following Child OrgUnits on edit orgUnit screen
      | SHA | Shared |

    Examples:
      | Name | Code | Description | IsChecked |
      | B2BC | B2BC |             | checked   |

  @Visa_Regression @Visa_Smoke @Visa_Regression_Small
  Scenario Outline: Verify "<Code>" Organisation Units structure.
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    And I click on link with text: "<Code>"
    Then I verify that the Edit Organization Unit has the following properties
      | <Name> | <Code> | <Description> | <IsChecked> |
    And I check for presence of the following Parent OrgUnits on edit orgUnit screen
      | GRO | Group |
    And I check for presence of the following Child OrgUnits on edit orgUnit screen
      | SHA | Shared |

    Examples:
      | Name | Code | Description | IsChecked |
      | VPL  | VPL  |             | checked   |

  Scenario Outline: Verify "<Code>" Organisation Units structure.
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    And I click on link with text: "<Code>"
    Then I verify that the Edit Organization Unit has the following properties
      | <Name> | <Code> | <Description> | <IsChecked> |
    And I check for presence of the following Parent OrgUnits on edit orgUnit screen
      | GRO | Group |
    And I check for presence of the following Child OrgUnits on edit orgUnit screen
      | SHA | Shared |

    Examples:
      | Name | Code | Description | IsChecked |
      | CC   | CC   |             | checked   |
