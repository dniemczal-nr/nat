package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertNotSame;
import static org.junit.Assert.fail;

import java.io.File; //added by BAE
import java.io.FileInputStream; //added by BAE
import java.io.IOException; //added by BAE
import java.io.InputStream; //added by BAE
import java.text.ParseException; //added by BAE
import java.time.Duration;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import com.netreveal.glue.projectSpecific.lbgProject.testData.JsonHandling;
import com.netreveal.glue.projectSpecific.lbgProject.testData.TestData;
import io.qameta.allure.Allure;
import org.openqa.selenium.By; //added by BAE
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys; //added by BAE
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions; //added by BAE
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import junit.framework.Assert;
import com.fasterxml.jackson.core.type.TypeReference; //added by BAE
import com.fasterxml.jackson.databind.DeserializationFeature; //added By BAE
import com.fasterxml.jackson.databind.ObjectMapper; //added By BAE
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class AssociatedPartiesComponents extends Common {
    public static String case_ID = "";

    @When("^VerifyCoreAttributesInputFields$")
    public void VerifyCoreAttributesInputFields() throws InterruptedException {
        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_CoreAttributes)) {
            Element.click(AssociatedPartiesPage.plusbutton_CoreAttributes, "CoreAttributes plus");
        }
        Element.IsPresent(AssociatedPartiesPage.input_Associated_PartyName, "Associated_PartyName field");
        Element.IsPresent(AssociatedPartiesPage.input_Tax_Number, "Tax_Number field");
        Element.IsPresent(AssociatedPartiesPage.input_Occupation, "Occupation field");
        Element.IsPresent(AssociatedPartiesPage.input_Primary_Activity, "Primary_Activity field");

    }

    @When("^VerifySupplementaryAttributesInputFields$")
    public void VerifySupplementaryAttributesInputFields() throws InterruptedException {

        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_SupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes,
                    "plusbutton_SupplementaryAttributes ");
        }

        Element.IsPresent(AssociatedPartiesPage.input_Associated_Party_Type, "Associated_Party_Type field");
        Element.IsPresent(AssociatedPartiesPage.input_Category, "Category field");
        Element.IsPresent(AssociatedPartiesPage.input_Source, "Source field");

    }

    @When("^VerifyCDDKYCRiskAttributesInputFields$")
    public void VerifyCDDKYCRiskAttributesInputFields() throws InterruptedException {
        Element.javaScriptClick(CustomersPage.subjectTab, "Subjects");
        Element.click(CustomersPage.summaryTab, "Summary Tab");
        Element.click(AssociatedPartiesPage.associatedInformationTab, "AssociatedInformationTab Tab");
        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_CDDKYCRiskAttributes)) {
            Element.click(AssociatedPartiesPage.plusbutton_CDDKYCRiskAttributes, "plusbutton CDDKYCRiskAttributes");
        }
        Element.IsPresent(AssociatedPartiesPage.dropdown_PEP, "PEP field");
        Element.IsPresent(AssociatedPartiesPage.input_Sanctioned, "Sanctioned field");
        Element.IsPresent(AssociatedPartiesPage.input_On_Other_Watch_List, "On_Other_Watch_List field");
        Element.IsPresent(AssociatedPartiesPage.input_Bankrupt, "Bankrupt field");

    }

    @Then("^VerifyClearAndSearchButton$")
    public void VerifyClearAndSearchButton() throws InterruptedException {
        if (Element.IsDisplayed(AssociatedPartiesPage.button_Clear)
                && Element.IsDisplayed(AssociatedPartiesPage.button_Search)) {

            Allure.step("Clear and Search buttons are shown to the user");
            // CRAFT_Report.LogInfo("Verify that Clear and Search buttons are shown","Clear
            // and Search buttons are shown to the user", Status.PASS);
        } else {

            fail("Clear and Search buttons are not shown to the user");
            // CRAFT_Report.LogInfo("Verify that Clear and Search buttons are shown","Clear
            // and Search buttons are not shown to the user", Status.FAIL);

        }
    }

