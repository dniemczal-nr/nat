package com.netreveal.pages.projectSpecific.lbgProject;

//import commonFunctions.Common;
import org.openqa.selenium.By;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
public class CounterPartiesPage extends Common {
    //SearchPage
    public static By input_Counterparty_ID   =By.xpath("//input[contains(@id,'SearchCounterparties')]");
    public static By input_Counterparty_Name =By.id("LBG_EIM_SearchCounterparties__EIM_Counterparty_Name_1");
   
    public static By  label_msg               = By.xpath("//p[@id='ab-notification-description']");
    public static By  tablecell_ID            = By.id("LBG_EIM_MatchingCounterparties_sort0");
    public static By  tablecell_Name          = By.xpath("//a[contains(@title,'Name')]");
    public static By  table_column_checkBox   = By.xpath("//label[text()='Select Row']");
    public static By  table_IsMain             =By.xpath("//td[contains(@class,'IsMain')]");
    public static By  table_LinkedAs           =By.xpath("//td[contains(@class,'LinkedAs')]");
    
    public static By tab_CounterParty        =By.xpath("//a[text()='Counterparties'][@data-toggle='tab']");
    public static By tab_12MonthDashboard    =By.xpath("//a[contains(text(),'12 Month')]");
    public static By tab_subject             =By.xpath("//a[text()='Subjects']");  
    public static By tab_Alert =By.xpath("//a[text()='Alerts']");

    public static By img_linkCounterParty    =By.xpath("//img[@alt='Link Counterparty']");
    public static By img_linkExistingCP      =By.xpath("//img[@alt='Link existing counterparty']");
    public static By img_linkCurrentCase     =By.xpath("//img[@alt='Link To Current Case']");
    public static By img_linkToCurrentAlert  =By.xpath("//img[@alt='Link to Current Alert']");
    public static By img_createCaseOnAssociatedCP =By.xpath("(//img[@alt='Create New Case'])[2]");
    public static By img_createAlertOnAssociatedCP =By.xpath("//img[@alt='Create Alert on selected Counterparties']");
    
    public static By btn_back                      =By.cssSelector(".ab-icon.ab-icon-arrow-left");
    public static By btn_CreateAlertOnCounterparty=By.xpath("//a[@title='Create an Alert on this counterparty']");
    public static By subjectTabCP = By.id("EIM__CounterpartyDetails_Subjectstab");
	public static By linkCP	= By.xpath("//*[contains(@id,'Subjects_LinkExistingCounterparty') and @class='iconbutton right']");
	public static By supplementaryAttributeExpand = By.xpath("//*[@id='LBG_EIM_Counterparty_SupAttrs_Static_1' and @title='Expand']");
	public static By dropdown_Country = By.name("COUNTRY_OF_RESIDENCE");
	public static By select_CPName = By.xpath("(//*[contains(@title,'Select Counterparty')])[1]");
	public static By getCPName= By.xpath("(//*[contains(@title,'Select Counterparty')])[1]/*");
	public static String verifyAssosiatedCP = "//*[contains(@id,'outerSectionLBG_EIM__CounterpartyDetails_LinkedCounterparties')]//*[text()='X']";
    public static By counterPartyErrorText = By.xpath("//*[contains(text(),'System Error')]");
	public static By unlinkCP = By.xpath("//*[@title='Unlink associated counterparty']");
	public static String moveToCPName= "//table[contains(@id,'MatchingCounterparties')]//tr[X]//td[contains(@class,'Counterparty_Name')]";
	public static String selectCPNameFromTable= "//table[contains(@id,'MatchingCounterparties')]//tr[X]//td[contains(@class,'Counterparty_Name')]/a";
	public static By selectCPcheckbox=By.xpath("(//label[contains(@for,'checkedRow')])[1]");
	public static By createAlertOnSelectedCP=By.xpath("//img[@alt='Create Alert on selected Counterparties']");
	public static By createCaseOnSelectedCP=By.xpath("//img[@alt='Create New Case']");

}
