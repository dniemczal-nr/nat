package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
//import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class HistoricAlertsPage extends CommonNetRevealPage<HomePage> {

        @FindBy(name = "ALERT_ID_CHAR")
        public static WebElement input_Alert_ID;

        @FindBy(name = "SOURCE_REFERENCE_CHAR")
        public static WebElement input_Source_Reference;

        @FindBy(xpath = "//input[contains(@id,'FID')]")
        public static WebElement input_FID;

        @FindBy(name = "SORT_CODE")
        public static WebElement input_Sort_Code;

        @FindBy(name = "ACCOUNT_NUMBER")
        public static WebElement input_Account_Number;

        @FindBy(name = "CUSTOMER_ID")
        public static WebElement input_CustomerId;

        @FindBy(xpath = "//input[@name='FIRST_NAME']")
        public static WebElement input_ForeName;

        @FindBy(xpath = "//input[@name='LAST_NAME']")
        public static WebElement input_LastName;

        @FindBy(name = "POSTCODE")
        public static WebElement input_Postcode;

        @FindBy(xpath = "//input[@name='COMPANY_NAME']")
        public static WebElement input_CompanyName;

        @FindBy(name = "IDENTITY_PROOF")
        public static WebElement input_ProofOfIdentity;

        @FindBy(name = "DOB_FROM")
        public static WebElement input_DATE_OF_BIRTH_FROM;

        @FindBy(name = "DOB_TO")
        public static WebElement input_DATE_OF_BIRTH_TO;

        @FindBy(name = "OCCUPATION")
        public static WebElement input_OCCUPATION;

        @FindBy(name = "COUNTRY")
        public static WebElement input_Country;

        @FindBy(name = "NATIONALITY")
        public static WebElement input_NATIONALITIY;

        @FindBy(name = "ASSOCIATION_FROM")
        public static WebElement input_Association_Date_From;

        @FindBy(name = "ASSOCIATION_TO")
        public static WebElement input_Association_Date_To;

        @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort0")
        public static WebElement table_column_Customer_ID;

        @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort1")
        public static WebElement table_column_Customer_Name;

        @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort2")
        public static WebElement table_column_DOB;

        @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort3")
        public static WebElement table_column_Customer_Address;

        @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort4")
        public static WebElement table_column_AssociationDate;

        @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort5")
        public static WebElement table_column_Nationality;

        @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort6")
        public static WebElement table_column_Occupation;

        @FindBy(id = "LBG_HA_SearchHistoricAlertsCustomer_Results_sort7")
        public static WebElement table_column_POI;

        @FindBy(xpath = "//th[@class='cell_LBG_HA_SearchHACustRes_MoreInformation']")
        public static WebElement table_column_MoreInfo;

        @FindBy(xpath = "//td[@class='cell_LBG_HA_SearchHACustRes_CustomerID']/a/span")
        public static WebElement Customer_hyperlink;

        @FindBy(xpath = "//img[@alt='More Customer Information']")
        public static WebElement MoreInfo_PopUp;

        @FindBy(id = "screenPopupContainer")
        public static WebElement PopupWindow;

        @FindBy(id = "LBG_HA_CustomerHistoricAlertsHeadtab")
        public static WebElement HistoricAlertTab;

        @FindBy(xpath = "//label[contains(text(),'Historic Alerts For')]")
        public static WebElement HistoricAlertsFor;

        @FindBy(xpath = "//label[contains(text(),'Customer Category')]")
        public static WebElement CustomerCategory;

        @FindBy(xpath = "//label[contains(text(),'Subject Remediation Type')]")
        public static WebElement SubjectRemediationType;

        @FindBy(xpath = "//label[contains(text(),'Customer Status')]")
        public static WebElement CustomerStatus;

        @FindBy(xpath = "//a[contains(text(),'List')]")
        public static WebElement ListView;

        @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort0")
        public static WebElement table_column_AlertID;

        @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort1")
        public static WebElement table_column_OriginalScore;

        @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort2")
        public static WebElement table_column_AlertType;

        @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort3")
        public static WebElement table_column_SubType;

        @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort4")
        public static WebElement table_column_ExtAlertStatus;

        @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort5")
        public static WebElement table_column_ExtAlertPrevStatus;

        @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort6")
        public static WebElement table_column_DateRaised;

        @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort7")
        public static WebElement table_column_ExtStatusDate;

        @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort8")
        public static WebElement table_column_LBGUCAType;

        @FindBy(id = "LBG_HA_CustomerHistoricAlerts_List_sort9")
        public static WebElement table_column_Domain;

        @FindBy(xpath = "//img[@alt='Export to CSV']")
        public static WebElement button_ExportCSV;


            @FindBy(xpath = "//span[@class='pairRight fieldspan_LBG_HA_CustomerHistoricAlerts_CustomerStatus ']/span")
            public static WebElement Text_CustomerStatus;

            @FindBy(xpath = "//label[contains(text(),'Customer ID')]")
            public static WebElement Text_CustomerID;

            @FindBy(xpath = "//label[contains(text(),'Forename')]")
            public static WebElement Text_ForeName;

            @FindBy(xpath = "//label[contains(text(),'Last Name')]")
            public static WebElement Text_LastName;

            @FindBy(xpath = "//label[contains(text(),'Post Code')]")
            public static WebElement Text_Postcode;

            @FindBy(xpath = "//label[contains(text(),'Company Name')]")
            public static WebElement Text_CompanyName;

            @FindBy(xpath = "//label[contains(text(),'Proof of Identity')]")
            public static WebElement Text_ProofOfIdentity;

            @FindBy(xpath = "//label[contains(text(),'Date of Birth')]")
            public static WebElement Text_DateofBirth;

            @FindBy(xpath = "//label[contains(text(),'Country')]")
            public static WebElement Text_Country;

            @FindBy(xpath = "//label[contains(text(),'Occupation')]")
            public static WebElement Text_Occupation;

            @FindBy(xpath = "//label[contains(text(),'Nationality')]")
            public static WebElement Text_Nationality;

            @FindBy(xpath = "//label[contains(text(),'Association Date')]")
            public static WebElement Text_AssociationDate;

            @FindBy(xpath = "//span[@class='pairRight fieldspan_LBG_HA_CustomerDetailsID ']/a")
            public static WebElement link_CustomerID;

            @FindBy(xpath = "//a[span='Clear']")
            public static WebElement button_Clear;

            @FindBy(xpath = "//a[span='Search']")
            public static WebElement button_Search;

            @FindBy(xpath = "//a[span='Print']")
            public static WebElement button_Print;

            @FindBy(xpath = "//*[@id='LBG_HA_AlertDetails_Commentarytab']")
            public static WebElement Commentary_Tab;

            @FindBy(xpath = "//*[@id='LBG_HA_AlertDetails_Attachmentstab']")
            public static WebElement Attachments_Tab;

            @FindBy(xpath = "//*[@id='LBG_HA_AlertDetails_Disclosurestab']")
            public static WebElement Disclosures_Tab;

            @FindBy(xpath = "//*[@id='LBG_HA_AlertTriggerstab']")
            public static WebElement AlertTriggers_Tab;

            @FindBy(xpath = "//*[@id='LBG_HA_SearchHistoricAlertsCustomer_Searchtab']")
            public static WebElement SearchHistoricAlertByCustomerTab;

            @FindBy(xpath = "//*[@id='LBG_HA_SearchHistoricAlerts_Searchtab']")
            public static WebElement SearchForHistoricAlert;

            @FindBy(xpath = "//*[@id='LBG_HA_SearchHistoricAlertAccount_Searchtab']")
            public static WebElement SearchForHistoricAlertByAccountTab;

            @FindBy(xpath = "//*[@id='LBG_HA_HistoricAccountDetailstab']")
            public static WebElement HAdetails_Tab;

            @FindBy(xpath = "//*[@id='LBG_HA_AccountHistoricAlertsHeadtab']")
            public static WebElement HA_Tab_AccountDetails;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SortCode')]")
            public static WebElement table_AT_SortCode;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_AccountNumber')]")
            public static WebElement table_AT_AccountNumber;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_Scenario')]")
            public static WebElement table_AT_Scenario;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_AlertSource')]")
            public static WebElement table_AT_AlertSource;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_Date')]")
            public static WebElement table_Commentary_Date;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_Action')]")
            public static WebElement table_Commentary_Action;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_State')]")
            public static WebElement table_Commentary_State;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_PerformedBy')]")
            public static WebElement table_Commentary_PerformedBy;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_Comment')]")
            public static WebElement table_Commentary_Comment;

            @FindBy(xpath = "//th[contains(@class,'Filename')]")
            public static WebElement table_Attachments_FileName;

            @FindBy(xpath = "//td[contains(@class,'Filename')]")
            public static WebElement table_Cell_Attachments_FileName;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_AlertDetails_AttachmentFilename')]/a[contains(text(),'.')]")
            public static WebElement Link_Cell_Attachments_FileName;

            @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'CustomerSourceRefID')]/a/b/span")
            public static WebElement link_CustomerId;

            @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'AccSrcID')]/a/b/span")
            public static WebElement link_AccountId;

            @FindBy(xpath = "//td[contains(@class,'AccountNumber')]/a/span")
            public static WebElement link_AccountNumber;

            @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'AccountNumber')]/a/b/span")
            public static WebElement link_AccountNumber_HADetails;

            @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'AccountName')]/span")
            public static WebElement AccountName_HADetails;

            @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'SortCode')]/span")
            public static WebElement SortCode_HADetails;

            @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'AccountSummary')]/span")
            public static WebElement AccountSummary_HADetails;

            @FindBy(xpath = "//td[@class='cell_LBG_HA_Disc_DisclosureDetails']/a")
            public static WebElement Disclosuredetails_View;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_AlertID')]/a")
            public static WebElement table_cell_AlertID;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertAlertID')]/a")
            public static WebElement table_cell_AlertID_HADetails;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SortCode')]")
            public static WebElement table_cell_SortCode;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_AccountNumber')]")
            public static WebElement table_cell_AccountNumber;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_AccountName')]")
            public static WebElement table_cell_AccountName;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertAlertID')]")
            public static WebElement table_Header_AlertID;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertScore')]")
            public static WebElement table_Header_Score;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertType')]")
            public static WebElement table_Header_AlertType;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertSubType')]")
            public static WebElement table_Header_AlertSubType;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertStatus')]")
            public static WebElement table_Header_AlertStatus;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertPrevStatus')]")
            public static WebElement table_Header_AlertPreviousStatus;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertDateRaised')]")
            public static WebElement table_Header_AlertDateRaised;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertLastStatusDate')]")
            public static WebElement table_Header_AlertStatusDate;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertUCAType')]")
            public static WebElement table_Header_UCAType;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_HistoricAlertDomain')]")
            public static WebElement table_Header_Domain;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_AlertID')]")
            public static WebElement tablesearchforHA_Header_AlertID;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_OrigScore')]")
            public static WebElement tablesearchforHA_Header_OriginalScore;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_AlertType')]")
            public static WebElement tablesearchforHA_Header_AlertType;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_SubType')]")
            public static WebElement tablesearchforHA_Header_AlertSubType;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatus')]")
            public static WebElement tablesearchforHA_Header_AlertStatus;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_ExtPrevStatus')]")
            public static WebElement tablesearchforHA_Header_AlertPreviousStatus;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_DateRaised')]")
            public static WebElement tablesearchforHA_Header_AlertDateRaised;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatusDate')]")
            public static WebElement tablesearchforHA_Header_AlertStatusDate;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_UCAType')]")
            public static WebElement tablesearchforHA_Header_UCAType;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_UCASubType')]")
            public static WebElement tablesearchforHA_Header_UCASubType;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_Domain')]")
            public static WebElement tablesearchforHA_Header_Domain;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_FID')]")
            public static WebElement tablesearchforHA_Header_FID;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_SourceSystem')]")
            public static WebElement tablesearchforHA_Header_SourceReference;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_CustomerName')]")
            public static WebElement tablesearchforHA_Header_CustomerName;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_DOB')]")
            public static WebElement tablesearchforHA_Header_DOB;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_SearchHARes_CustomerAddress')]")
            public static WebElement tablesearchforHA_Header_Address;

            @FindBy(xpath = "//table[@id='LBG_HA_SearchHistoricAlert_Results_listTable']//tbody//tr//td[0]")
            public static WebElement tablesearchforHA_Cell_AlertID;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_OrigScore')]")
            public static WebElement tablesearchforHA_Cell_OriginalScore;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_AlertType')]")
            public static WebElement tablesearchforHA_Cell_AlertType;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_SubType')]")
            public static WebElement tablesearchforHA_Cell_AlertSubType;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatus')]")
            public static WebElement tablesearchforHA_Cell_AlertStatus;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_ExtPrevStatus')]")
            public static WebElement tablesearchforHA_Cell_AlertPreviousStatus;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_DateRaised')]")
            public static WebElement tablesearchforHA_Cell_AlertDateRaised;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_ExtStatusDate')]")
            public static WebElement tablesearchforHA_Cell_AlertStatusDate;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_UCAType')]")
            public static WebElement tablesearchforHA_Cell_UCAType;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_UCASubType')]")
            public static WebElement tablesearchforHA_Cell_UCASubType;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_Domain')]")
            public static WebElement tablesearchforHA_Cell_Domain;

            @FindBy(xpath = "//td[contains(@class,'Res_FID')]//span")
            public static WebElement tablesearchforHA_Cell_FID;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_SourceSystem')]")
            public static WebElement tablesearchforHA_Cell_SourceReference;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_CustomerName')]")
            public static WebElement tablesearchforHA_Cell_CustomerName;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_DOB')]")
            public static WebElement tablesearchforHA_Cell_DOB;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_SearchHARes_CustomerAddress')]")
            public static WebElement tablesearchforHA_Cell_Address;

            @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'StatusResourceKey_internationalized')]")
            public static WebElement AMLTrx_Status;

            @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'Warning_value')]")
            public static WebElement AMLTrx_Warning;

            // Disclosures table
            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_Disc_DisclosureDate')]")
            public static WebElement table_Header_DisclosureDate;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_Disc_DisclosureCode')]")
            public static WebElement table_Header_DisclosureCode;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_Disc_Submission')]")
            public static WebElement table_Header_Submission;

            @FindBy(xpath = "//td[contains(@class,'cell_LBG_HA_Disc_Submission')]")
            public static WebElement table_Cell_Submission;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_Disc_ElmerIntelID')]")
            public static WebElement table_Header_ElmerIntelId;

            @FindBy(xpath = "//th[contains(@class,'cell_LBG_HA_Disc_DisclosureDetails')]")
            public static WebElement table_Header_DisclosureDetails;

            @FindBy(xpath = "//td[@class='cell_LBG_HA_Disc_ElmerIntelID']//span")
            public static WebElement table_Cell_ElmerIntelId;

            @FindBy(xpath = "//td[@class='cell_LBG_HA_Disc_DisclosureCode']//span")
            public static WebElement table_Cell_DisclosureCode;

            // Labels (Example section)
            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'Identifier')]")
            public static WebElement AlertDetailsSummary_AlertID;

            @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'Identifier')]")
            public static WebElement AlertDetailsSummary_Value_AlertID;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'OriginalScore')]")
            public static WebElement AlertDetailsSummary_OriginalScore;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'AlertType')]")
            public static WebElement AlertDetailsSummary_AlertType;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'TypeSubType')]")
            public static WebElement AlertDetailsSummary_AlertSubType;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ExternalAlertStatus')]")
            public static WebElement AlertDetailsSummary_AlertStatus;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ExtAlertPrevStatus')]")
            public static WebElement AlertDetailsSummary_AlertPreviousStatus;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'LbgUcaType')]")
            public static WebElement AlertDetailsSummary_UCAType;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'LbgUcaSubType')]")
            public static WebElement AlertDetailsSummary_UCASubType;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'FID')]")
            public static WebElement AlertDetailsSummary_FID;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'Name')]")
            public static WebElement AlertDetailsSummary_CustomerName;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'BranchAddress')]")
            public static WebElement AlertDetailsSummary_Address;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'CustomerSourceRefID')]")
            public static WebElement AlertDetailsSummary_CustomerID;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'CreatedOn')]")
            public static WebElement AlertDetailsSummary_CreatedDate;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ReportingBranch')]")
            public static WebElement AlertDetailsSummary_ReportingBranch;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'AccSrcID')]")
            public static WebElement AlertDetailsSummary_AccountID;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'AccountOpened')]")
            public static WebElement AlertDetailsSummary_AccountOpened;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'EventDate')]")
            public static WebElement AlertDetailsSummary_EventDate;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ExtAlertStatusDate')]")
            public static WebElement AlertDetailsSummary_ExtStatusDate;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ProductType')]")
            public static WebElement AlertDetailsSummary_ProductType;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'RankedScore')]")
            public static WebElement AlertDetailsSummary_RankedScore;

            @FindBy(xpath = "(//span[contains(@class,'pairLeft') and contains(@class,'HA_Branch')])[3]")
            public static WebElement AlertDetailsSummary_Branch;

            @FindBy(xpath = "(//span[contains(@class,'pairLeft') and contains(@class,'HA_Branch')])[2]")
            public static WebElement AlertDetailsSummary_BranchTNTCode;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'AccountNumber')]")
            public static WebElement AlertDetailsSummary_AccountNumber;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'Domain')]")
            public static WebElement AlertDetailsSummary_Domain;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'AlertID')]")
            public static WebElement DisclosureDetailsSummary_AlertID;

            @FindBy(xpath = "//span[contains(@class,'pairRight') and contains(@class,'AlertID')]")
            public static WebElement DisclosureDetailsSummary_Value_AlertID;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'InstitutionName')]")
            public static WebElement DisclosureDetailsSummary_InstitutionName;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'DisclosureDate')]")
            public static WebElement DisclosureDetailsSummary_DisclosureDate;

            @FindBy(xpath = "//span[contains(@class,'pairLeft') and contains(@class,'ConstructiveTrust')]")
            public static WebElement DisclosureDetailsSummary_ConstructiveTrust;