//Below method is modified by BAE for testdata
    @When("^CreatePersonalAssociatedParty \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreatePersonalAssociatedParty(String AssociatedPartyTitle, String AssociatedPartyFirstName,
            String AssociatedPartyMiddleName, String AssociatedPartyLastName, String AssociatedPartySuffix,
            String AssociatedPartyGender, String AssociatedPartyCategory, String AssociatedPartyOccupation,
            String AssociatedPartyNationality, String AssociatedPartyCountryResidense, String AssociatedPartyTaxNo,
            String AssociatedPartyDOB) {
        // *[contains(@id,'CreateAssociatedParty')]/img[contains(@src,'.gif')]

        // Element.click(AssociatedPartiesPage.option_Personal_Associated_Party1,
        // "Create New Associated Party Icon");

        // Element.MouseOver(AssociatedPartiesPage.button_Create_New_AssociatedPArty3,
        // "Create New Associated Party Icon");
        // Element.click(AssociatedPartiesPage.option_Personal_Associated_Party1,
        // "Corporate Associated Party");

        /*
         * WebElement we=driver.findElement(AssociatedPartiesPage.
         * button_Create_New_AssociatedPArty1); String mouseOverScript =
         * "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}"
         * ; ((JavascriptExecutor) driver).executeScript(mouseOverScript,we);
         *
         * WebElement we1=driver.findElement(AssociatedPartiesPage.
         * option_Personal_Associated_Party1); ((JavascriptExecutor)
         * driver).executeScript(mouseOverScript,we1);
         * ((JavascriptExecutor)driver).executeScript("arguments[0].click();",we1);
         */

        // Element.click(AssociatedPartiesPage.option_Personal_Associated_Party,
        // "Personal Associated Party");

        Element.IsPresent(AssociatedPartiesPage.input_Title, "Title");
        Element.IsPresent(AssociatedPartiesPage.input_FirstName, "Associated Party FirstName");
        Element.IsPresent(AssociatedPartiesPage.input_MiddleName, "Associated Party MiddleName");
        Element.IsPresentAndMandatory(AssociatedPartiesPage.input_LastName, "Associated Party LastName");
        Element.IsPresent(AssociatedPartiesPage.input_Suffix, "Associated Party Suffix");
        Element.IsPresent(AssociatedPartiesPage.dropdown_Gender, "Associated Party Gender");
        Element.IsPresent(AssociatedPartiesPage.dropdown_category, "Associated Party category");
        Element.IsPresent(AssociatedPartiesPage.input_AssociatedPartyOccupation, "Associated Party Occupation");
        Element.IsPresent(AssociatedPartiesPage.dropdown_Nationality, "Associated Party Nationality");
        Element.IsPresent(AssociatedPartiesPage.dropdown_CountryResidense, "Associated Party CountryResidense");
        Element.IsPresent(AssociatedPartiesPage.input_AssociatedParty_TaxNumber, "Associated Party TAX number");
        Element.IsPresent(AssociatedPartiesPage.input_AssociatedParty_DOB, "Associated Party DOB");

        Element.enterText(AssociatedPartiesPage.input_Title, "Associated Party Title", AssociatedPartyTitle);
        Element.enterText(AssociatedPartiesPage.input_FirstName, "Associated Party FirstName",
                AssociatedPartyFirstName);
        Element.enterText(AssociatedPartiesPage.input_MiddleName, "Associated Party MiddleName",
                AssociatedPartyMiddleName);
        Element.enterText(AssociatedPartiesPage.input_LastName, "Associated Party LastName", AssociatedPartyLastName);
        Constants.AssociatedPartyName = AssociatedPartyFirstName + " " + AssociatedPartyLastName;
        Element.enterText(AssociatedPartiesPage.input_Suffix, "Associated Party Suffix", AssociatedPartySuffix);
        Element.select(AssociatedPartiesPage.dropdown_Gender, "Associated Party Gender", AssociatedPartyGender);
        Element.select(AssociatedPartiesPage.dropdown_category, "Associated Party category", AssociatedPartyCategory);
        Element.enterText(AssociatedPartiesPage.input_AssociatedPartyOccupation, "Associated Party Occupation",
                AssociatedPartyOccupation);
        System.out.println("Occupation:" + AssociatedPartyOccupation);
        Element.select(AssociatedPartiesPage.dropdown_Nationality, "Associated Party Nationality",
                AssociatedPartyNationality);
        Element.select(AssociatedPartiesPage.dropdown_CountryResidense, "Associated Party CountryResidense",
                AssociatedPartyCountryResidense);
        String a = String.valueOf(System.currentTimeMillis());
        Constants.TaxNo = a;
        Element.enterText(AssociatedPartiesPage.input_AssociatedParty_TaxNumber, "Associated Party TAX number", a);
        Element.enterText(AssociatedPartiesPage.input_AssociatedParty_DOB, "Associated Party DOB", AssociatedPartyDOB);
        Actions actions = new Actions(driver);
        actions.sendKeys(Keys.TAB).build().perform();

        Element.click(AssociatedPartiesPage.button_Save, "Save button");
    }

    // New Function added by BAE for multiple personal associated parties creation
    @When("^CreatePersonalAssociatedPartyTestData \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")

    public String CreatePersonalAssociatedPartyTestData(String AssociatedPartyFirstName, String AssociatedPartyLastName,
            String AssociatedPartyTaxNumber, String AssociatedPartyCategory, String AssociatedPartyOccupation) {
        for (int i = 1; i < 5; i++) {
            Element.click(AssociatedPartiesPage.imgbutton_CreateAssociatedParty, "Create Associated Party");
            Element.javaScriptClick(AssociatedPartiesPage.option_PersonalAssociatedParty,
                    "Create Personal Associated Party");
            Element.enterText(AssociatedPartiesPage.input_FirstName, "Associated Party FirstName",
                    AssociatedPartyFirstName);
            Element.enterText(AssociatedPartiesPage.input_LastName, "Associated Party LastName",
                    AssociatedPartyLastName + i);
            Element.select(AssociatedPartiesPage.dropdown_category, "Associated Party category",
                    AssociatedPartyCategory);
            Element.enterText(AssociatedPartiesPage.input_AssociatedPartyOccupation, "Associated Party Occupation",
                    AssociatedPartyOccupation);
            Element.enterText(AssociatedPartiesPage.input_AssociatedParty_TaxNumber, "Associated Party TAX number",
                    AssociatedPartyTaxNumber);
            Constants.TaxNo = AssociatedPartyTaxNumber;
            Element.click(AssociatedPartiesPage.button_Save, "Save button");
        }

        return Constants.TaxNo;
    }

    // New Function added by BAE for updating associated parties with additional
    // details
    @When("^UpdatePersonalAssociatedParty \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void updatepersonalassociatedparty(String AssociatedPartySource, String AssociatedPartyPEP,
            String AssociatedPartySanctioned, String AssociatedPartyOnWatchList, String AssociatedPartyBankrupt)
            throws Throwable {
        System.out.println(Constants.TaxNo);
        Element.click(By.id("LBG_EIM_SearchAssociatedPartiestab"), "Search for Associated Parties");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                Constants.AssociatedPartyName);
        Element.enterText(AssociatedPartiesPage.input_Tax_Number, "Tax Number", Constants.TaxNo);
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        List<WebElement> tablerow = driver.findElements(AssociatedPartiesPage.tablerow_AssociatedParties);
        System.out.println(tablerow.size());
        Element.verifyText(AssociatedPartiesPage.table_Cell_TaxNumber, "Tax Number", Constants.TaxNo);
        boolean val = false;
        WebElement newEle;
        int x;
        for (int i = 0; i < tablerow.size(); i++) {
            x = i + 1;
            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                    val = newEle.isDisplayed();
                } catch (Exception e) {
                    val = false;
                    System.out.println("in val exec " + i);
                    e.printStackTrace();
                }

                if (val) {
                    System.out.println("Ispresent");
                }

            } catch (Exception e) {
                System.out.println("inside exec " + i);
                e.printStackTrace();
            }

            if (!val) {
                Element.click((By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")), "Associated Party Name");
                break;
            }
        }
//		Element.IsPresent(AssociatedPartiesPage.button_CDDKYC_Save, "Save CDD/KYC Risk Factors");
        Element.enterText(AssociatedPartiesPage.input_Source_Of_Funds, "Source Of Funds", AssociatedPartySource);
        Element.click(AssociatedPartiesPage.imgbutton_PEP, "PEP");
        Element.select(AssociatedPartiesPage.dropdown_PEP, "PEP", AssociatedPartyPEP);
        Element.click(AssociatedPartiesPage.button_PEP_Save, "Save PEP");
        Element.click(AssociatedPartiesPage.imgbutton_On_Other_Watch_List, "On Other Watch List");
        Element.select(AssociatedPartiesPage.dropdown_On_Other_Watch_List, "On Other Watch List",
                AssociatedPartyOnWatchList);
        Element.click(AssociatedPartiesPage.button_OnWatchList_Save, "Save On Other Watch List");
        Element.click(AssociatedPartiesPage.imgbutton_Sanctioned, "Sanctioned");
        Element.select(AssociatedPartiesPage.dropdown_Sanctioned, "Sanctioned", AssociatedPartySanctioned);
        Element.click(AssociatedPartiesPage.button_Sanctioned_Save, "Save Sanctioned");
        Element.select(AssociatedPartiesPage.dropdown_Bankrupt, "Bankrupt", AssociatedPartyBankrupt);
        Element.click(AssociatedPartiesPage.button_CDDKYC_Save, "Save CDD/KYC Risk Factors");
    }

    // new method added by BAE for test data
    @When("^VerifyAssociatedPartyCreation \"([^\"]*)\"$")
    public String verifyassociatedpartycreation(String SuccessMessage) throws Throwable {
        Element.verifyText(AssociatedPartiesPage.label_Sucess_Message, "Verify Associated Party creation",
                SuccessMessage);
        String header_text = Element.getText(AssociatedPartiesPage.header_text);
        String[] s1 = header_text.split(":");
        Constants.AssociatedPartyName = s1[2];
        return Constants.AssociatedPartyName;
    }

    // New Function added by BAE for creating JSON file & adding data
    @When("^SendPersonalAssociatedPartyDataToJson$")
    public void SendPersonalAssociatedPartyDataToJson() throws Throwable {
        try {
        System.out.println(Constants.AssociatedPartyName);
        String AssociatedPartyFirstName = Constants.AssociatedPartyName.split(" ")[1];
        String AssociatedPartyLastName = Constants.AssociatedPartyName.split(" ")[2];
        String AssociatedPartyName = AssociatedPartyFirstName + " " + AssociatedPartyLastName;
        System.out.println("Name:" + AssociatedPartyName);
//		System.out.println("LName: " + AssociatedPartyLastName);

//		Capture data in json file
        ObjectMapper mapper = new ObjectMapper();
        TestData td = new TestData();
        td.setAssociatedPartyName(AssociatedPartyName);
        td.setAssociatedPartyFirstName(AssociatedPartyFirstName);
        td.setAssociatedPartyLastName(AssociatedPartyLastName);
        td.setAssociatedPartyTaxNumber("123123");
        mapper.writeValue(new File(
                "C:\\LBGAutomationPack_08Nov\\lbg-test\\src\\test\\resources\\testDataResources\\TestData.json"), td);

        } catch (Exception e) {
            // TODO: handle exception
        }
        }

    // New Function added by BAE for reading data from JSON file
    @When("^ReadPersonalAssociatedPartyDataFromJson$")
    public void ReadPersonalAssociatedPartyDataFromJson() throws Throwable {
        JsonHandling.readJSON();

//		ObjectMapper mapper = new ObjectMapper();
//		mapper.configure(DeserializationFeature.ACCEPT_SINGLE_VALUE_AS_ARRAY, true);
////		Read data from json file
//		InputStream inputStream = new FileInputStream(new File("C:\\LBGNewAutomationPkg_29Jul\\NetReveal8.2\\src\\test\\resources\\testDataResources\\TestData.json"));
//		TypeReference<List<TestData>> typeReference = new TypeReference<List<TestData>>() {};
//		List<TestData> testdata = mapper.readValue(inputStream, typeReference);
//		for(TestData td : testdata)
//		{
//		System.out.println("Associated Party:"+td.getAssociatedPartyName()+" "+"First Name:"+td.getAssociatedPartyFirstName()+" "+"Last Name:"+td.getAssociatedPartyLastName());
//		String Party_Name=(String) td.get("associatedPartyName");
//		}
////		return AssociatedPartyName;
//		inputStream.close();
//		TestData test_data = FileReaderManager.getInstance().getJsonReader().getAssociatedPartyDetails();
//		test_data.associatedPartyName;

    }

//Below method is modified by BAE for testdata

    @When("^CreateCorporateAssociatedParty \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")

