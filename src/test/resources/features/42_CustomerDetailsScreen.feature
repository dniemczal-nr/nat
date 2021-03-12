#mvn clean verify -Dtags="@42" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@Cases
@AML
@Screens
@42
Feature: 42 Customer Details Screen

  Background:
    Given I open NetReveal Environment

  @42-1
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @P2
  @EBE000320-1218
  @EBE000320-3402Regression
  @EBE000320-1872
  @EBE000320-1878
  Scenario: 42-1 Verify that Customer screens – Disclosures section contains expected elements
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[42-1]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    When I click on link with text: "Subjects"
    And I click on link with text: "Customers"
    And I click on link customer to case icon on Case Details screen
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field         | value    |
      | Customer Type | Personal |
      | Subject Type  | Customer |
    And I select first matched customer and save its id on EIM Search Subjects screen
    And I linked customer as "Main Subject" on Case Details screen
    And In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I click on link with text: "Continue"
    And I create disclosure with following data on Create Disclosure screen:
      | field                     | value              |
      | Script                    | Case Narrative     |
      | Explanation / Description | AutoTestDisc[42-1] |
    Then I assert that I can see saved customer ID in Main Subject column on Case Details screen
    When I click on link with text: "Subjects"
    And I open the first customer on Case Details screen
    And I click on link with text: "Disclosures"
    Then I assert that I can see following columns in disclosures table on Customer Details screen:
      | Date Filed    |
      | Disclosure ID |
      | Form          |
      | Status        |
    And I assert that I can see following data in disclosures section on Customer Details screen:
      | Status         | Form   |
      | New Disclosure | NORDEA |
    And I am on Main Menu
    And I log out

  @ignore
    @42-2
    @Screens
    @BasePlat
    @Positive
    @P1
  Scenario Outline: 42-2 Verify that "<User>" can open the <Customer Type> Customer Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field         | value           |
      | Customer Name | %a%             |
      | Customer Type | <Customer Type> |
      | Subject Type  | Customer        |
    And I open first customer from search results list on EIM Search Subjects screen
    Then I assert that I do not see any error or warning message
    And I assert that screen ID of the page contains: "<Screen ID>"
    And I am on Main Menu
    And I log out

    @42-2-1
    Examples:
      | User  | Customer Type | Screen ID                        |
      | admin | Personal      | EIMNORD__PersonalCustomerSummary |

    @EBE000320-1630
    Examples:
      | User                         | Customer Type | Screen ID                        |
      | TSS L2 Investigator          | Personal      | EIMNORD__PersonalCustomerSummary |
      | TSS L2 Trainee               | Personal      | EIMNORD__PersonalCustomerSummary |
      | TSS L3 Sanction Investigator | Personal      | EIMNORD__PersonalCustomerSummary |
      | TSS L3 Fraud Investigator    | Personal      | EIMNORD__PersonalCustomerSummary |
      | TSS L3 Sanction Trainee      | Personal      | EIMNORD__PersonalCustomerSummary |
      | TSS L3 Fraud Trainee         | Personal      | EIMNORD__PersonalCustomerSummary |

    @EBE000320-1652
    Examples:
      | User                                          | Customer Type | Screen ID                        |
      | TSS L2 Investigator DK group                  | Personal      | EIMNORD__PersonalCustomerSummary |
      | TSS L2 Trainee DK group                       | Personal      | EIMNORD__PersonalCustomerSummary |
      | Sanctions Response Unit Investigator DK group | Personal      | EIMNORD__PersonalCustomerSummary |
      | Fraud Response Unit Investigator DK group     | Personal      | EIMNORD__PersonalCustomerSummary |
      | TSS L3 Sanction Trainee DK group              | Personal      | EIMNORD__PersonalCustomerSummary |
      | TSS L3 Fraud Trainee DK group                 | Personal      | EIMNORD__PersonalCustomerSummary |
      | International Units Investigator GB group     | Personal      | EIMNORD__PersonalCustomerSummary |
      | International Units Investigator CN group     | Personal      | EIMNORD__PersonalCustomerSummary |

    @EBE000320-3792
    Examples:
      | User                  | Customer Type | Screen ID                        |
      | AML Investigator role | Personal      | EIMNORD__PersonalCustomerSummary |
      | AML Investigator role | Corporate     | EIM__CorporateCustomerSummary    |
      | AML Supervisor role   | Personal      | EIMNORD__PersonalCustomerSummary |
      | AML Supervisor role   | Corporate     | EIM__CorporateCustomerSummary    |
      | Group CRO role        | Personal      | EIMNORD__PersonalCustomerSummary |
      | Group CRO role        | Corporate     | EIM__CorporateCustomerSummary    |

  @42-3
    @ignore
    @P3
    @Functional
    @Positive
    @Permissions
    @Screens
    @BasePlat
  Scenario Outline: 42-3 Verify that the "<User>" user can open the "<Tab>" tab on the Customer Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field         | value    |
      | Customer Name | %a%      |
      | Subject Type  | Customer |
    And I open first customer from search results list on EIM Search Subjects screen
    And I click on tab with label: "<Tab>"
    Then I assert that I do not see any error or warning message
    And I assert that screen ID of the page contains: "<Screen ID>"
    And I am on Main Menu
    And I log out

    @EBE000320-3792
    @EBE000320-3855
    Examples:
      | User                  | Tab                         | Screen ID                          |
      | AML Investigator role | Transactions                | EIMNORD_Customer_TransPersonal     |
      | AML Investigator role | Alerts                      | EIM_Customer_Alerts_v45            |
      | AML Investigator role | Content                     | EIM_Customer_Detail_Content        |
      | AML Investigator role | Subjects                    | EIM_Customer_AssociatedParties     |
      | AML Investigator role | CDD Risk                    | CDD_Customer_Risk                  |
      | AML Investigator role | Exemptions                  | EIM_Customer_Exemptions            |
      | AML Investigator role | Monitors                    | EIM_Customer_Monitoring            |
      | AML Investigator role | Events                      | EIM_Screen_Customer_Events         |
      | AML Investigator role | Audit Log                   | EIM_Customer_History               |
      | AML Investigator role | Web Events                  | EIM__Customer_WebEvents_v42        |
      | AML Investigator role | Applications                | EIM__Customer_Applications         |
      | AML Investigator role | Network                     | EIM_Screen_Customer_KeyLines       |
      | AML Investigator role | Historical Customer Summary | Historical_PersonalCustomerSummary |

      | AML Supervisor role   | Transactions                | EIMNORD_Customer_TransPersonal     |
      | AML Supervisor role   | Alerts                      | EIM_Customer_Alerts_v45            |
      | AML Supervisor role   | Content                     | EIM_Customer_Detail_Content        |
      | AML Supervisor role   | Subjects                    | EIM_Customer_AssociatedParties     |
      | AML Supervisor role   | CDD Risk                    | CDD_Customer_Risk                  |
      | AML Supervisor role   | Exemptions                  | EIM_Customer_Exemptions            |
      | AML Supervisor role   | Monitors                    | EIM_Customer_Monitoring            |
      | AML Supervisor role   | Events                      | EIM_Screen_Customer_Events         |
      | AML Supervisor role   | Audit Log                   | EIM_Customer_History               |
      | AML Supervisor role   | Web Events                  | EIM__Customer_WebEvents_v42        |
      | AML Supervisor role   | Applications                | EIM__Customer_Applications         |
      | AML Supervisor role   | Network                     | EIM_Screen_Customer_KeyLines       |
      | AML Supervisor role   | Historical Customer Summary | Historical_PersonalCustomerSummary |

      | Group CRO role        | Transactions                | EIMNORD_Customer_TransPersonal     |
      | Group CRO role        | Alerts                      | EIM_Customer_Alerts_v45            |
      | Group CRO role        | Content                     | EIM_Customer_Detail_Content        |
      | Group CRO role        | Subjects                    | EIM_Customer_AssociatedParties     |
      | Group CRO role        | CDD Risk                    | CDD_Customer_Risk                  |
      | Group CRO role        | Exemptions                  | EIM_Customer_Exemptions            |
      | Group CRO role        | Monitors                    | EIM_Customer_Monitoring            |
      | Group CRO role        | Events                      | EIM_Screen_Customer_Events         |
      | Group CRO role        | Audit Log                   | EIM_Customer_History               |
      | Group CRO role        | Web Events                  | EIM__Customer_WebEvents_v42        |
      | Group CRO role        | Applications                | EIM__Customer_Applications         |
      | Group CRO role        | Network                     | EIM_Screen_Customer_KeyLines       |
      | Group CRO role        | Historical Customer Summary | Historical_PersonalCustomerSummary |