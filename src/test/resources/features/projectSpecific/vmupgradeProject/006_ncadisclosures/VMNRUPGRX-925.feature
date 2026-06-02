#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-925" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-925
@ncadisclosures_regression
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-925] - 2.3 Subject Accounts & Transactions Section -> 2.3.2 Editing and validating accounts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify section and actions at Step 3: Accounts - Account Source Ref ID = 14 characters
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I execute the following query and get a account id
      | SELECT ACCOUNT_SOURCE_REF_ID FROM V_ACCOUNTS_SEARCH_RESULTS WHERE length(ACCOUNT_SOURCE_REF_ID)=14 |
    And I hover over element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3']" and click element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_AccountsEIM_btnEntities50']"
    And I click button with label: "Link an account to the Case"
    And I enter remembered account id value into field with id "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_AccountNumber"
    And I click button with label: "Search"
    And I select the first available account on Accounts Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click icon button with hint: "Add Account"
    And I ensure checkbox id "checkedRow3787_listrow0" is selected
    And I click button with label: "Select Checked Accounts"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Account :')]"
    When I click on node XPath "//a[@class='node' and contains(text(),'Account :') and contains(text(),'VALIDATE')]"
    Then I assert that I can see any element with the following texts
      | Financial Institution Name |
      | Account Name               |
      | Account Number             |
      | Customer Reference Number  |
      | Sort Code                  |
      | Account Information        |
      | Account Balance            |
      | Balance Date Time          |
      | Opened On                  |
      | Closed On                  |
      | Account Currency           |
      | Credit Turnover            |
      | Turnover Period            |
      | Debit Turnover             |
      | Turnover Suspicion         |
      | Foreign Payment Send       |
      | Foreign Payment Received   |
      | Cancel                     |
      | Validate and Save          |
    And I see following values in dropdown field
      | VALUE   | DROPDOWN FIELD NAME    |
      | No      | FOREIGNPAYMENTSENT     |
      | Unknown | FOREIGNPAYMENTSENT     |
      | Yes     | FOREIGNPAYMENTSENT     |
      | No      | FOREIGNPAYMENTRECEIVED |
      | Unknown | FOREIGNPAYMENTRECEIVED |
      | Yes     | FOREIGNPAYMENTRECEIVED |
    And I assert dropdown "DISC_Disc_EditAccount__CURRENCY_CODE" matches currency codes from the DB reference view
    When I select date "2" days from now for field: "DISC_Disc_EditAccount__DISC_Disc_EditAccOpenedOn"
    And I select date "2" days from now for field: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalanceDate"
    And I select date "2" days from now for field: "DISC_Disc_EditAccount__DISC_Disc_EditAccClosedOn"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10052 - Closed On cannot be later than"
    And I should see message: "Balance Date Time cannot be later than"
    And I should see message: "CFG-10052 - Opened On cannot be later than"
    And I click button with label: "Validate and Save"
    When I select date "-2" days from now for field: "DISC_Disc_EditAccount__DISC_Disc_EditAccOpenedOn"
    And I select date "-2" days from now for field: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalanceDate"
    And I select date "-2" days from now for field: "DISC_Disc_EditAccount__DISC_Disc_EditAccClosedOn"
    And I select a random value from the dropdown with id "DISC_Disc_EditAccount__SORT_CODE"
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Account :') and contains(text(),'VALIDATE')]" is not present
    When I enter value: "" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccOpenedOn"
    And I enter value: "" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalanceDate"
    And I enter value: "" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccClosedOn"
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Account :') and contains(text(),'VALIDATE')]" is not present
    When I enter value: "ttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_TurnoverSuspicion"
    And I enter value: "ttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttest22" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccName"
    And I click button with label: "Validate and Save"
    Then I check that text field with Id: "DISC_Disc_EditAccount__DISC_Disc_TurnoverSuspicion" has "200" characters
    And I check that text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccName" has "160" characters
    And I check that field labelled "Account Number" has "8" characters
    When I enter value: "999,999,999,999,999.99" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalance"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10102 - Account Balance cannot be greater than 922337203685477.59."
    And I should see message: "WRN5704 - Monetary values must be between -922,337,203,685,477.59 and +922,337,203,685,477.59"
    And I should see message: "WRN5643 - Balance Datetime is required"
    When I enter value: "-999,999,999,999,999.99" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalance"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10103 - Account Balance cannot be less than -922337203685477.59."
    When I enter value: "922,337,203,685,477.59" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalance"
    And I select date "-2" days from now for field: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalanceDate"
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Account :') and contains(text(),'VALIDATE')]" is not present
    When I enter value: "-922,337,203,685,477.59" to text field with Id: "DISC_Disc_EditAccount__DISC_Disc_EditAccBalance"
    And I click button with label: "Validate and Save"
    Then I ensure that element with Xpath: "//a[@class='node selected' and contains(text(),'Account :') and contains(text(),'VALIDATE')]" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify section and actions at Step 3: Accounts - Account Source Ref ID < 18 characters
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I execute the following query and get a account id
      | SELECT ACCOUNT_SOURCE_REF_ID FROM V_ACCOUNTS_SEARCH_RESULTS WHERE length(ACCOUNT_SOURCE_REF_ID)<18 AND ORGUNIT_CODE ='VMUK' ORDER BY ACCOUNT_SOURCE_REF_ID |
    And I hover over element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3']" and click element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_AccountsEIM_btnEntities50']"
    And I click button with label: "Link an account to the Case"
    And I enter remembered account id value into field with id "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_AccountNumber"
    And I click button with label: "Search"
    And I select the first available account on Accounts Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click icon button with hint: "Add Account"
    And I ensure checkbox id "checkedRow3787_listrow0" is selected
    And I click button with label: "Select Checked Accounts"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Account :')]"
    When I click on node XPath "//a[@class='node' and contains(text(),'Account :') and contains(text(),'VALIDATE')]"
    And I remember value at "//label[normalize-space(.)='Customer Reference Number']/following::span[contains(@class,'ab-value')][1]" and store it as "customerReferenceNumber"
    Then I compare scenario variable "accountId" with scenario variable "customerReferenceNumber"

        Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify section and actions at Step 3: Accounts - Account Source Ref ID > 20 characters
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I execute the following query and get a account id
      | SELECT ACCOUNT_SOURCE_REF_ID FROM V_ACCOUNTS_SEARCH_RESULTS WHERE length(ACCOUNT_SOURCE_REF_ID)>20 AND ORGUNIT_CODE ='VMUK' ORDER BY ACCOUNT_SOURCE_REF_ID |
    And I hover over element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3']" and click element using xpath: "//*[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_AccountsEIM_btnEntities50']"
    And I click button with label: "Link an account to the Case"
    And I enter remembered account id value into field with id "VMEIM__SearchAccount_Search__VMEIM__SearchAccount_AccountNumber"
    And I click button with label: "Search"
    And I select the first available account on Accounts Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click icon button with hint: "Add Account"
    And I ensure checkbox id "checkedRow3787_listrow0" is selected
    And I click button with label: "Select Checked Accounts"
    Then I assert that I can see any element with text "VALIDATE" at XPath "//a[@class='node' and contains(text(),'Account :')]"
    When I click on node XPath "//a[@class='node' and contains(text(),'Account :') and contains(text(),'VALIDATE')]"
    And I remember value at "//label[normalize-space(.)='Customer Reference Number']/following::span[contains(@class,'ab-value')][1]" and store it as "customerReferenceNumber"
    Then I compare scenario variable "accountId" substring from position 7 with scenario variable "customerReferenceNumber"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