//	public void CreateCorporatelAssociatedParty(String AssociatedPartyCompanyName,
//			String AssociatedPartyPrimaryActivity, String CountyIncorporation, String DateOfInCorporation,
    // String AssociatedPartyCategory, String RegistrationNumber, String
    // SecondaryActivity, String VATNumber) {
    // *[contains(@id,'CreateAssociatedParty')]/img[contains(@src,'.gif')]
    /*
     * Actions actions = new Actions(driver); WebElement
     * closed=driver.findElement(AssociatedPartiesPage.
     * button_Create_New_AssociatedPArty);
     * actions.moveToElement(closed).build().perform();
     */
    // Element.MouseOver(AssociatedPartiesPage.button_Create_New_AssociatedPArty,
    // "Create New Associated Party Icon");
    // Element.click(AssociatedPartiesPage.option_Corporate_Associated_Party,
    // "Corporate Associated Party");
    /***
     * Verify Verify that the fields listed below are shown in the New Associated
     * Party (Corporate) screen Name (Mandatory, highlighted in yellow) Tax Number
     * Primary activity Country of Incorporation Date of Incorporation Category
     * Registration number Secondary Activity VAT number
     ********************************************************************************************/
    // Element.IsPresentAndMandatory(AssociatedPartiesPage.input_CompanyName,
    // "Associated Party CompanyName");
    // Element.IsPresent(AssociatedPartiesPage.input_AssociatedParty_TaxNumber,
    // "Associated Party TAX number");
    // Element.IsPresent(AssociatedPartiesPage.input_AssociatedPartyPrimaryActivity,
    // "Associated Party PrimaryActivity");
    // Element.IsPresent(AssociatedPartiesPage.dropdown_CountryofIncorporation,
    // "Associated Party CountryofIncorporation");
    // Element.IsPresent(AssociatedPartiesPage.dropdown_category, "Associated Party
    // category");
    // Element.IsPresent(AssociatedPartiesPage.input_RegisterationNumber,
    // "Associated Party RegisterationNumber");
    // Element.IsPresent(AssociatedPartiesPage.input_SecondaryActivity, "Associated
    // Party SecondaryActivity");
    // Element.IsPresent(AssociatedPartiesPage.input_VAT_Number, "Associated Party
    // VAT_Number");

    public String CreateCorporateAssociatedParty(String AssociatedPartyCompanyName, String AssociatedPartyTaxNumber,
            String AssociatedPartyCategory, String AssociatedPartyPrimaryActvity) {

        for (int i = 1; i < 5; i++) {
            Element.click(AssociatedPartiesPage.imgbutton_CreateAssociatedParty, "Create Associated Party");
            Element.javaScriptClick(AssociatedPartiesPage.option_CorporateAssociatedParty,
                    "Create Corporate Associated Party");

            Element.enterText(AssociatedPartiesPage.input_CompanyName, "Associated Party CompanyName",
                    AssociatedPartyCompanyName + i);
            // String a = String.valueOf(System.currentTimeMillis());
            // System.out.println(a);
            Element.enterText(AssociatedPartiesPage.input_AssociatedParty_TaxNumber, "Associated Party TAX number",
                    AssociatedPartyTaxNumber);
            Constants.TaxNo = AssociatedPartyTaxNumber;
            Element.enterText(AssociatedPartiesPage.input_AssociatedPartyPrimaryActivity,
                    "Associated Party PrimaryActivity", AssociatedPartyPrimaryActvity);
            // Element.select(AssociatedPartiesPage.dropdown_CountryofIncorporation,
            // "Associated Party CountryofIncorporation",
            // CountyIncorporation);
            // *[@name='DATEOFINCORPORATION' and contains(@id,'AssociatedParty')]
            // Element.enterText(AssociatedPartiesPage.input_DateOfIncorporation,
            // "Associated Party DateOfIncorporation",
            // DateOfInCorporation);
            Element.select(AssociatedPartiesPage.dropdown_category, "Associated Party category",
                    AssociatedPartyCategory);

            // Element.enterText(AssociatedPartiesPage.input_RegisterationNumber,
            // "Associated Party RegisterationNumber",
            // RegistrationNumber);
            // Element.enterText(AssociatedPartiesPage.input_SecondaryActivity, "Associated
            // Party SecondaryActivity",
//	SecondaryActivity);
            // Element.enterText(AssociatedPartiesPage.input_VAT_Number, "Associated Party
            // VAT_Number", VATNumber);
            Element.click(AssociatedPartiesPage.button_Save, "Save button");
        }
        // Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        // Element.enterText(AssociatedPartiesPage.input_Tax_Number, "Tax Number", a);
        // Element.click(AssociatedPartiesPage.button_Search, "search");
        // List<WebElement> tablerow =
        // driver.findElements(AssociatedPartiesPage.tablerow_AssociatedParties);
        // System.out.println(tablerow.size());
        // Element.verifyText(AssociatedPartiesPage.table_Cell_TaxNumber, "Tax Number",
        // a);
        return Constants.TaxNo;
    }

    // New Function added by BAE for creating multiple corporate associated parties
    // with same tax number
    @When("^UpdateCorporateAssociatedParty \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void updatecorporateassociatedparty(String AssociatedPartySource, String AssociatedPartySanctioned,
            String AssociatedPartyOnWatchList, String AssociatedPartyBankrupt) throws Throwable {
        System.out.println(Constants.TaxNo);
        Element.click(By.id("LBG_EIM_SearchAssociatedPartiestab"), "Search for Associated Parties");

        Element.enterText(AssociatedPartiesPage.input_Tax_Number, "Tax Number", Constants.TaxNo);
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        List<WebElement> tablerow = driver.findElements(AssociatedPartiesPage.tablerow_AssociatedParties);
        System.out.println(tablerow.size());
        Element.verifyText(AssociatedPartiesPage.table_Cell_TaxNumber, "Tax Number", Constants.TaxNo);
        boolean val = false;
        WebElement newEle;
        int x;
        for (int i = 0; i < tablerow.size(); i++) {
            x = i + 1;
            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                    val = newEle.isDisplayed();
                } catch (Exception e) {
                    val = false;
                    System.out.println("in val exec " + i);
                    e.printStackTrace();
                }

                if (val) {
                    System.out.println("Ispresent");
                }

            } catch (Exception e) {
                System.out.println("inside exec " + i);
                e.printStackTrace();
            }

            if (!val) {
                Element.click((By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")), "Associated Party Name");
                break;
            }
        }
//		Element.IsPresent(AssociatedPartiesPage.button_CDDKYC_Save, "Save CDD/KYC Risk Factors");
        Element.enterText(AssociatedPartiesPage.input_Source_Of_Funds, "Source Of Funds", AssociatedPartySource);
        Element.click(AssociatedPartiesPage.imgbutton_On_Other_Watch_List, "On Other Watch List");
        Element.select(AssociatedPartiesPage.dropdown_On_Other_Watch_List, "On Other Watch List",
                AssociatedPartyOnWatchList);
        Element.click(AssociatedPartiesPage.button_OnWatchList_Save, "Save On Other Watch List");
        Element.click(AssociatedPartiesPage.imgbutton_Sanctioned, "Sanctioned");
        Element.select(AssociatedPartiesPage.dropdown_Sanctioned, "Sanctioned", AssociatedPartySanctioned);
        Element.click(AssociatedPartiesPage.button_Sanctioned_Save, "Save Sanctioned");
        Element.select(AssociatedPartiesPage.dropdown_Bankrupt, "Bankrupt", AssociatedPartyBankrupt);
        Element.click(AssociatedPartiesPage.button_CDDKYC_Save, "Save CDD/KYC Risk Factors");
    }

    @When("^CreateNewPersonalAssociatedPartyWithExistingUserDetails \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewPersonalAssociatedPartyWithExistingUserDetails(String AssociatedPartyOccupation,
            String AssociatedPartyFirstName, String AssociatedPartyLastName, String AssociatedPartyDOB,
            String SuccessMessage) throws InterruptedException {
        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_SupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes,
                    "plusbutton_SupplementaryAttributes ");
        }
        Element.enterText(AssociatedPartiesPage.input_Occupation, "Associated Party Occupation",
                AssociatedPartyOccupation);
        Element.select(AssociatedPartiesPage.dropdown_Associated_Party_Type, "Associated Party Type", "Personal");
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        String associated_Party_Name = Element.getText(AssociatedPartiesPage.table_cell_Name);
        String[] name = associated_Party_Name.split(" ");
        String expected_last_name = name[1];
        Element.click(AssociatedPartiesPage.button_Copy, "Copy button");
        Element.IsPresent(AssociatedPartiesPage.label_Personal_Associated_Party_popup,
                "Personal_Associated_Party_popup");
        String actual_last_name = Element.getTextByValue(AssociatedPartiesPage.input_LastName);

        if (expected_last_name.equals(actual_last_name)) {

            Allure.step(
                    "The New Associated Party (Personal) pop-up is displayed with the personal associated party selected in the previous step to the user");
            // CRAFT_Report.LogInfo("verify that the New Associated Party (Personal) pop-up
            // is displayed with the personal associated party selected in the step
            // above","The New Associated Party (Personal) pop-up is displayed with the
            // personal associated party selected in the previous step to the user",
            // Status.PASS);
        } else {

            fail("The New Associated Party (Personal) pop-up is not displayed with the personal associated party selected in the previous step to the user");
            // CRAFT_Report.LogInfo("verify that the New Associated Party (Personal) pop-up
            // is displayed with the personal associated party selected in the step
            // above","The New Associated Party (Personal) pop-up is not displayed with the
            // personal associated party selected in the previous step to the user",
            // Status.FAIL);
        }

        Element.enterText(AssociatedPartiesPage.input_FirstName, "Associated Party FirstName",
                AssociatedPartyFirstName);
        Element.enterText(AssociatedPartiesPage.input_LastName, "Associated Party LastName", AssociatedPartyLastName);
        Element.enterText(AssociatedPartiesPage.input_AssociatedParty_DOB, "Associated Party DOB", AssociatedPartyDOB);
        Element.click(AssociatedPartiesPage.button_Save, "Save button");
        String actual_sucess_message = Element.getText(AssociatedPartiesPage.label_Sucess_Message).trim();
        if (actual_sucess_message.equals(SuccessMessage)) {

            Allure.step("The New Associated Party created with sucess message:");
            // CRAFT_Report.LogInfo("verify new associated party creation","The New
            // Associated Party created with sucess message:"+actual_sucess_message,
            // Status.PASS);
        } else {
            fail("The New Associated Party not created");
            // CRAFT_Report.LogInfo("verify new associated party creation","The New
            // Associated Party not created ", Status.FAIL);
        }
    }

    @When("^CreateNewCorporateAssociatedPartyWithExistingUserDetails \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCorporateAssociatedPartyWithExistingUserDetails(String AssociatedPartyPrimaryActivity,
            String AssociatedPartyCompanyName, String SuccessMessage) throws InterruptedException {

        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_SupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes,
                    "plusbutton_SupplementaryAttributes ");
        }
        Element.enterText(AssociatedPartiesPage.input_Primary_Activity, "Associated Party Primary Activity",
                AssociatedPartyPrimaryActivity);
        Element.select(AssociatedPartiesPage.dropdown_Associated_Party_Type, "Associated Party Type", "Corporate");
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        String expected_name = Element.getText(AssociatedPartiesPage.table_cell_Name);

        Element.click(AssociatedPartiesPage.button_Copy, "Copy button");
        Element.IsPresent(AssociatedPartiesPage.label_Corporate_Associated_Party_popup,
                "Corporate Associated Party popup");
        String actual_last_name = Element.getTextByValue(AssociatedPartiesPage.input_CompanyName);

        if (expected_name.equals(actual_last_name)) {
            Allure.step(
                    "The New Associated Party (Personal) pop-up is displayed with the personal associated party selected in the previous step to the user");
            // CRAFT_Report.LogInfo("verify that the New Associated Party (Corporate) pop-up
            // is displayed with the personal associated party selected in the step
            // above","The New Associated Party (Personal) pop-up is displayed with the
            // personal associated party selected in the previous step to the user",
            // Status.PASS);
        } else {
            fail("The New Associated Party (Personal) pop-up is not displayed with the personal associated party selected in the previous step to the user");
            // CRAFT_Report.LogInfo("verify that the New Associated Party (Corporate) pop-up
            // is displayed with the personal associated party selected in the step
            // above","The New Associated Party (Personal) pop-up is not displayed with the
            // personal associated party selected in the previous step to the user",
            // Status.FAIL);
        }

        Element.enterText(AssociatedPartiesPage.input_CompanyName, "Associated Party Company Name",
                AssociatedPartyCompanyName);
        Element.click(AssociatedPartiesPage.button_Save, "Save button");
        String actual_sucess_message = Element.getText(AssociatedPartiesPage.label_Sucess_Message).trim();
        if (actual_sucess_message.equals(SuccessMessage)) {

            Allure.step("The New Associated Party created with sucess message");
            // CRAFT_Report.LogInfo("verify new associated party creation","The New
            // Associated Party created with sucess message:"+actual_sucess_message,
            // Status.PASS);
        } else {
            fail("The New Associated Party not created");

            // CRAFT_Report.LogInfo("verify new associated party creation","The New
            // Associated Party not created ", Status.FAIL);
        }
        driver.findElement(AssociatedPartiesPage.input_Associated_PartyName).sendKeys(AssociatedPartyCompanyName);
        driver.findElement(AssociatedPartiesPage.button_Search).click();
        driver.findElement(AssociatedPartiesPage.table_cell_Name).click();
        driver.findElement(AssociatedPartiesPage.button_Delete).click();

    }

