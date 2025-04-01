package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertNotSame;
import static org.junit.Assert.fail;

import java.io.File;
import java.io.IOException;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import com.netreveal.glue.projectSpecific.lbgProject.testData.JsonHandling;
import com.netreveal.glue.projectSpecific.lbgProject.testData.TestData;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class AssociatedPartiesComponents extends Common {
    public static String caseId = "";

    @When("^Verify core attributes input fields$")
    public void verifyCoreAttributesInputFields() throws InterruptedException {
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonCoreAttributes)) {
            Element.click(AssociatedPartiesPage.plusButtonCoreAttributes, "CoreAttributes plus");
        }
        Element.isPresent(AssociatedPartiesPage.inputAssociatedPartyName, "Associated_PartyName field");
        Element.isPresent(AssociatedPartiesPage.inputTaxNumber, "Tax_Number field");
        Element.isPresent(AssociatedPartiesPage.inputOccupation, "Occupation field");
        Element.isPresent(AssociatedPartiesPage.inputPrimaryActivity, "Primary_Activity field");
    }

    @When("^Verify supplementary attributes input fields$")
    public void verifySupplementaryAttributesInputFields() throws InterruptedException {
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonSupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes,
                    "plusbutton_SupplementaryAttributes ");
        }
        Element.isPresent(AssociatedPartiesPage.inputAssociatedPartyType, "Associated_Party_Type field");
        Element.isPresent(AssociatedPartiesPage.inputCategory, "Category field");
        Element.isPresent(AssociatedPartiesPage.inputSource, "Source field");
    }

    @When("^Verify CDD KYC risk attributes input fields$")
    public void verifyCddKycRiskAttributesInputFields() throws InterruptedException {
        Element.javaScriptClick(CustomersPage.subjectsTab, "Subjects");
        Element.click(CustomersPage.summaryTab, "Summary Tab");
        Element.click(AssociatedPartiesPage.associatedInformationTab, "AssociatedInformationTab Tab");
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonCddKycRiskAttributes)) {
            Element.click(AssociatedPartiesPage.plusButtonCddKycRiskAttributes, "plusbutton CDDKYCRiskAttributes");
        }
        Element.isPresent(AssociatedPartiesPage.dropdownPep, "PEP field");
        Element.isPresent(AssociatedPartiesPage.inputSanctioned, "Sanctioned field");
        Element.isPresent(AssociatedPartiesPage.inputOnOtherWatchlist, "On_Other_Watch_List field");
        Element.isPresent(AssociatedPartiesPage.inputBankrupt, "Bankrupt field");
    }

    @Then("^Verify clear and search button$")
    public void verifyClearAndSearchButton() throws InterruptedException {
        if (Element.isDisplayed(AssociatedPartiesPage.buttonClear)
                && Element.isDisplayed(AssociatedPartiesPage.buttonSearch)) {
            Allure.step("Clear and Search buttons are shown to the user");
        } else {
            fail("Clear and Search buttons are not shown to the user");
        }
    }

    @When("^Create personal associated party \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createPersonalAssociatedParty(String associatedPartyTitle, String associatedPartyFirstName,
            String associatedPartyMiddleName, String associatedPartyLastName, String associatedPartySuffix,
            String associatedPartyGender, String associatedPartyCategory, String associatedPartyOccupation,
            String associatedPartyNationality, String associatedPartyCountryResidence, String associatedPartyTaxNo,
            String associatedPartyDob) {
        Element.isPresent(AssociatedPartiesPage.inputTitle, "Title");
        Element.isPresent(AssociatedPartiesPage.inputFirstName, "Associated Party FirstName");
        Element.isPresent(AssociatedPartiesPage.inputMiddleName, "Associated Party MiddleName");
        Element.isPresentAndMandatory(AssociatedPartiesPage.inputLastName, "Associated Party LastName");
        Element.isPresent(AssociatedPartiesPage.inputSuffix, "Associated Party Suffix");
        Element.isPresent(AssociatedPartiesPage.dropdownGender, "Associated Party Gender");
        Element.isPresent(AssociatedPartiesPage.dropdownCategory, "Associated Party category");
        Element.isPresent(AssociatedPartiesPage.inputAssociatedPartyOccupation, "Associated Party Occupation");
        Element.isPresent(AssociatedPartiesPage.dropdownNationality, "Associated Party Nationality");
        Element.isPresent(AssociatedPartiesPage.dropdownCountryOfResidence, "Associated Party CountryResidense");
        Element.isPresent(AssociatedPartiesPage.inputAssociatedPartyTaxNumber, "Associated Party TAX number");
        Element.isPresent(AssociatedPartiesPage.inputAssociatedPartyDob, "Associated Party DOB");
        Element.enterText(AssociatedPartiesPage.inputTitle, "Associated Party Title", associatedPartyTitle);
        Element.enterText(AssociatedPartiesPage.inputFirstName, "Associated Party FirstName",
                associatedPartyFirstName);
        Element.enterText(AssociatedPartiesPage.inputMiddleName, "Associated Party MiddleName",
                associatedPartyMiddleName);
        Element.enterText(AssociatedPartiesPage.inputLastName, "Associated Party LastName", associatedPartyLastName);
        Constants.associatedPartyName = associatedPartyFirstName + " " + associatedPartyLastName;
        Element.enterText(AssociatedPartiesPage.inputSuffix, "Associated Party Suffix", associatedPartySuffix);
        Element.select(AssociatedPartiesPage.dropdownGender, "Associated Party Gender", associatedPartyGender);
        Element.select(AssociatedPartiesPage.dropdownCategory, "Associated Party category", associatedPartyCategory);
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyOccupation, "Associated Party Occupation",
                associatedPartyOccupation);
        Element.select(AssociatedPartiesPage.dropdownNationality, "Associated Party Nationality",
                associatedPartyNationality);
        Element.select(AssociatedPartiesPage.dropdownCountryOfResidence, "Associated Party CountryResidence",
                associatedPartyCountryResidence);
        String a = String.valueOf(System.currentTimeMillis());
        Constants.taxNo = a;
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyTaxNumber, "Associated Party TAX number", a);
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyDob, "Associated Party DOB", associatedPartyDob);
        Actions actions = new Actions(driver);
        actions.sendKeys(Keys.TAB).build().perform();
        Element.click(AssociatedPartiesPage.buttonSave, "Save button");
    }

    @When("^Create personal associated party test data \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public String createPersonalAssociatedPartyTestData(String associatedPartyFirstName, String associatedPartyLastName,
            String associatedPartyTaxNumber, String associatedPartyCategory, String associatedPartyOccupation) {
        for (int i = 1; i < 5; i++) {
            Element.click(AssociatedPartiesPage.imgButtonCreateAssociatedParty, "Create Associated Party");
            Element.javaScriptClick(AssociatedPartiesPage.optionPersonalAssociatedParty,
                    "Create Personal Associated Party");
            Element.enterText(AssociatedPartiesPage.inputFirstName, "Associated Party FirstName",
                    associatedPartyFirstName);
            Element.enterText(AssociatedPartiesPage.inputLastName, "Associated Party LastName",
                    associatedPartyLastName + i);
            Element.select(AssociatedPartiesPage.dropdownCategory, "Associated Party category",
                    associatedPartyCategory);
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyOccupation, "Associated Party Occupation",
                    associatedPartyOccupation);
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyTaxNumber, "Associated Party TAX number",
                    associatedPartyTaxNumber);
            Constants.taxNo = associatedPartyTaxNumber;
            Element.click(AssociatedPartiesPage.buttonSave, "Save button");
        }
        return Constants.taxNo;
    }

    @When("^Update personal associated party \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void updatePersonalAssociatedParty(String associatedPartySource, String associatedPartyPep,
            String associatedPartySanctioned, String associatedPartyOnWatchlist, String associatedPartyBankrupt)
            throws Throwable {
        Element.click(By.id("LBG_EIM_SearchAssociatedPartiestab"), "Search for Associated Parties");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                Constants.associatedPartyName);
        Element.enterText(AssociatedPartiesPage.inputTaxNumber, "Tax Number", Constants.taxNo);
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        List<WebElement> tablerow = driver.findElements(By.
                xpath("//table[@id='LBG_EIM_ListAssociatedPartiesMatching_interactiveListTable']//tbody/tr"));
        Element.verifyText(AssociatedPartiesPage.tableCellTaxNumber, "Tax Number", Constants.taxNo);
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
                    e.printStackTrace();
                }
                if (val) {
                    //empty block
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            if (!val) {
                Element.click((By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")), "Associated Party Name");
                break;
            }
        }
        Element.enterText(AssociatedPartiesPage.inputSourceOfFunds, "Source Of Funds", associatedPartySource);
        Element.click(AssociatedPartiesPage.imgButtonPep, "PEP");
        Element.select(AssociatedPartiesPage.dropdownPep, "PEP", associatedPartyPep);
        Element.click(AssociatedPartiesPage.buttonPepSave, "Save PEP");
        Element.click(AssociatedPartiesPage.imgButtonOnOtherWatchlist, "On Other Watch List");
        Element.select(AssociatedPartiesPage.dropdownOnOtherWatchlist, "On Other Watch List",
                associatedPartyOnWatchlist);
        Element.click(AssociatedPartiesPage.buttonOnWatchlistSave, "Save On Other Watch List");
        Element.click(AssociatedPartiesPage.imgButtonSanctioned, "Sanctioned");
        Element.select(AssociatedPartiesPage.dropdownSanctioned, "Sanctioned", associatedPartySanctioned);
        Element.click(AssociatedPartiesPage.buttonSanctionedSave, "Save Sanctioned");
        Element.select(AssociatedPartiesPage.dropdownBankrupt, "Bankrupt", associatedPartyBankrupt);
        Element.click(AssociatedPartiesPage.buttonCddKycSave, "Save CDD/KYC Risk Factors");
    }

    @When("^Verify associated party creation \"([^\"]*)\"$")
    public String verifyAssociatedPartyCreation(String successMessage) throws Throwable {
        Element.verifyText(AssociatedPartiesPage.labelSuccessMessage, "Verify Associated Party creation",
                successMessage);
        String headerText = Element.getText(AssociatedPartiesPage.headerText);
        String[] s1 = headerText.split(":");
        Constants.associatedPartyName = s1[2];
        return Constants.associatedPartyName;
    }

    @When("^Send personal associated party data to JSON$")
    public void sendPersonalAssociatedPartyDataToJson() throws Throwable {
        try {
            String associatedPartyFirstName = Constants.associatedPartyName.split(" ")[1];
            String associatedPartyLastName = Constants.associatedPartyName.split(" ")[2];
            String associatedPartyName = associatedPartyFirstName + " " + associatedPartyLastName;
            TestData td = new TestData();
            td.setAssociatedPartyName(associatedPartyName);
            td.setAssociatedPartyFirstName(associatedPartyFirstName);
            td.setAssociatedPartyLastName(associatedPartyLastName);
            td.setAssociatedPartyTaxNumber("123123");
            ObjectMapper mapper = new ObjectMapper();
            mapper.writeValue(new File(
                    "C:\\LBGAutomationPack_08Nov\\lbg-test\\src\\test\\resources\\testDataResources\\TestData.json"), td);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Read personal associated party data from JSON$")
    public void readPersonalAssociatedPartyDataFromJson() throws Throwable {
        JsonHandling.readJSON();
    }


    @When("^Create corporate associated party \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public String createCorporateAssociatedParty(String associatedPartyCompanyName, String associatedPartyTaxNumber,
            String associatedPartyCategory, String associatedPartyPrimaryActivity) {
        for (int i = 1; i < 5; i++) {
            Element.click(AssociatedPartiesPage.imgButtonCreateAssociatedParty, "Create Associated Party");
            Element.javaScriptClick(AssociatedPartiesPage.optionCorporateAssociatedParty,
                    "Create Corporate Associated Party");
            Element.enterText(AssociatedPartiesPage.inputCompanyName, "Associated Party CompanyName",
                    associatedPartyCompanyName + i);
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyTaxNumber, "Associated Party TAX number",
                    associatedPartyTaxNumber);
            Constants.taxNo = associatedPartyTaxNumber;
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyPrimaryActivity,
                    "Associated Party PrimaryActivity", associatedPartyPrimaryActivity);
            Element.select(AssociatedPartiesPage.dropdownCategory, "Associated Party category",
                    associatedPartyCategory);
            Element.click(AssociatedPartiesPage.buttonSave, "Save button");
        }
        return Constants.taxNo;
    }

    @When("^Update corporate associated party \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void updateCorporateAssociatedParty(String associatedPartySource, String associatedPartySanctioned,
            String associatedPartyOnWatchlist, String associatedPartyBankrupt) throws Throwable {
        Element.click(By.id("LBG_EIM_SearchAssociatedPartiestab"), "Search for Associated Parties");
        Element.enterText(AssociatedPartiesPage.inputTaxNumber, "Tax Number", Constants.taxNo);
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        List<WebElement> tablerow = driver.findElements(By.xpath(
                "//table[@id='LBG_EIM_ListAssociatedPartiesMatching_interactiveListTable']//tbody/tr"));
        Element.verifyText(AssociatedPartiesPage.tableCellTaxNumber, "Tax Number", Constants.taxNo);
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
                    e.printStackTrace();
                }
                if (val) {
                    //empty block
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            if (!val) {
                Element.click((By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")), "Associated Party Name");
                break;
            }
        }
        Element.enterText(AssociatedPartiesPage.inputSourceOfFunds, "Source Of Funds", associatedPartySource);
        Element.click(AssociatedPartiesPage.imgButtonOnOtherWatchlist, "On Other Watch List");
        Element.select(AssociatedPartiesPage.dropdownOnOtherWatchlist, "On Other Watch List",
                associatedPartyOnWatchlist);
        Element.click(AssociatedPartiesPage.buttonOnWatchlistSave, "Save On Other Watch List");
        Element.click(AssociatedPartiesPage.imgButtonSanctioned, "Sanctioned");
        Element.select(AssociatedPartiesPage.dropdownSanctioned, "Sanctioned", associatedPartySanctioned);
        Element.click(AssociatedPartiesPage.buttonSanctionedSave, "Save Sanctioned");
        Element.select(AssociatedPartiesPage.dropdownBankrupt, "Bankrupt", associatedPartyBankrupt);
        Element.click(AssociatedPartiesPage.buttonCddKycSave, "Save CDD/KYC Risk Factors");
    }

    @When("^Create new personal associated party with existing user details \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewPersonalAssociatedPartyWithExistingUserDetails(String associatedPartyOccupation,
            String associatedPartyFirstName, String associatedPartyLastName, String associatedPartyDob,
            String successMessage) throws InterruptedException {
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonSupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes,
                    "plusbutton_SupplementaryAttributes ");
        }
        Element.enterText(AssociatedPartiesPage.inputOccupation, "Associated Party Occupation",
                associatedPartyOccupation);
        Element.select(AssociatedPartiesPage.dropdownAssociatedPartyType, "Associated Party Type", "Personal");
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        String associatedPartyName = Element.getText(AssociatedPartiesPage.tableCellName);
        String[] name = associatedPartyName.split(" ");
        String expectedLastName = name[1];
        Element.click(AssociatedPartiesPage.buttonCopy, "Copy button");
        Element.isPresent(AssociatedPartiesPage.labelPersonalAssociatedPartyPopup,
                "Personal_Associated_Party_popup");
        String actualLastName = Element.getTextByValue(AssociatedPartiesPage.inputLastName);
        if (expectedLastName.equals(actualLastName)) {
            Allure.step(
                    "The New Associated Party (Personal) pop-up is displayed with the personal associated party selected in the previous step to the user");
        } else {
            fail("The New Associated Party (Personal) pop-up is not displayed with the personal associated party selected in the previous step to the user");
        }
        Element.enterText(AssociatedPartiesPage.inputFirstName, "Associated Party FirstName",
                associatedPartyFirstName);
        Element.enterText(AssociatedPartiesPage.inputLastName, "Associated Party LastName", associatedPartyLastName);
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyDob, "Associated Party DOB", associatedPartyDob);
        Element.click(AssociatedPartiesPage.buttonSave, "Save button");
        String actualSuccessMessage = Element.getText(AssociatedPartiesPage.labelSuccessMessage).trim();
        if (actualSuccessMessage.equals(successMessage)) {
            Allure.step("The New Associated Party created with sucess message:");
        } else {
            fail("The New Associated Party not created");
        }
    }

    @When("^Create new corporate associated party with existing user details \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCorporateAssociatedPartyWithExistingUserDetails(String associatedPartyPrimaryActivity,
            String associatedPartyCompanyName, String successMessage) throws InterruptedException {
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonSupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes,
                    "plusbutton_SupplementaryAttributes ");
        }
        Element.enterText(AssociatedPartiesPage.inputPrimaryActivity, "Associated Party Primary Activity",
                associatedPartyPrimaryActivity);
        Element.select(AssociatedPartiesPage.dropdownAssociatedPartyType, "Associated Party Type", "Corporate");
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        String expectedName = Element.getText(AssociatedPartiesPage.tableCellName);
        Element.click(AssociatedPartiesPage.buttonCopy, "Copy button");
        Element.isPresent(AssociatedPartiesPage.labelCorporateAssociatedPartyPopup,
                "Corporate Associated Party popup");
        String actualLastName = Element.getTextByValue(AssociatedPartiesPage.inputCompanyName);
        if (expectedName.equals(actualLastName)) {
            Allure.step(
                    "The New Associated Party (Personal) pop-up is displayed with the personal associated party selected in the previous step to the user");
        } else {
            fail("The New Associated Party (Personal) pop-up is not displayed with the personal associated party selected in the previous step to the user");
        }
        Element.enterText(AssociatedPartiesPage.inputCompanyName, "Associated Party Company Name",
                associatedPartyCompanyName);
        Element.click(AssociatedPartiesPage.buttonSave, "Save button");
        String actualSuccessMessage = Element.getText(AssociatedPartiesPage.labelSuccessMessage).trim();
        if (actualSuccessMessage.equals(successMessage)) {
            Allure.step("The New Associated Party created with sucess message");
        } else {
            fail("The New Associated Party not created");
        }
        AssociatedPartiesPage.inputAssociatedPartyName.sendKeys(associatedPartyCompanyName);
        AssociatedPartiesPage.buttonSearch.click();
        AssociatedPartiesPage.tableCellName.click();
        AssociatedPartiesPage.buttonDelete.click();
    }

    @When("^Search by associated party name and verify \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchByAssociatedPartyNameAndVerify(String associatedPartyFirstName, String associatedPartyLastName)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Constants.apDetails = true;
        JsonHandling.readJSON();
        String associatedPartyName = null;
        if (associatedPartyFirstName.equals("")) {
            associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                    + Constants.getAssociatedPartyLastName();
        } else {
            associatedPartyName = associatedPartyFirstName + " "
                + associatedPartyLastName;
        }
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyName);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Reusable.verifySerachResultsInTable(AssociatedPartiesPage.tableCellName, associatedPartyName,
                "Associated Party Name", "Associated Party");
    }

    @When("^Search associated party by occupation \"([^\\\"]*)\"$")
    public void searchAssociatedPartyByOccupation(String associatedPartyOccupation) throws InterruptedException {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputOccupation, "Associated Party Occupation",
                associatedPartyOccupation);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Reusable.verifySerachResultsInTable(AssociatedPartiesPage.tableCellOccupation, associatedPartyOccupation,
                "Associated Party Occupation", "Associated Party");
    }

    @When("^Search associated party by primary activity \"([^\\\"]*)\"$")
    public void searchAssociatedPartyByPrimaryActivity(String associatedPartyPrimaryActivity)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputPrimaryActivity, "Associated Party Primary Activity",
                associatedPartyPrimaryActivity);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Reusable.verifySearchResultsInTableIgnoreCase(AssociatedPartiesPage.tableCellPrimaryActivity,
                associatedPartyPrimaryActivity, "Associated Party Primary Activity", "Associated Party");
    }

    @When("^Search associated party by type \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAssociatedPartyByType(String associatedPartyFirstName, String associatedPartyType)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyFirstName);
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonSupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes, "Supplementary Attributes Plus");
        }
        Element.select(AssociatedPartiesPage.dropdownAssociatedPartyType, "Associated Party Type",
                associatedPartyType);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Reusable.verifySerachResultsInTable(AssociatedPartiesPage.tableCellAssociatedPartyType, associatedPartyType,
                "Associated Party Type", "Associated Party");
    }

    @When("^Search associated party by source \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAssociatedPartyBySource(String associatedPartyFirstName, String associatedPartySource)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyFirstName);
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonSupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes, "Supplementary Attributes Plus");
        }
        Element.enterText(AssociatedPartiesPage.inputSource, "Associated Party's Source", associatedPartySource);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Reusable.verifySerachResultsInTable(AssociatedPartiesPage.tableCellSource, associatedPartySource,
                "Associated Party Source", "Associated Party");
    }

    @When("^Search associated party by category \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAssociatedPartyByCategory(String associatedPartyFirstName, String associatedPartyCategory)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyFirstName);
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonSupplementaryAttributes)) {
            Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes, "Supplementary Attributes Plus");
        }
        Element.select(AssociatedPartiesPage.dropdownSearchCategory, "Associated Party Category",
                associatedPartyCategory);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Reusable.verifySerachResultsInTable(AssociatedPartiesPage.tableCellCategory, associatedPartyCategory,
                "Associated Party Category", "Associated Party");
    }

    @When("^Search associated party by bankrupt \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAssociatedPartyByBankrupt(String associatedPartyFirstName, String bankrupt)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyFirstName);
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonCddKycRiskAttributes1)) {
            Element.click(AssociatedPartiesPage.plusButtonCddKycRiskAttributes1, "plusbutton CDDKYCRiskAttributes");
        }
        Element.select(AssociatedPartiesPage.inputBankrupt, "Bankrupt", bankrupt);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        if (!Element.isDisplayed(AssociatedPartiesPage.tableCellBankrupt)) {
            Element.click(AssociatedPartiesPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(AssociatedPartiesPage.checkboxBankrupt, "Bankrupt");
        }
        Reusable.verifySerachResultsInTable(AssociatedPartiesPage.tableCellBankrupt, bankrupt, "Bankrupt",
                "Associated Party");
    }

    @When("^Search associated party by sanctioned \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAssociatedPartyBySanctioned(String associatedPartyFirstName, String sanctionedStatus)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyFirstName);
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonCddKycRiskAttributes1)) {
            Element.click(AssociatedPartiesPage.plusButtonCddKycRiskAttributes1, "plusbutton CDDKYCRiskAttributes");
        }
        Element.select(AssociatedPartiesPage.inputSanctioned, "SanctionedStatus", sanctionedStatus);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        if (!Element.isDisplayed(AssociatedPartiesPage.tableCellSanctioned)) {
            Element.click(AssociatedPartiesPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(AssociatedPartiesPage.checkboxSanctioned, "Sanctioned");
        }
        Reusable.verifySerachResultsInTable(AssociatedPartiesPage.tableCellSanctioned, sanctionedStatus,
                "Sanctioned Status", "Associated Party");
    }

    @When("^Search associated party by on other watchlist \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAssociatedPartyByOnOtherWatchlist(String associatedPartyFirstName, String onOtherWatchlist)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyFirstName);
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonCddKycRiskAttributes1)) {
            Element.click(AssociatedPartiesPage.plusButtonCddKycRiskAttributes1, "plusbutton CDDKYCRiskAttributes");
        }
        Element.select(AssociatedPartiesPage.inputOnOtherWatchlist, "On Other Watch list", onOtherWatchlist);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        if (!Element.isDisplayed(AssociatedPartiesPage.tableCellOnOtherWatchlist)) {
            Element.click(AssociatedPartiesPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(AssociatedPartiesPage.checkboxOnOtherWatchlist, "On_Other_Watchlist");
        }
        Reusable.verifySerachResultsInTable(AssociatedPartiesPage.tableCellOnOtherWatchlist, onOtherWatchlist,
                "On Other Watch list", "Associated Party");
    }

    @When("^Search associated party by PEP \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAssociatedPartyByPep(String associatedPartyFirstName, String pepStatus)
            throws InterruptedException {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        if (Element.isDisplayed(AssociatedPartiesPage.plusButtonCddKycRiskAttributes1)) {
            Element.click(AssociatedPartiesPage.plusButtonCddKycRiskAttributes1, "plusbutton CDDKYCRiskAttributes");
        }
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyFirstName);
        Element.select(AssociatedPartiesPage.inputPep, "PEP", pepStatus);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        if (!Element.isDisplayed(AssociatedPartiesPage.tableCellPep)) {
            Element.click(AssociatedPartiesPage.buttonPlusMinusColumns, "+/- Columns");
            Element.javaScriptClick(AssociatedPartiesPage.checkboxPep, "PEP");
        }
        Reusable.verifySerachResultsInTable(AssociatedPartiesPage.tableCellPep, pepStatus, "PEP Status",
                "Associated Party");
    }

    @When("^Search associated party by tax number \"([^\"]*)\"$")
    public void searchAssociatedPartyByTaxNumber(String associatedPartyTaxNo)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        if (!associatedPartyTaxNo.equals("")) {
            Element.enterText(AssociatedPartiesPage.inputTaxNumber, "Tax Number", associatedPartyTaxNo);
            Constants.taxNo = associatedPartyTaxNo;
        } else {
            Constants.apDetails = true;
            JsonHandling.readJSON();
            Element.enterText(AssociatedPartiesPage.inputTaxNumber, "Tax Number", Constants.getTaxNo());
            Constants.taxNo = Constants.getTaxNo();
        }
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        if (!associatedPartyTaxNo.contains("%")) {
            Reusable.verifySerachResultsInTable(AssociatedPartiesPage.tableCellTaxNumber, Constants.taxNo, "Tax Number",
                    "Associated Party");
        }
    }

    @When("^Link associated party to new case \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAssociatedPartyToNewCase(String caseType,String consent) {
        WebElement we = AssociatedPartiesPage.imgNewCase;
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we);
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "Automation Case");
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", caseType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.select(CreateCasePage.dropdownConsent, "Consent Type", consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");
        Element.click(AllCasesPage.tableColumnCaseId, "CaseDetails");
        String headerText = Element.getText(CreateCasePage.headerText);
        String[] s2 = headerText.split(":");
        Constants.caseId = s2[2].replace(" ", "");
    }

    @When("^Select three associated parties from search result$")
    public void selectThreeAssociatedPartyFromSearchResult() {
        List<WebElement> partyCheckboxList = Element.getListOfAllElements(CustomersPage.tableColumnCheckBox);
        List<WebElement> partyNameList = Element.getListOfAllElements(AssociatedPartiesPage.tableCellName);
        Constants.associatedPartyName = "";
        for (int i = 0; i < 3; i++) {
            String selectedPartyName = partyNameList.get(i).getText();
            Constants.associatedPartyName = Constants.associatedPartyName + selectedPartyName + ",";
            Element.javaScriptClickWebElement(partyCheckboxList.get(i), "Check Box of " + selectedPartyName);
        }
    }

    @When("^Select checkbox associated party from search result$")
    public void selectCheckboxAssociatedPartyFromSearchResult() {
        List<WebElement> partyCheckboxList = Element.getListOfAllElements(CustomersPage.tableColumnCheckBox);
        List<WebElement> partyNameList = Element.getListOfAllElements(AssociatedPartiesPage.tableCellName);
        Constants.associatedPartyName = "";
        for (int i = 0; i < 1; i++) {
            String selectedPartyName = partyNameList.get(i).getText();
            Constants.associatedPartyName = Constants.associatedPartyName + selectedPartyName + ",";
            Element.javaScriptClickWebElement(partyCheckboxList.get(i), "Check Box of " + selectedPartyName);
        }
    }

    @When("^Link associated party to current case \"([^\\\"]*)\"$")
    public void linkAssociatedPartyToCurrentCase(String successMessage) {
        Element.click(AssociatedPartiesPage.imgButtonLinkToCurrentCase,
                "Link selected Associated Parties to the Current Case");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
    }

    @When("^Link associated party to current Alert \"([^\\\"]*)\"$")
    public void linkAssociatedPartyToCurrentAlert(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(AssociatedPartiesPage.tabsSubject,"Subject");
            Element.click(AssociatedPartiesPage.tabAssociatedParty,"AssociatedParty");
            Element.click(AssociatedPartiesPage.imgButtonLinkToCurrentAlert,
                    "Link selected Associated Parties to the Current Alert");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        } else {
            if (!Element.isDisplayed(AssociatedPartiesPage.imgButtonLinkToCurrentAlert)) {
                Allure.step("Current Alert icon is not shown");
            } else {
                fail("Current Alert icon is shown");
            }
        }
    }

    @When("^Link associated party to current Alert other user$")
    public void linkAssociatedPartyToCurrentAlertOtherUser() throws InterruptedException {
        {
            if (!Element.isDisplayed(AssociatedPartiesPage.imgButtonLinkToCurrentAlert)) {
                Allure.step("Current Alert icon is not shown");
            } else {
                fail("Current Alert icon is shown");
            }
        }
    }

    @When("^Link associated party to existing case \"([^\\\"]*)\"$")
    public void linkAssociatedPartyToExistingCase(String successMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        {
            Element.click(AssociatedPartiesPage.imgButtonLinkToExistingCase,
                    "Link Associated Parties to an existing case");
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
            Element.click(AllCasesPage.searchButton, "Search");
            Element.waitFor(2000);
            List<WebElement> caseId = Element.getListOfAllElements(AllCasesPage.tableColumnCaseId);
            Constants.caseId = Element.getText(AllCasesPage.tableColumnCaseId);
            boolean val = false;
            WebElement newEle;
            int x;
            for (int i = 0; i < caseId.size(); i++) {
                x = i + 1;
                try {
                    try {
                        newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                        val = newEle.isDisplayed();
                    } catch (Exception e) {
                        val = false;
                    }
                    if (val) {
                        //empty block
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
                if (!val) {
                    Constants.caseId = caseId.get(i).getText();
                    Element.javaScriptClick(driver.findElement(
                            By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")),
                            "Case ID " + Constants.caseId);
                    break;
                }
            }
            Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
        }
    }

    @When("^Create case on select party \"([^\\\"]*)\"$")
    public void createCaseOnSelectParty(String successMessage) {
        Element.click(AssociatedPartiesPage.checkboxAssociatedParties, "Associated Party check box");
        Element.mouseOver(AssociatedPartiesPage.imgButtonCreateCaseForSelectedAssociatedParty, "Create Case Icon");
        Element.click(AssociatedPartiesPage.optionCreateCaseAmlManualSar, "AML - Manual SAR");
        String actualSuccessMessage = Element.getText(AssociatedPartiesPage.labelSuccessMessage).trim();
        String headerText = Element.getText(HomePage.headerText);
        String[] s1 = headerText.split(":");
        caseId = s1[2].replace(" ", "");
        if (actualSuccessMessage.equals(successMessage)) {
            Allure.step("The New case created with case ID:\"+case_ID");
        } else {
            fail("The New case not created");
        }
        Element.click(HomePage.buttonBack, "Back");
        Element.scrolldown();
    }

    @When("^Link party to existing case \"([^\\\"]*)\"$")
    public void linkPartyToExistingCase(String successMessage) {
        Element.click(AssociatedPartiesPage.checkboxAssociatedParties, "Associated Party check box");
        Element.click(AssociatedPartiesPage.imgButtonLinkToExistingCase, "Link to existing case");
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", caseId);
        Element.click(AllCasesPage.searchButton, "Search");
        Element.click(AllCasesPage.tableColumnSelectCase, "Select Case");
        String headerText = Element.getText(HomePage.headerText);
        String actualSuccessMessage = Element.getText(AssociatedPartiesPage.labelSuccessMessage).trim();
        String[] s1 = headerText.split(":");
        String caseId = s1[2].replace(" ", "");
        if (actualSuccessMessage.equals(successMessage)) {
            Allure.step("The associated party linked to existing case ID");
        } else {
            fail("The associated party not linked to existing case ID:\"+case_ID");
        }
        Element.click(HomePage.buttonBack, "Back");
        Element.scrolldown();
    }

    @When("^Create Alert on selected party \"([^\\\"]*)\"$")
    public void createAlertOnSelectedParty(String successMessage) {
        Element.click(AssociatedPartiesPage.checkboxAssociatedParties, "Associated Party check box");
        Element.mouseOver(AssociatedPartiesPage.imgButtonCreateAlertForSelectedAssociatedParty,
                "Create Alert Icon");
        Element.click(AssociatedPartiesPage.optionCreateAlertAmlManualSar, "AML - Manual SAR");
        String actualSuccessMessage = Element.getText(AssociatedPartiesPage.labelSuccessMessage).trim();
        String headerText = Element.getText(HomePage.headerText);
        String[] s1 = headerText.split(":");
        String alertId = s1[2].replace(" ", "");
        if (actualSuccessMessage.equals(successMessage)) {
            Allure.step("The New alert created with alert ID");
        } else {
            fail("The New alert not created");
        }
    }

    @When("^Link associated via subjects \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAssociatedViaSubjects(String associatedPartyFirstName, String associatedPartyLastName,
            String SuccessMessage) throws InterruptedException {
        Element.click(AllCasesPage.imgButtonSubjectsDropdown, "Subject Tab");
        Element.click(AllCasesPage.listDropdownAssociatedParties, "Associated parties");
        Element.click(CustomersPage.imgButtonLinkAssociatedPartyArrow, "Link Associated Party");
        String associatedPartyName = associatedPartyFirstName + " " + associatedPartyLastName;
        Constants.associatedPartyName = associatedPartyName;
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyName);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        while (Element.isDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Element.click(AssociatedPartiesPage.tableCellName, "Associated_PartyName");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", SuccessMessage);
    }

    @When("^Create case associated party details$")
    public void createCaseAssociatedPartyDetails() {
        Element.javaScriptClick(AssociatedPartiesPage.createCaseViaDetailsDropdown, "Create Case Dropdown");
        Element.javaScriptClick(AssociatedPartiesPage.createCaseViaDetailsManualSar, "Manual SAR");
    }

    @When("^Create Alert associated party details$")
    public void createAlertAssociatedPartyDetails() throws InterruptedException {
        Element.click(AssociatedPartiesPage.linkAlertTab, "Alerts Tab");
        Element.click(AssociatedPartiesPage.imgButtonCreateAlertOnThisAssociatedParty,
                "Create an Alert on this Associated Party icon");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No","");
    }

    @When("^Open associated party$")
    public static void openAssociatedParty() {
        String assocName = Element.getText(AssociatedPartiesPage.tableCellName);
        Element.click(AssociatedPartiesPage.tableCellName, "Associated Party Name " + assocName);
        Constants.associatedPartyName = assocName;
    }

    @When("^Search associated party \"([^\"]*)\",\"([^\"]*)\"$")
    public void searchAssociatedParty(String name, String associatedPartyType) throws Throwable {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Name", name);
        visibilityOfElement(AssociatedPartiesPage.plusButtonSupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdownAssociatedPartyType, "Associated Party Type",
                associatedPartyType);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        WebDriverWait wait = new WebDriverWait(driver,(60));
        wait.until(ExpectedConditions.elementToBeClickable(AssociatedPartiesPage.tableCellName));
        if (Constants.mainSubject.equalsIgnoreCase(""))
        {
            Constants.mainSubject = Element.getText(AssociatedPartiesPage.tableCellName);
        } else {
            Constants.otherCustomer = Element.getText(AssociatedPartiesPage.tableCellName);
        }
        Element.javaScriptClick(AssociatedPartiesPage.tableCellName, "AssociatedParty");
    }

    @When("^Link (\\d+) associated parties current case \"([^\"]*)\",\"([^\"]*)\"$")
    public void linkAssociatedPartiesCurrentCase(int limit, String name, String associatedPartyType) throws Throwable {
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Name", name);
        visibilityOfElement(AssociatedPartiesPage.plusButtonSupplementaryAttributes);
        Element.click(AssociatedPartiesPage.plusButtonSupplementaryAttributes, "Supplementary Attributes Plus");
        Element.select(AssociatedPartiesPage.dropdownAssociatedPartyType, "Associated Party Type",
                associatedPartyType);
        Element.click(AssociatedPartiesPage.buttonSearch, "search button");
        Element.scrolldown();
        WebDriverWait wait = new WebDriverWait(driver,(60));
        int next = limit / 20;
        limit = limit % 20;
        for (int i = 0;i < next;i++) {
            wait.until(ExpectedConditions.visibilityOfAllElementsLocatedBy(AssociatedPartiesPage.tableCellName));
            Element.javaScriptClick(CustomersPage.checkboxCustomerAll, "CustomerList");
            Element.scrolldown();
            Element.javaScriptClick(CustomersPage.buttonNextPage, "NextPage");
            Element.scrollUp();
        }
        for (int i = 1;i <= limit;i++)
        {
            wait.until(ExpectedConditions.visibilityOfAllElements(driver.findElement(By.xpath("(//td[contains(@class,'check')])[" + i + "]"))));
            if (i == 5 || i == 10)
            {
                Element.scrolldown();
            }
            driver.findElement(By.xpath("(//td[contains(@class,'check')])[" + i + "]")).click();
        }
        Element.scrollUp();
        Element.javaScriptClick(AssociatedPartiesPage.imgButtonLinkToCurrentCase, "LinkToCurrentCase");
    }

    @When("^Delete existing associated party data after link$")
    public void deleteExistingAssociatedPartyDataAfterLink() throws Throwable {
        Element.scrolldown();
        List<WebElement> elements = Element.getListOfAllElements(AssociatedPartiesPage.tableAssociatedParty);
        for (int k = 1; k <= elements.size(); k++) {
            String text = driver.findElement(By.xpath(
                    "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                            + k + "]"))
                    .getText();
            if (!text.equalsIgnoreCase(Constants.mainSubject)) {
                driver.findElement(By.xpath(
                        "(//table[contains(@id,'LBG_EIM_Case_OtherAssociatedParties_interactiveListTable')]//tbody//tr//td[contains(@class,'ASSOCIATED_PARTY_NAME')]//a)["
                                + k + "]"))
                        .click();
                Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                List<WebElement> list = driver.findElements(By.xpath("//img[@class='ab-image popupImg']"));
                int n = 1;
                for (int i = 0; i < list.size(); i++) {
                    try {
                        driver.findElement(By.xpath("(//img[@class='ab-image popupImg'])[" + n + "]")).click();
                        visibilityOfElement(CustomersPage.editDelete);
                        Element.javaScriptClick(CustomersPage.editDelete, "Delete");
                    } catch (Exception e) {
                        n = n + 1;
                        Element.click(CustomersPage.linkClose, "close");
                    }
                }
                Element.click(CustomersPage.backArrow, "backarrow");
                Element.scrolldown();
            }
        }
    }

    @When("^Get gender value for associated parties$")
    public void getGenderValueForAssociatedParties() throws Throwable {
        List<WebElement> Elements = Element.getListOfAllElements(AssociatedPartiesPage.tableCellName);
        for (int i = 1; i <= Elements.size(); i++) {
            Element.scrolldown();
            String text = driver.findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + i + "]"))
                    .getText();
            driver.findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + i + "]")).click();
            Element.javaScriptClick(AssociatedPartiesPage.tabAssociatedParty, "AssociatedTab");
            if (text.equalsIgnoreCase(Constants.mainSubject)) {
                Constants.genderByValue1 = Element.getText(AssociatedPartiesPage.genderValue).trim();
            } else {
                Constants.genderByValue2 = Element.getText(AssociatedPartiesPage.genderValue).trim();
            }
            Element.click(CustomersPage.backArrow, "BackArrow");
        }
    }

    @When("^Select associated party name on associated party information$")
    public void selectAssociatedPartyNameOnAssociatedPartyInformation() throws Throwable {
        Element.javaScriptClick(By.xpath("//a[@id='LBG_EIM_AssocInfo_TreeViewtab']"), "AssociatedTab");
        Element.javaScriptClick(AssociatedPartiesPage.tableCellName, "linkassociated1");
    }

    @When("^Make note of \"([^\"]*)\" value for parties$")
    public void makeNoteOfTheNationalityValueForParties(String arg1) throws Throwable {
        List<WebElement> elements = Element.getListOfAllElements(AssociatedPartiesPage.tableCellName);
        for (int k = 1;k <= elements.size();k++)
        {
            final String subject = driver.findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + k + "]"))
                        .getText();
            driver.findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + k + "]")).click();
            Element.javaScriptClick(AssociatedPartiesPage.tabAssociatedPartySummary, "AssociatedPartySummary");
            Element.select(AssociatedPartiesPage.dropdownNationality1, "Nationality", arg1);
            Element.javaScriptClick(CustomersPage.editSave, "save");
            if (subject.equalsIgnoreCase(Constants.mainSubject))
            {
                Constants.nationality1 = arg1;
            } else {
                Constants.nationality2 = arg1;
            }
            Element.click(CustomersPage.backArrow, "backarrow");
            Element.scrolldown();
        }
    }

    @Then("^Verify updated dropdown in disclosure is not reflected in customer screen \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyUpdatedDropdownInDisclosureIsNotReflectedInCustomerScreen(String nationality1, String nationality2) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        WebElement we = driver.findElement(AllCasesPage.imgButtonSubjectsDropdown);
        WebElement we1 = driver.findElement(AllCasesPage.linkAssociatedParties);
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        Element.scrolldown();
        String text = "";
        int count = 1;
        while (count <= 2) {
            String customer;
            WebElement element = driver
                        .findElement(By.xpath("(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[" + count + "]"));
            customer = element.getText();
            Element.javaScriptClickWebElement(element, "Customer");
            Element.javaScriptClick(AssociatedPartiesPage.tabAssociatedPartySummary, "AssociatedPartySummary");
            text = Element.getSelectedDropdownValue(AssociatedPartiesPage.dropdownNationality);
            if (customer.equalsIgnoreCase(Constants.mainSubject)) {
                assertNotSame(Constants.nationality1, text);
                Element.select(AssociatedPartiesPage.dropdownNationality1,"Nationality",nationality1);
                Constants.nationality1 = nationality1;
            } else {
                assertNotSame(Constants.nationality2, text);
                Element.select(AssociatedPartiesPage.dropdownNationality1,"Nationality",nationality2);
                Constants.nationality2 = nationality2;
            }
            Element.click(CustomersPage.backArrow, "BackArrow");
            Element.scrolldown();
            count++;
        }
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");
    }

    @Then("^Verify updated nationality in customer screen is not reflected in disclosure$")
    public void verifyUpdatedNationalityInCustomerScreenIsNotReflectedInDisclosure() throws Throwable {
        Element.scrolldown();
        String actual;
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        actual = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownNationality);
        assertNotSame(Constants.nationality1, actual);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
        Element.scrolldown();
        Element.javaScriptClick(AllDisclosuresPage.linkOtherSubject, "OtherSubject");
        actual = Element.getSelectedDropdownValue(AllDisclosuresPage.dropdownNationality);
        assertNotSame(Constants.nationality1, actual);
        Element.click(AllDisclosuresPage.buttonValidateAndSave, "Validate and Save");
    }

    @When("^Navigate to subject search customer$")
    public void navigateToSubjectSearchCustomer() throws Throwable {
        Element.click(AssociatedPartiesPage.tabsSubject, "subject");
        Element.click(AssociatedPartiesPage.imgButtonLinkAnotherCustomer, "link subject");
    }

    @Then("^Verify screen is fit to full size$")
    public void verifyScreenIsFitToFullSize() throws Throwable {
        Element.screenShot("C:\\LBGAutomationPack_08Nov\\lbg-test\\target");
    }

    @Then("^Link associated party to new Alert$")
    public void linkAssociatedPartyToNewAlert() throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(AssociatedPartiesPage.alertTab, "Alert Tab");
        Element.javaScriptClick(AssociatedPartiesPage.createAlertImg, "Create Alert");
        Element.click(CustomersPage.imgButtonCreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                "Large cash withdrawal amount(s)", "", "No", "");
    }

    @Then("^Link associated party to customer \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAssociatedPartyToCustomer(String customerId, String customerCategory, String successMessage)
            throws InterruptedException {
        Element.javaScriptClick(CustomersPage.subjectsTab, "subjectTab");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(AssociatedPartiesPage.linkCustomer, "linkAnotheCustomer");
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CustomersPage.inputCustomerId, "Customer Id", customerId);
        Element.select(CustomersPage.selectCategory, "Customer Category", customerCategory);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        Element.click(CustomersPage.selectCustomer, "select Customer");
        Element.waitFor(2000);
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
    }

    @Then("^Link associated party to another associated party \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAssociatedPartyToAnotherAssociatedParty(String associatedPartyFirstName,
            String associatedPartyLastName, String successMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.javaScriptClick(CustomersPage.subjectsTab, "Subjects");
        Element.click(AssociatedPartiesPage.tabAssociatedParty, "Associated Parties");
        Element.javaScriptClick(AllAlertsPage.imgButtonLinkAssociatedPartyToAlert, "Link Associated Party");
        if (!associatedPartyFirstName.equals("") || !associatedPartyLastName.equals("")) {
            String associatedPartyName = associatedPartyFirstName + " " + associatedPartyLastName;
            Element.enterText(AssociatedPartiesPage.enterApName, "Associated Party Name", associatedPartyName);
        } else {
            String associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                    + Constants.getAssociatedPartyLastName();
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                    associatedPartyName);
        }
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        Element.waitFor(2000);
        Element.scrolldown();
        Element.waitFor(2000);
        Element.click(AssociatedPartiesPage.selectAssocPartyNameFromTable, "Associated Party Name");
        Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Suucess Message", SuccessMessage);
    }

    @When("^Update and verify CDD KYC risk factor \"([^\\\"]*)\"$")
    public void updateAndVerifyCddKycRiskFactor(String successMessage) throws InterruptedException {
        Element.javaScriptClick(CustomersPage.subjectsTab, "Subjects");
        Element.click(CustomersPage.summaryTab, "Summary Tab");
        Element.click(AssociatedPartiesPage.associatedInformationTab, "AssociatedInformationTab Tab");
        Element.click(AssociatedPartiesPage.pepImg, "PEP");
        Element.select(AssociatedPartiesPage.inputPepFlag, "PEP Flag", "Yes");
        Element.select(AssociatedPartiesPage.inputPepType, "PEP Type", "Domestic");
        Element.enterText(AssociatedPartiesPage.pepComment, "PEP Comment", "Test");
        Element.click(AssociatedPartiesPage.pepSaveButton, "SavePEP");
        Element.enterText(AssociatedPartiesPage.sourceOfFund, "SourceOFFund", "TestFunds");
        Element.click(AssociatedPartiesPage.sanctionedImg, "SanctionedImg");
        Element.select(AssociatedPartiesPage.selectSanctionedDropDown, "selectSanctionedDropDown", "No");
        Element.click(AssociatedPartiesPage.sanctionSaveButton, "SavePEP");
        Element.click(AssociatedPartiesPage.watchlistImg, "watchListFlag");
        Element.select(AssociatedPartiesPage.watchlistFlag, "watchListFlag Flag", "No");
        Element.click(AssociatedPartiesPage.saveWatchlistButton, "saveWatchlistBTN");
        Element.select(AssociatedPartiesPage.bankrupt, "bankrupt Flag", "No");
        Element.click(AssociatedPartiesPage.saveKycCddButton, "Save KYCCDDButon");
        Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Suucess Message", successMessage);
    }

    @Then("^Create new Alert from associated party \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromAP(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.scrolldown();
        Element.javaScriptClick(AssociatedPartiesPage.alertTab, "Alert Tab");
        Element.javaScriptClick(AssociatedPartiesPage.createAlertImg, "Create Alert");
        Element.click(CustomersPage.imgButtonCreateAlertOnSelectCustomers,
                "Image icon:Create Alert on Selected Customers");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @Then("^Create new Alert from associated party through main action \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromApThroughMainAction(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.javaScriptClick(CustomersPage.createNewAlertFromMainAction, "Create NewAlert FromMain");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @Then("^Create new Alert from selected associated party \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromFromSelectedAp(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.javaScriptClick(AssociatedPartiesPage.createAlertOnSelectedAP, "Create NewAlert From Selected AP");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @When("^Create new case from associated party \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromAssociatedParty(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(2000);
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTab, "Case Tab");
        Element.javaScriptClick(CustomersPage.createCaseAp, "createNewCase");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Create new case from associated party through main action \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromApThroughMainAction(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Create new case from selected associated party \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromSelectedAp(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(AssociatedPartiesPage.createCaseOnSelectedAP, "Create New Case From Selected AP");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Create new consent case from associated party \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewConsentCaseFromAp(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(2000);
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTab, "Case Tab");
        Element.javaScriptClick(CustomersPage.createCaseAp, "createNewCase");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateConsentCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @Then("^Verify related as dropdown values$")
    public void verifyRelatedAsDropdownValues() {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjects, "Subjects");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(CustomersPage.relatedAsBubble, "CusAsBubble");
        Element.waitFor(2000);
        String relationTypeActual = Element.getText(AssociatedPartiesPage.relatedAsDropdown);
        String[] relationTypeArrayActual = relationTypeActual.split("\n");
        String relationAsExpectedArray = "Acquaintance,Alias,Area,Banker Beneficiary,Beneficiary,Co-Habits,Financial,Institution,Intermediary,Introducer,Investigator,Joint Account Holder,Operational,Other,Payment,Payment Source,Policy Holder,Prevented By,Reported By,Shareholder,Shares,Staff Member,Subsidiary,Third Party,Unknown";
        String[] relationAsExpected = relationAsExpectedArray.split(",");
        List<String> relationTypeExpected = new ArrayList<>(Arrays.asList(relationAsExpected));
        for (String a:relationTypeArrayActual) {
            if (relationTypeExpected.contains(a)) {
                //empty block
            } else {
                fail(a + ": not displayed in relatedAs dropdown");
            }
        }
    }


    @Then("^Verify relationship type dropdown values$")
    public void verifyRelationshipTypeDropdownAp() {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjects, "Subjects");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(CustomersPage.relatedAsBubble, "CusAsBubble");
        Element.waitFor(2000);
        String relationTypeActual = Element.getText(AssociatedPartiesPage.relationshipTypeDropDown);
        String[] relationTypeArrayActual = relationTypeActual.split("\n");
        String[] relationTypeExpectedArray = {"Business","Legal","Other","Professional"};
        List<String> relationTypeExpected = new ArrayList<>(Arrays.asList(relationTypeExpectedArray));
        for (String a:relationTypeArrayActual) {
            if (relationTypeExpected.contains(a)) {
                //empty block
            } else {
                fail(a + ": not displayed in relation type dropdown");
            }
        }
    }

    @Then("^Verify relationship status dropdown values$")
    public void verifyRelationshipDropdownValues() {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjects, "Subjects");
        Element.click(CustomersPage.customerTab, "customerTab");
        Element.click(CustomersPage.relatedAsBubble, "CusAsBubble");
        Element.waitFor(2000);
        String relationshipActual = Element.getText(AssociatedPartiesPage.relationshipStatusDropdown);
        String[] relationshipArrayActual = relationshipActual.split("\n");
        String relationAsExpectedArray = "Current,Past";
        String[] relationAsExpected = relationAsExpectedArray.split(",");
        List<String> relationTypeExpected = new ArrayList<>(Arrays.asList(relationAsExpected));
        for (String a:relationshipArrayActual) {
            if (relationTypeExpected.contains(a)) {
                //empty block
            } else {
                fail(a + ": not displayed in relation ship staus dropdown");
            }
        }
    }

    @Then("^Verify possibility to save relationship status to current \"([^\\\"]*)\"$")
    public void verifyPossibilityToSaveRelationshipStatusToCurrent(String successMessage) {
        Element.waitFor(2000);
        Element.select(AssociatedPartiesPage.relationshipTypeDropDown, "Status Type", "Current");
        Element.click(AssociatedPartiesPage.saveRelatedAsDetails,"Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
    }
}