// ... the pattern continues for other locators

            @FindBy(css = "span.pairRight.fieldspan_LBG_HA_CustomerDetailsID a")
            public static WebElement cutomerId;

            @FindBy(xpath = "//*[text()='X']//parent::a")
            public static WebElement alertIDLink;

            @FindBy(xpath = "//span[contains(@class,'icon-arrow-left')]")
            public static WebElement navigateBack;

            @FindBy(xpath = "//*[@class='cs-heading-navigation']//h1")
            public static WebElement getAlertTitle;

            @FindBy(xpath = "//a[text()='Disclosure Details']")
            public static WebElement disclosureHeader;


                @FindBy(xpath = "//a[text()='Company Name Details']")
                public static WebElement companyNameDts;

                @FindBy(xpath = "//a[text()='Transactions']")
                public static WebElement transationDtlsHeader;

                @FindBy(xpath = "//a[contains(@title,'Customer ID')]")
                public static WebElement customerIDLink;

                @FindBy(xpath = "//a[text()='Historic Customer Details']")
                public static WebElement historicCustomerDtls;

                @FindBy(xpath = "//a[contains(@title,'FID')]")
                public static WebElement FIDlink;

                @FindBy(xpath = "//a[contains(@title,'Account Number')]")
                public static WebElement accoutnIDLink;

                @FindBy(xpath = "//a[text()='Historic Account Details']")
                public static WebElement historicAcntDtls;

                @FindBy(xpath = "//a[text()='Historic Alert']")
                public static WebElement historicAlert;

                @FindBy(xpath = "//input[contains(@id,'CompanyName')]")
                public static WebElement companyName;

                @FindBy(xpath = "//input[contains(@id,'Forename')]")
                public static WebElement foreName;

                @FindBy(xpath = "//input[contains(@id,'Lastname')]")
                public static WebElement lastName;

                @FindBy(xpath = "//table[@id='LBG_HA_HistoricAlertAccount_list']")
                public static WebElement historicAlertList;









            }