//Below method is modified by BAE for testdata
    @When("^SearchByAssociatedPartyNameAndVerify \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchByAssociatedPartyNameAndVerify(String AssociatedPartyFirstName, String AssociatedPartyLastName)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Constants.AP_Details = true;
        JsonHandling.readJSON();
        String associatedPartyName=null;
        if(AssociatedPartyFirstName.equals("")) {
             associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                    + Constants.getAssociatedPartyLastName();
        }else {
         associatedPartyName = AssociatedPartyFirstName + " "
                + AssociatedPartyLastName;
        }
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                associatedPartyName);
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_cell_Name, associatedPartyName,
                "Associated Party Name", "Associated Party");
    }

    @When("^SearchAssociatedPartyByOccupation \"([^\\\"]*)\"$")
    public void SearchAssociatedPartyByOccupation(String AssociatedPartyOccupation) throws InterruptedException {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Occupation, "Associated Party Occupation",
                AssociatedPartyOccupation);
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_cell_occupation, AssociatedPartyOccupation,
                "Associated Party Occupation", "Associated Party");
    }

    @When("^SearchAssociatedPartyByPrimaryActivity \"([^\\\"]*)\"$")
    public void SearchAssociatedPartyByPrimaryActivity(String AssociatedPartyPrimaryActivity)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Primary_Activity, "Associated Party Primary Activity",
                AssociatedPartyPrimaryActivity);
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        Reusable.VerifySerachResultsInTableIgnoreCase(AssociatedPartiesPage.table_cell_PrimaryActivity,
                AssociatedPartyPrimaryActivity, "Associated Party Primary Activity", "Associated Party");
    }

    @When("^SearchAssociatedPartyByType \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchAssociatedPartyByType(String AssociatedPartyFirstName, String AssociatedPartyType)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                AssociatedPartyFirstName);
        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_SupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes, "Supplementary Attributes Plus");
        }
        Element.select(AssociatedPartiesPage.dropdown_Associated_Party_Type, "Associated Party Type",
                AssociatedPartyType);
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_cell_AssociatedPartyType, AssociatedPartyType,
                "Associated Party Type", "Associated Party");
    }

    @When("^SearchAssociatedPartyBySource \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchAssociatedPartyBySource(String AssociatedPartyFirstName, String AssociatedPartySource)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                AssociatedPartyFirstName);
        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_SupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes, "Supplementary Attributes Plus");
        }
        Element.enterText(AssociatedPartiesPage.input_Source, "Associated Party's Source", AssociatedPartySource);
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_cell_Source, AssociatedPartySource,
                "Associated Party Source", "Associated Party");
    }

    @When("^SearchAssociatedPartyByCategory \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchAssociatedPartyByCategory(String AssociatedPartyFirstName, String AssociatedPartyCategory)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                AssociatedPartyFirstName);
        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_SupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes, "Supplementary Attributes Plus");
        }
        Element.select(AssociatedPartiesPage.dropdown_search_category, "Associated Party Category",
                AssociatedPartyCategory);
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_cell_Category, AssociatedPartyCategory,
                "Associated Party Category", "Associated Party");
    }

    @When("^SearchAssociatedPartyByBankrupt \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchAssociatedPartyByBankrupt(String AssociatedPartyFirstName, String Bankrupt)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                AssociatedPartyFirstName);
        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_CDDKYCRiskAttributes1)) {
            Element.click(AssociatedPartiesPage.plusbutton_CDDKYCRiskAttributes1, "plusbutton CDDKYCRiskAttributes");
        }
        // Element.select(AssociatedPartiesPage.dropdown_Bankrupt, "Bankrupt",
        // Bankrupt); //commented by BAE
        Element.select(AssociatedPartiesPage.input_Bankrupt, "Bankrupt", Bankrupt); // added by BAE
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        if (!Element.IsDisplayed(AssociatedPartiesPage.table_cell_Bankrupt)) {
            Element.click(AssociatedPartiesPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(AssociatedPartiesPage.checkbox_Bankrupt, "Bankrupt");
            // //commented by BAE
            Element.javaScriptClick(AssociatedPartiesPage.checkbox_Bankrupt, "Bankrupt"); // added by BAE
        }
        Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_cell_Bankrupt, Bankrupt, "Bankrupt",
                "Associated Party");
    }

    @When("^SearchAssociatedPartyBySanctioned \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchAssociatedPartyBySanctioned(String AssociatedPartyFirstName, String SanctionedStatus)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                AssociatedPartyFirstName);
        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_CDDKYCRiskAttributes1)) {
            Element.click(AssociatedPartiesPage.plusbutton_CDDKYCRiskAttributes1, "plusbutton CDDKYCRiskAttributes");
        }
        // Element.select(AssociatedPartiesPage.dropdown_Sanctioned, "SanctionedStatus",
        // SanctionedStatus); //commented by BAE
        Element.select(AssociatedPartiesPage.input_Sanctioned, "SanctionedStatus", SanctionedStatus); // added by BAE
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        if (!Element.IsDisplayed(AssociatedPartiesPage.table_cell_Sanctioned)) {
            Element.click(AssociatedPartiesPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(AssociatedPartiesPage.checkbox_Sanctioned, "Sanctioned");
            // //commented by BAE
            Element.javaScriptClick(AssociatedPartiesPage.checkbox_Sanctioned, "Sanctioned"); // added by BAE
        }
        Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_cell_Sanctioned, SanctionedStatus,
                "Sanctioned Status", "Associated Party");
    }

    @When("^SearchAssociatedPartyByOnOtherWatchList \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchAssociatedPartyByOnOtherWatchList(String AssociatedPartyFirstName, String OnOtherWatchlist)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                AssociatedPartyFirstName);
        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_CDDKYCRiskAttributes1)) {
            Element.click(AssociatedPartiesPage.plusbutton_CDDKYCRiskAttributes1, "plusbutton CDDKYCRiskAttributes");
        }
        // Element.select(AssociatedPartiesPage.dropdown_On_Other_Watch_List, "On Other
        // Watch list", OnOtherWatchlist); //commented by BAE
        Element.select(AssociatedPartiesPage.input_On_Other_Watch_List, "On Other Watch list", OnOtherWatchlist); // added
                                                                                                                    // by
                                                                                                                    // BAE
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        if (!Element.IsDisplayed(AssociatedPartiesPage.table_cell_On_Other_Watchlist)) {
            Element.click(AssociatedPartiesPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(AssociatedPartiesPage.checkbox_On_Other_Watchlist,
            // "On_Other_Watchlist"); //commented by BAE
            Element.javaScriptClick(AssociatedPartiesPage.checkbox_On_Other_Watchlist, "On_Other_Watchlist"); // added
                                                                                                                // by
                                                                                                                // BAE
        }
        Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_cell_On_Other_Watchlist, OnOtherWatchlist,
                "On Other Watch list", "Associated Party");
    }

    @When("^SearchAssociatedPartyByPEP \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SearchAssociatedPartyByPEP(String AssociatedPartyFirstName, String PEPStatus)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");

        if (Element.IsDisplayed(AssociatedPartiesPage.plusbutton_CDDKYCRiskAttributes1)) {
            Element.click(AssociatedPartiesPage.plusbutton_CDDKYCRiskAttributes1, "plusbutton CDDKYCRiskAttributes");
        }
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                AssociatedPartyFirstName);
        // Element.select(AssociatedPartiesPage.dropdown_PEP, "PEP", PEPStatus);
        // //commented by BAE
        Element.select(AssociatedPartiesPage.input_PEP, "PEP", PEPStatus); // added by BAE
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        if (!Element.IsDisplayed(AssociatedPartiesPage.table_cell_PEP)) {
            Element.click(AssociatedPartiesPage.button_plus_minus_columns, "+/- Columns");
            // Element.check(AssociatedPartiesPage.checkbox_PEP, "PEP"); //commented by BAE
            Element.javaScriptClick(AssociatedPartiesPage.checkbox_PEP, "PEP"); // added by BAE
        }
        Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_cell_PEP, PEPStatus, "PEP Status",
                "Associated Party");
    }

