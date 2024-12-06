package com.netreveal.pages.projectSpecific.lbgProject;

//import commonFunctions.Common;
import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.By;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;
public class CounterPartiesPage extends CommonNetRevealPage<HomePage> {
    //SearchPage
        @FindBy(xpath = "//input[contains(@id,'SearchCounterparties')]")
        public static WebElement input_Counterparty_ID;

        @FindBy(id = "LBG_EIM_SearchCounterparties__EIM_Counterparty_Name_1")
        public static WebElement input_Counterparty_Name;

        @FindBy(xpath = "//p[@id='ab-notification-description']")
        public static WebElement label_msg;

        @FindBy(id = "LBG_EIM_MatchingCounterparties_sort0")
        public static WebElement tablecell_ID;

        @FindBy(xpath = "//a[contains(@title,'Name')]")
        public static WebElement tablecell_Name;

        @FindBy(xpath = "//label[text()='Select Row']")
        public static WebElement table_column_checkBox;

        @FindBy(xpath = "//td[contains(@class,'IsMain')]")
        public static WebElement table_IsMain;

        @FindBy(xpath = "//td[contains(@class,'LinkedAs')]")
        public static WebElement table_LinkedAs;

        @FindBy(xpath = "//a[text()='Counterparties'][@data-toggle='tab']")
        public static WebElement tab_CounterParty;

        @FindBy(xpath = "//a[contains(text(),'12 Month')]")
        public static WebElement tab_12MonthDashboard;

        @FindBy(xpath = "//a[text()='Subjects']")
        public static WebElement tab_subject;

        @FindBy(xpath = "//a[text()='Alerts']")
        public static WebElement tab_Alert;

        @FindBy(xpath = "//img[@alt='Link Counterparty']")
        public static WebElement img_linkCounterParty;

        @FindBy(xpath = "//img[@alt='Link existing counterparty']")
        public static WebElement img_linkExistingCP;

        @FindBy(xpath = "//img[@alt='Link To Current Case']")
        public static WebElement img_linkCurrentCase;

        @FindBy(xpath = "//img[@alt='Link to Current Alert']")
        public static WebElement img_linkToCurrentAlert;

        @FindBy(xpath = "(//img[@alt='Create New Case'])[2]")
        public static WebElement img_createCaseOnAssociatedCP;

        @FindBy(xpath = "//img[@alt='Create Alert on selected Counterparties']")
        public static WebElement img_createAlertOnAssociatedCP;

        @FindBy(css = ".ab-icon.ab-icon-arrow-left")
        public static WebElement btn_back;

        @FindBy(xpath = "//a[@title='Create an Alert on this counterparty']")
        public static WebElement btn_CreateAlertOnCounterparty;

        @FindBy(id = "EIM__CounterpartyDetails_Subjectstab")
        public static WebElement subjectTabCP;

        @FindBy(xpath = "//*[contains(@id,'Subjects_LinkExistingCounterparty') and @class='iconbutton right']")
        public static WebElement linkCP;

        @FindBy(xpath = "//*[@id='LBG_EIM_Counterparty_SupAttrs_Static_1' and @title='Expand']")
        public static WebElement supplementaryAttributeExpand;

        @FindBy(name = "COUNTRY_OF_RESIDENCE")
        public static WebElement dropdown_Country;

        @FindBy(xpath = "(//*[contains(@title,'Select Counterparty')])[1]")
        public static WebElement select_CPName;

        @FindBy(xpath = "(//*[contains(@title,'Select Counterparty')])[1]/*")
        public static WebElement getCPName;

        public static String verifyAssosiatedCP = "//*[contains(@id,'outerSectionLBG_EIM__CounterpartyDetails_LinkedCounterparties')]//*[text()='X']";

        @FindBy(xpath = "//*[contains(text(),'System Error')]")
        public static WebElement counterPartyErrorText;

        @FindBy(xpath = "//*[@title='Unlink associated counterparty']")
        public static WebElement unlinkCP;

        public static String moveToCPName = "//table[contains(@id,'MatchingCounterparties')]//tr[X]//td[contains(@class,'Counterparty_Name')]";

        public static String selectCPNameFromTable = "//table[contains(@id,'MatchingCounterparties')]//tr[X]//td[contains(@class,'Counterparty_Name')]/a";

        @FindBy(xpath = "(//label[contains(@for,'checkedRow')])[1]")
        public static WebElement selectCPcheckbox;

        @FindBy(xpath = "//img[@alt='Create Alert on selected Counterparties']")
        public static WebElement createAlertOnSelectedCP;

        @FindBy(xpath = "//img[@alt='Create New Case']")
        public static WebElement createCaseOnSelectedCP;

}