//Below method is modified by BAE for testdata
    @When("^searchAssociatedPartyByTaxNumber \"([^\"]*)\"$")
    public void searchAssociatedPartyByTaxNumber(String AssociatedPartyTaxNo)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");

        if (!AssociatedPartyTaxNo.equals("")) {
            Element.enterText(AssociatedPartiesPage.input_Tax_Number, "Tax Number", AssociatedPartyTaxNo);
            Constants.TaxNo = AssociatedPartyTaxNo;
        } else {
            Constants.AP_Details = true;
            JsonHandling.readJSON();
            Element.enterText(AssociatedPartiesPage.input_Tax_Number, "Tax Number", Constants.getTaxNo());
            Constants.TaxNo = Constants.getTaxNo();
        }
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        if(!AssociatedPartyTaxNo.contains("%")) {
            Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_Cell_TaxNumber, Constants.TaxNo, "Tax Number",
                    "Associated Party");
        }
    }

    @When("^LinkAssociatedPartyToNewCase \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkAssociatedPartyToNewCase(String CaseType,String Consent) {

        WebElement we = driver.findElement(AssociatedPartiesPage.img_NewCase);

        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we);
        Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", "Automation Case");
        Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", CaseType);
        Element.click(CreateCasePage.button_Continue, "Click Continue");
        Element.select(CreateCasePage.ddn_consent, "Consent Type", Consent);

        Element.click(CreateCasePage.button_Save, "Click Save");
        Element.click(AllCasesPage.table_colum_Case_ID, "CaseDetails");
        String header_text = Element.getText(CreateCasePage.header_text);
        String[] s2 = header_text.split(":");
        Constants.case_ID = s2[2].replace(" ", "");
        System.out.println(Constants.case_ID);


    }

    @When("^SelectThreeAssociatedPartyFromSearchResult$")
    public void SelectThreeAssociatedPartyFromSearchResult() {
        List<WebElement> party_checkbox_list = Element.GetListOfAllElements(CustomersPage.table_column_checkBox);
        List<WebElement> party_name_ist = Element.GetListOfAllElements(AssociatedPartiesPage.table_cell_Name);
        Constants.AssociatedPartyName = "";
        for (int i = 0; i < 3; i++) {
            String selected_party_name = party_name_ist.get(i).getText();
            Constants.AssociatedPartyName = Constants.AssociatedPartyName + selected_party_name + ",";
            System.out.println(Constants.AssociatedPartyName);
            Element.javaScriptClickWebElement(party_checkbox_list.get(i), "Check Box of " + selected_party_name);
        }
    }

    @When("^SelectCheckBoxAssociatedPartyFromSearchResult$")
    public void SelectCheckBoxAssociatedPartyFromSearchResult() {
        List<WebElement> party_checkbox_list = Element.GetListOfAllElements(CustomersPage.table_column_checkBox);
        List<WebElement> party_name_ist = Element.GetListOfAllElements(AssociatedPartiesPage.table_cell_Name);
        Constants.AssociatedPartyName = "";
        for (int i = 0; i < 1; i++) {
            String selected_party_name = party_name_ist.get(i).getText();
            Constants.AssociatedPartyName = Constants.AssociatedPartyName + selected_party_name + ",";
            System.out.println(Constants.AssociatedPartyName);
            Element.javaScriptClickWebElement(party_checkbox_list.get(i), "Check Box of " + selected_party_name);
        }
    }

    @When("^LinkAssociatedPartyToCurrentCase \"([^\\\"]*)\"$")
    public void LinkAssociatedPartyToCurrentCase(String SuccessMessage) {
        Element.click(AssociatedPartiesPage.imgbutton_link_to_current_case,
                "Link selected Associated Parties to the Current Case");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
    }

    @When("^LinkAssociatedPartyToCurrentAlert \"([^\\\"]*)\"$")
    public void LinkAssociatedPartyToCurrentAlert(String SuccessMessage) throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            Element.click(AssociatedPartiesPage.tabs_Subject,"Subject");
            Element.click(AssociatedPartiesPage.tabs_AssociatedParty,"AssociatedParty");
            Element.click(AssociatedPartiesPage.imgbutton_link_to_current_Alert,
                    "Link selected Associated Parties to the Current Alert");
            Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
        } else {
            if (!Element.IsDisplayed(AssociatedPartiesPage.imgbutton_link_to_current_Alert)) {
                Allure.step("Current Alert icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Current Alert icon", "Current Alert icon is
                // not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {

                fail("Current Alert icon is shown");
                // CRAFT_Report.LogInfo("Verify the Current Alert icon", "Current Alert icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^LinkAssociatedPartyToCurrentAlert Other User$")
    public void LinkAssociatedPartyToCurrentAlert_Other_User() throws InterruptedException {
        {
            if (!Element.IsDisplayed(AssociatedPartiesPage.imgbutton_link_to_current_Alert)) {
                Allure.step("Current Alert icon is not shown");
                // CRAFT_Report.LogInfo("Verify the Current Alert icon", "Current Alert icon is
                // not shown for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Current Alert icon is shown");
                // CRAFT_Report.LogInfo("Verify the Current Alert icon", "Current Alert icon is
                // shown for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

//Below method is modified by BAE to ignore locked cases
    @When("^LinkAssociatedPartyToExistingCase \"([^\\\"]*)\"$")
    public void LinkAssociatedPartyToExistingCase(String SuccessMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        {
            Element.click(AssociatedPartiesPage.imgbutton_link_to_existing_case,
                    "Link Associated Parties to an existing case");
            Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
            Element.click(AllCasesPage.Serach_btn, "Search");
            Element.waitFor(2000);

            List<WebElement> case_ID = Element.GetListOfAllElements(AllCasesPage.table_colum_Case_ID);

            Constants.case_ID = Element.getText(AllCasesPage.table_colum_Case_ID);

            boolean val = false;
            WebElement newEle;
            int x;

            for (int i = 0; i < case_ID.size(); i++) { // added by BAE
                x = i + 1;

                try {
                    try {
                        newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                        val = newEle.isDisplayed();
                    } catch (Exception e) {
                        val = false;
                        System.out.println("in val exec " + i);
                        //e.printStackTrace();
                    }

                    if (val) {
                        System.out.println("Ispresent");
                    }

                } catch (Exception e) {
                    System.out.println("inside exec " + i);
                    //e.printStackTrace();
                }

                if (!val) {
                    Constants.case_ID = case_ID.get(i).getText();
//				Element.click((By.xpath("//*[@role='row'][" +(i+1)+" ]//a")), "Case ID " + Constants.case_ID);
                    Element.javaScriptClick((By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")),
                            "Case ID " + Constants.case_ID);
                    System.out.println("Case ID is: " + Constants.case_ID);
                    break;
                }
            }
//		Element.click(AllCasesPage.table_column_Select_Case, "Select Case");
            Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action", SuccessMessage);
        }
    }

    @When("^CreateCaseOnSelectParty \"([^\\\"]*)\"$")
    public void CreateCaseOnSelectParty(String SuccessMessage) {
        Element.click(AssociatedPartiesPage.checkbox_Associated_Parties, "Associated Party check box");
        /*
         * Actions actions = new Actions(driver); WebElement
         * closed=driver.findElement(AssociatedPartiesPage.
         * imgbutton_Create_Case_FOr_Selected_AssociatedPArty);
         * actions.moveToElement(closed).build().perform();
         */
        Element.MouseOver(AssociatedPartiesPage.imgbutton_Create_Case_FOr_Selected_AssociatedPArty, "Create Case Icon");
        Element.click(AssociatedPartiesPage.option_Create_Case_AML_ManualSAR, "AML - Manual SAR");
        String actual_sucess_message = Element.getText(AssociatedPartiesPage.label_Sucess_Message).trim();
        String header_text = Element.getText(HomePage.header_text);
        String[] s1 = header_text.split(":");
        case_ID = s1[2].replace(" ", "");
        if (actual_sucess_message.equals(SuccessMessage)) {
            Allure.step("The New case created with case ID:\"+case_ID");
            // CRAFT_Report.LogInfo("verify new case creation","The New case created with
            // case ID:"+case_ID, Status.PASS);
        } else {
            fail("The New case not created");
            // CRAFT_Report.LogInfo("verify new case creation","The New case not created ",
            // Status.FAIL);
        }
        Element.click(HomePage.button_Back, "Back");
        Element.scrolldown();
    }

    @When("^LinkPartyToExistingCase \"([^\\\"]*)\"$")
    public void LinkPartyToExistingCase(String SuccessMessage) {
        Element.click(AssociatedPartiesPage.checkbox_Associated_Parties, "Associated Party check box");
        Element.click(AssociatedPartiesPage.imgbutton_link_to_existing_case, "Link to existing case");
        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", case_ID);
        Element.click(AllCasesPage.Serach_btn, "Search");
        Element.click(AllCasesPage.table_column_Select_Case, "Select Case");
        String header_text = Element.getText(HomePage.header_text);
        String actual_sucess_message = Element.getText(AssociatedPartiesPage.label_Sucess_Message).trim();
        String[] s1 = header_text.split(":");
        String case_ID = s1[2].replace(" ", "");
        if (actual_sucess_message.equals(SuccessMessage)) {
            Allure.step("The associated party linked to existing case ID");
            // CRAFT_Report.LogInfo("verify associated party linked to existing case","The
            // associated party linked to existing case ID:"+case_ID, Status.PASS);
        } else {

            fail("The associated party not linked to existing case ID:\"+case_ID");
            // CRAFT_Report.LogInfo("verify associated party linked to existing case","The
            // associated party not linked to existing case ID:"+case_ID, Status.FAIL);
        }
        Element.click(HomePage.button_Back, "Back");
        Element.scrolldown();
    }

    @When("^CreateAlertOnSelectParty \"([^\\\"]*)\"$")
    public void CreateAlertOnSelectParty(String SuccessMessage) {
        Element.click(AssociatedPartiesPage.checkbox_Associated_Parties, "Associated Party check box");
        /*
         * WebElement alertcreation=driver.findElement(AssociatedPartiesPage.
         * imgbutton_Create_Alert_FOr_Selected_AssociatedPArty); Actions actions = new
         * Actions(driver); actions.moveToElement(alertcreation).build().perform();
         */
        Element.MouseOver(AssociatedPartiesPage.imgbutton_Create_Alert_FOr_Selected_AssociatedPArty,
                "Create Alert Icon");
        Element.click(AssociatedPartiesPage.option_Create_Alert_AML_ManualSAR, "AML - Manual SAR");
        String actual_sucess_message = Element.getText(AssociatedPartiesPage.label_Sucess_Message).trim();
        String header_text = Element.getText(HomePage.header_text);
        String[] s1 = header_text.split(":");
        String alert_ID = s1[2].replace(" ", "");
        if (actual_sucess_message.equals(SuccessMessage)) {

            Allure.step("The New alert created with alert ID");
            // CRAFT_Report.LogInfo("verify associated party linked to new alert","The New
            // alert created with alert ID:"+alert_ID, Status.PASS);
        } else {

            fail("The New alert not created");
            // CRAFT_Report.LogInfo("verify associated party linked to new alert","The New
            // alert not created ", Status.FAIL);
        }
    }

    @When("^linkAssociatedViaSubjects \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAssociatedViaSubjects(String AssociatedPartyFirstName, String AssociatedPartyLastName,
            String SuccessMessage) throws InterruptedException {
        Element.click(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject Tab");
        Element.click(AllCasesPage.listdropdown_AssociatedParties, "Associated parties");
        Element.click(CustomersPage.imgbutton_LinkAssocParty_Arrow, "Link Associated Party");
        String associatedParty_name = AssociatedPartyFirstName + " " + AssociatedPartyLastName;
        Constants.AssociatedPartyName = associatedParty_name;
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                associatedParty_name);
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        Element.click(AssociatedPartiesPage.table_cell_Name, "Associated_PartyName");
        Element.verifyText(AllCasesPage.label_Success_Message, "Success Message", SuccessMessage);

    }

    @When("^CreateCaseAssociatedPartyDetails$")
    public void CreateCaseAssociatedPartyDetails() {
        Element.javaScriptClick(AssociatedPartiesPage.createCaseViaDetails_Dropdown, "Create Case Dropdown");
        Element.javaScriptClick(AssociatedPartiesPage.createCaseViaDetails_ManualSAR, "Manual SAR");
    }

    @When("^CreateAlertAssociatedPartyDetails$")
    public void CreateAlertAssociatedPartyDetails() throws InterruptedException {
        Element.click(AssociatedPartiesPage.link_Alert_tab, "Alerts Tab");
        Element.click(AssociatedPartiesPage.imgbutton_CreateAlertOnThisAssociatedParty,
                "Create an Alert on this Associated Party icon");
        CreateAlertPageComponents.CreateAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No","");
    }

    @When("^OpenAssociatedParty$")
    public static void OpenAssociatedParty() {
        String AssocName = Element.getText(AssociatedPartiesPage.table_cell_Name);
        Element.click(AssociatedPartiesPage.table_cell_Name, "Associated Party Name " + AssocName);
        Constants.AssociatedPartyName = AssocName;
        System.out.print(Constants.AssociatedPartyName);
    }
    // ----------------------------->Below codes were added due to NCA changes
    // ----------------------------->updated by BAE Author Prasanth

    @When("^SearchAssociatedParty \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchassociatedparty(String Name, String AssociatedPartyType) throws Throwable {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Name", Name);
        visibilityOfElement(AssociatedPartiesPage.plusbutton_SupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdown_Associated_Party_Type, "Associated Party Type",
                AssociatedPartyType);
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        WebDriverWait wait = new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(AssociatedPartiesPage.table_cell_Name));
        if(Constants.MainSubject.equalsIgnoreCase(""))
        {
        Constants.MainSubject = Element.getText(AssociatedPartiesPage.table_cell_Name);
        }else
        {
        Constants.OtherCustomer = Element.getText(AssociatedPartiesPage.table_cell_Name);
        }
        System.out.println("MainSubject "+Constants.MainSubject);

        Element.javaScriptClick(AssociatedPartiesPage.table_cell_Name, "AssociatedParty");

    }
    @When("^Link (\\d+) Associated parties Current Case\"([^\"]*)\",\"([^\"]*)\"$")
    public void link_Associated_parties_Current_Case(int limit, String Name, String AssociatedPartyType) throws Throwable {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Name", Name);
        visibilityOfElement(AssociatedPartiesPage.plusbutton_SupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusbutton_SupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdown_Associated_Party_Type, "Associated Party Type",
                AssociatedPartyType);
        Element.click(AssociatedPartiesPage.button_Search, "search button");
        Element.scrolldown();
        WebDriverWait wait = new WebDriverWait(driver,(60));
        int next=limit/20;
        limit=limit%20;
        for(int i=0;i<next;i++) {
        wait.until(ExpectedConditions.visibilityOfAllElementsLocatedBy(AssociatedPartiesPage.table_cell_Name));
        Element.javaScriptClick(CustomersPage.checkbox_CustomerAll, "CustomerList");
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.btn_NextPage, "NextPage");
        Element.scrollUp();

        }
        for(int i=1;i<=limit;i++)
        {
            wait.until(ExpectedConditions.visibilityOfAllElements(driver.findElement(By.xpath("(//td[contains(@class,'check')])["+i+"]"))));
            if(i==5||i==10)
            {
                Element.scrolldown();
            }
            driver.findElement(By.xpath("(//td[contains(@class,'check')])["+i+"]")).click();
            }
        Element.scrollUp();
        Element.javaScriptClick(AssociatedPartiesPage.imgbutton_link_to_current_case, "LinkToCurrentCase");

    }





    @When("^Delete existing Associated party data after link$")
    public void delete_existing_Associated_party_data_after_link() throws Throwable {
        Element.scrolldown();
        List<WebElement> elements = Element.GetListOfAllElements(AssociatedPartiesPage.table_AssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                            + k + "]"))
                    .getText();
            System.out.println(text);
            if (!text.equalsIgnoreCase(Constants.MainSubject)) {
                driver.findElement(By.xpath(
                        "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                + k + "]"))
                        .click();

                Element.click(CustomersPage.tab_AssociatedInformation, "AssociatedInformation");
                List<WebElement> list = driver.findElements(By.xpath("//img[@class='ab-image popupImg']"));
                int n = 1;
                for (int i = 0; i < list.size(); i++) {
                    try {
                        driver.findElement(By.xpath("(//img[@class='ab-image popupImg'])[" + n + "]")).click();
                        visibilityOfElement(CustomersPage.edit_Delete);
                        Element.javaScriptClick(CustomersPage.edit_Delete, "Delete");

                    } catch (Exception e) {
                        n = n + 1;
                        Element.click(CustomersPage.link_Close, "close");
                    }
                }
                Element.click(CustomersPage.back_Arrow, "backarrow");
                Element.scrolldown();

            }
        }

    }

    // Created by Muthu BAE

    @When("^Get the GenderValue for AssociatedParties$")
    public void get_the_GenderValue_for_AssociatedParties() throws Throwable {

        List<WebElement> Elements = Element.GetListOfAllElements(AssociatedPartiesPage.table_cell_Name);
        for (int i = 1; i <= Elements.size(); i++) {
            Element.scrolldown();
            String text = driver.findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + i + "]"))
                    .getText();
            driver.findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + i + "]")).click();
            Element.javaScriptClick(AssociatedPartiesPage.tabs_AssociatedParty, "AssociatedTab");

            if (text.equalsIgnoreCase(Constants.MainSubject)) {
                Constants.genderByValue1 = Element.getText(AssociatedPartiesPage.genderValue).trim();
                System.out.println("Main="+ Constants.genderByValue1);
            } else {
                Constants.genderByValue2 = Element.getText(AssociatedPartiesPage.genderValue).trim();
                System.out.println("Other="+ Constants.genderByValue2);

            }
            Element.click(CustomersPage.back_Arrow, "BackArrow");
        }
    }
    @When("^Select AssociatedPartyName on associatedpartyInformation$")
    public void select_AssociatedPartyName_on_associatedpartyInformation() throws Throwable {

        Element.javaScriptClick(By.xpath("//a[@id='LBG_EIM_AssocInfo_TreeViewtab']"), "AssociatedTab");
        Element.javaScriptClick(AssociatedPartiesPage.table_cell_Name, "linkassociated1");//updated on 7/7/2022

    }

@When("^Make a note of the \"([^\"]*)\" value for Parties$")
public void make_a_note_of_the_value_for_Parties(String arg1) throws Throwable {
     List<WebElement> elements = Element.GetListOfAllElements(AssociatedPartiesPage.table_cell_Name);
        for(int k=1;k<=elements.size();k++)
        {
        String subject = driver.findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + k + "]"))
                    .getText();
            driver.findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + k + "]")).click();

        Element.javaScriptClick(AssociatedPartiesPage.tab_AssociatedPartySummary, "AssociatedPartySummary");
        Element.select(AssociatedPartiesPage.dropdown_Nationality1, "Nationality", arg1);
        Element.javaScriptClick(CustomersPage.edit_Save, "save");
        if(subject.equalsIgnoreCase(Constants.MainSubject))
        {
            Constants.Nationality1=arg1;

        }else
        {
            Constants.Nationality2=arg1;
        }
        Element.click(CustomersPage.back_Arrow, "backarrow");
        Element.scrolldown();

        }
    }

@Then("^Verify updated ddn in disclosure is not reflected in customer screen\"([^\"]*)\",\"([^\"]*)\"$")
public void verify_updated_ddn_in_disclosure_is_not_reflected_in_customer_screen(String arg1, String arg2) throws Throwable {
    Element.javaScriptClick(AllCasesPage.imgbutton_Go_BackToCase, "Case");
        WebElement we = driver.findElement(AllCasesPage.imgbutton_Subjects_Dropdown);
        WebElement we1 = driver.findElement(AllCasesPage.link_AssociatedParties);
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        Element.scrolldown();
    String text="";
    int count = 1;
    while (count <= 2) {
        String customer;


            WebElement element = driver
                    .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
            customer = element.getText();
            Element.javaScriptClickWebElement(element, "Customer");
            Element.javaScriptClick(AssociatedPartiesPage.tab_AssociatedPartySummary, "AssociatedPartySummary");
            text = Element.getSelectedDropdownValue(AssociatedPartiesPage.dropdown_Nationality);

        if (customer.equalsIgnoreCase(Constants.MainSubject)) {
            assertNotSame(Constants.Nationality1, text);
            Element.select(AssociatedPartiesPage.dropdown_Nationality1,"Nationality",arg1);
            Constants.Nationality1=arg1;
        } else {
            assertNotSame(Constants.Nationality2, text);
            Element.select(AssociatedPartiesPage.dropdown_Nationality1,"Nationality",arg2);
            Constants.Nationality2=arg2;
        }

        Element.click(CustomersPage.back_Arrow, "BackArrow");
        Element.scrolldown();
        count++;
    }
    Element.click(CustomersPage.back_Arrow, "BackArrow");
    Element.click(CustomersPage.back_Arrow, "BackArrow");

}


@Then("^Verify updated Nationality in customer screen is not reflected in disclosure$")
public void verify_updated_Nationality_in_customer_screen_is_not_reflected_in_disclosure() throws Throwable {
    Element.scrolldown();
    String actual;
    Element.javaScriptClick(AllDisclosuresPage.link_Main_subject_Name, "Main Subject Name");

    actual = Element.getSelectedDropdownValue(AllDisclosuresPage.ddn_Nationality);
    assertNotSame(Constants.Nationality1, actual);
    Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

    Element.scrolldown();
    Element.javaScriptClick(AllDisclosuresPage.link_OtherSubject, "OtherSubject");

    actual = Element.getSelectedDropdownValue(AllDisclosuresPage.ddn_Nationality);
    assertNotSame(Constants.Nationality1, actual);
    Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Validate and Save");

}


@When("^Navigate to subject search customer$")
public void navigate_to_subject_search_customer() throws Throwable {
    Element.click(AssociatedPartiesPage.tabs_Subject, "subject");
    Element.click(AssociatedPartiesPage.imgbutton_Linkanothercustomer, "link subject");
 
}

@Then("^verify screen is fit to full size$")
public void verify_screen_is_fit_to_full_size() throws Throwable {
 Element.screenShot("C:\\LBGAutomationPack_08Nov\\lbg-test\\target");
}

    @When("^SearchAssociatedPartyByTaxNumber \"([^\"]*)\"$")
    public void SearchAssociatedPartyByTaxNumber(String AssociatedPartyTaxNo)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        if (!AssociatedPartyTaxNo.equals("")) {
            Element.enterText(AssociatedPartiesPage.input_Tax_Number, "Tax Number", AssociatedPartyTaxNo);
            Constants.TaxNo = AssociatedPartyTaxNo;
        } else {
            Element.enterText(AssociatedPartiesPage.input_Tax_Number, "Tax Number", Constants.TaxNo);
        }
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
            Element.waitFor(1000);
        }
        Reusable.VerifySerachResultsInTable(AssociatedPartiesPage.table_Cell_TaxNumber, Constants.TaxNo, "Tax Number",
                "Associated Party");
    }

    @Then("^LinkAssociatedPartyToNewAlert$")
    public void LinkAssociatedPartyToNewAlert() throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(AssociatedPartiesPage.alert_Tab, "Alert Tab");
        Element.javaScriptClick(AssociatedPartiesPage.createAlert_Img, "Create Alert");
        Element.click(CustomersPage.imgbutton_CreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        CreateAlertPageComponents.CreateAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No", "");
    }

    @Then("^LinkAssociatedPartyToCustomer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkAssociatedPartyToCustomer(String CustomerID, String CustomerCategory, String SuccessMessage)
            throws InterruptedException {
        Element.javaScriptClick(CustomersPage.subjectTab, "subjectTab");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(AssociatedPartiesPage.linkCustomer, "linkAnotheCustomer");
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CustomersPage.input_Customer_ID, "Customer Id", CustomerID);
        Element.select(CustomersPage.selectCategory, "Customer Category", CustomerCategory);
        Element.click(CustomersPage.button_search, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        Element.click(CustomersPage.selectCutomer, "select Cutomer");
        Element.waitFor(2000);
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
    }

    @Then("^LinkAssociatedPartyToAnotherAssociatedParty \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LinkAssociatedPartyToAnotherAssociatedParty(String AssociatedPartyFirstName,
            String AssociatedPartyLastName, String SuccessMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.javaScriptClick(CustomersPage.subjectTab, "Subjects");
        Element.click(AssociatedPartiesPage.tabs_AssociatedParty, "Associated Parties");
        Element.javaScriptClick(AllAlertsPage.imgbutton_Link_AssociatedParty_To_Alert, "Link Associated Party");
        if (!AssociatedPartyFirstName.equals("") || !AssociatedPartyLastName.equals("")) {
            String associatedPartyName = AssociatedPartyFirstName + " " + AssociatedPartyLastName;
            Element.enterText(AssociatedPartiesPage.enterAPName, "Associated Party Name", associatedPartyName);
        } else {
            String associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                    + Constants.getAssociatedPartyLastName();
            Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
                    associatedPartyName);
        }
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        Element.waitFor(2000);
        Element.click(AssociatedPartiesPage.selectAssoNameFromTable, "Associated Party Name");
        Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
    }

    @When("^UpdateAndVerifyCDDKYCriskFactor \"([^\\\"]*)\"$")
    public void UpdateAndVerifyCDDKYCriskFactor(String SuccessMessage) throws InterruptedException {
        Element.javaScriptClick(CustomersPage.subjectTab, "Subjects");
        Element.click(CustomersPage.summaryTab, "Summary Tab");
        Element.click(AssociatedPartiesPage.associatedInformationTab, "AssociatedInformationTab Tab");
        Element.click(AssociatedPartiesPage.pepImg, "PEP");
        Element.select(AssociatedPartiesPage.inputPEPFlag, "PEP Flag", "Yes");
        Element.select(AssociatedPartiesPage.inputPEPType, "PEP Type", "Domestic");
        Element.enterText(AssociatedPartiesPage.pepComment, "PEP Comment", "Test");
        Element.click(AssociatedPartiesPage.pepSaveBTN, "SavePEP");
        Element.enterText(AssociatedPartiesPage.sourceOfFund, "SourceOFFund", "TestFunds");
        Element.click(AssociatedPartiesPage.sanctionedImg, "SanctionedImg");
        Element.select(AssociatedPartiesPage.selectSanctionedDropDown, "selectSanctionedDropDown", "No");
        Element.click(AssociatedPartiesPage.sanctionSaveBTN, "SavePEP");
        Element.click(AssociatedPartiesPage.watchListImg, "watchListFlag");
        Element.select(AssociatedPartiesPage.watchListFlag, "watchListFlag Flag", "No");
        Element.click(AssociatedPartiesPage.saveWatchListBTN, "saveWatchListBTN");
        Element.select(AssociatedPartiesPage.bankrupt, "bankrupt Flag", "No");
        Element.click(AssociatedPartiesPage.saveKYCCDDButton, "Save KYCCDDButon");
        Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
    }

    @Then("^CreateNewAlertFromAP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromAP(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
            throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(AssociatedPartiesPage.alert_Tab, "Alert Tab");
        Element.javaScriptClick(AssociatedPartiesPage.createAlert_Img, "Create Alert");
        Element.click(CustomersPage.imgbutton_CreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
                consent);
    }

    @Then("^CreateNewAlertFromAPThrougMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertFromAPThrougMainAction(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.javaScriptClick(CustomersPage.createNewAlertFromMain, "Create NewAlert FromMain");
        CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
                consent);
    }

    @Then("^CreateNewAlertFromFromSelectedAP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertFromFromSelectedAP(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
            throws InterruptedException {
        Element.javaScriptClick(AssociatedPartiesPage.createAlertOnSelectedAP, "Create NewAlert From Selected AP");
        CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
                consent);
    }

    @When("^CreateNewCaseFromAP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateCaseFromCustomer(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(2000);
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTab, "Case Tab");
        Element.javaScriptClick(CustomersPage.createCaseAP, "createNewCase");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^CreateNewCaseFromAPThrougMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromAPThrougMainAction(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^CreateNewCaseFromFromSelectedAP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromFromSelectedAP(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(AssociatedPartiesPage.createCaseOnSelectedAP, "Create New Case From Selected AP");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^CreateNewConsentCaseFromAP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewConsentCaseFromAP(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(2000);
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTab, "Case Tab");
        Element.javaScriptClick(CustomersPage.createCaseAP, "createNewCase");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateConsentCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @Then("^Verify RelatedAs dropdown values$")
    public void VerifyRelatedAsDropdownValues() {
        Element.javaScriptClick(AllAlertsPage.imgButtno_Subjects, "Subjects");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(CustomersPage.relatedAsBubble, "CusAsBubble");
        Element.waitFor(2000);
        String relationTypeActual=Element.getText(AssociatedPartiesPage.relatedAsDropdown);
        String[] realtionTypeArrayActual=relationTypeActual.split("\n");
        String relationAsExpectedArray= "Acquaintance,Alias,Area,Banker Beneficiary,Beneficiary,Co-Habits,Financial,Institution,Intermediary,Introducer,Investigator,Joint Account Holder,Operational,Other,Payment,Payment Source,Policy Holder,Prevented By,Reported By,Shareholder,Shares,Staff Member,Subsidiary,Third Party,Unknown";
        String[] relationAsExpected=relationAsExpectedArray.split(",");
        List<String> relationTypeExpected = new ArrayList<>(Arrays.asList(relationAsExpected));
        for(String a:realtionTypeArrayActual) {
            if(relationTypeExpected.contains(a)) {
                System.out.println(a+": displayed in relatedAs dropdown");
            }else {
                System.out.println(a+": not displayed in relatedAs dropdown");
                fail(a+": not displayed in relatedAs dropdown");
            }
        }
    }


    @Then("^Verify Relationship type dropdown values$")
    public void VerifyRedlationshipTypeDropdownAP() {
        Element.javaScriptClick(AllAlertsPage.imgButtno_Subjects, "Subjects");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(CustomersPage.relatedAsBubble, "CusAsBubble");
        Element.waitFor(2000);
        String relationTypeActual=Element.getText(AssociatedPartiesPage.relationshipTypeDropDown);
        String[] realtionTypeArrayActual=relationTypeActual.split("\n");
        String[] relationTypeExpectedArray= {"Business","Legal","Other","Professional"};
        List<String> relationTypeExpected = new ArrayList<>(Arrays.asList(relationTypeExpectedArray));
        for(String a:realtionTypeArrayActual) {
            if(relationTypeExpected.contains(a)) {
                System.out.println(a+": displayed in relation type dropdown");
            }else {
                System.out.println(a+": not displayed in relation type dropdown");
                fail(a+": not displayed in relation type dropdown");
            }
        }
    }

    @Then("^Verify Relationship status dropdown values$")
    public void VerifyRelationshipDropdownValues() {
        Element.javaScriptClick(AllAlertsPage.imgButtno_Subjects, "Subjects");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(CustomersPage.relatedAsBubble, "CusAsBubble");
        Element.waitFor(2000);
        String relationShipActual=Element.getText(AssociatedPartiesPage.relationshipstatusDropdown);
        String[] realtionShipArrayActual=relationShipActual.split("\n");
        String relationAsExpectedArray= "Current,Past";
        String[] relationAsExpected=relationAsExpectedArray.split(",");
        List<String> relationTypeExpected = new ArrayList<>(Arrays.asList(relationAsExpected));
        for(String a:realtionShipArrayActual) {
            if(relationTypeExpected.contains(a)) {
                System.out.println(a+": displayed in relation ship staus dropdown");
            }else {
                System.out.println(a+": not displayed in relation ship staus dropdown");
                fail(a+": not displayed in relation ship staus dropdown");
            }
        }
    }

    @Then("^Veify whether able to save relationship status to Current \"([^\\\"]*)\"$")
    public void VeifyWhetherAbleToSaveRelationshipStatusToCurrent(String SuccessMessage) {
        Element.waitFor(2000);
        Element.select(AssociatedPartiesPage.relationshipTypeDropDown, "Status Type", "Current");
        Element.click(AssociatedPartiesPage.saverelatedAsDtls,"Save");
        Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);

    }

}

