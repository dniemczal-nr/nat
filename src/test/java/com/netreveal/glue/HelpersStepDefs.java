package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.DisclosureNarrativePage;
import com.netreveal.pages.EimApproveDisclosurePage;
import com.netreveal.pages.EimDeclineDisclosurePage;
import com.netreveal.pages.EimSearchDisclosuresPage;
import com.netreveal.pages.caseDetailsPages.CaseDetailsPage;
import com.netreveal.pages.menuItems.myWork.CreateCasePage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Waits;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

public class HelpersStepDefs extends BasePage<HelpersStepDefs> {
    StepDefs stepDefs = new StepDefs();
    GenericStepDefs genericStepDefs = new GenericStepDefs();
    Waits waits = new Waits();

    private CreateCasePage createCasePage;
    private CaseDetailsPage caseDetailsPage;
    private DisclosureNarrativePage disclosureNarrativePage;
    private EimSearchDisclosuresPage eimSearchDisclosuresPage;
    private EimApproveDisclosurePage eimApproveDisclosurePage;
    private EimDeclineDisclosurePage eimDeclineDisclosurePage;

    @Then("^I create \"(.*)\" cases with disclosure in status new disclosure:$")
    public void iCreateCasesWithDisclosureInStatusNewDisclosure(int casesCount, DataTable dataTable) {
        for (int i = 0; i < casesCount; i++) {
            // Create Case
            stepDefs.iAmOnMainMenu();
            stepDefs.iOpenMenuItem("My Work->My Cases->Create Case");
            SimpleSupport simpleSupport = new SimpleSupport();
            simpleSupport.setCreateCase(dataTable.asMaps(String.class, String.class));
            createCasePage = CreateCasePage.initCreateCasePage();
            createCasePage.fillCreateNewCaseFields(simpleSupport.getCreateCase());

            // Create Disclosure
            caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            caseDetailsPage.clickKeyActionButton("Create Disclosure");
            disclosureNarrativePage = DisclosureNarrativePage.initCreateDisclosurePage();
            disclosureNarrativePage.createDisclosure(20);
        }
    }


    @Then("^I create \"(.*)\" cases with disclosure in status disclosure pending approval:$")
    public void iCreateCasesWithDisclosureInStatusDisclosurePendingApproval(int caseCount, DataTable dataTable)
            throws Throwable {
        for (int i = 0; i < caseCount; i++) {
            iCreateCasesWithDisclosureInStatusNewDisclosure(1, dataTable);
            caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            genericStepDefs.iClickOnLinkWithText("Content");
            genericStepDefs.iClickOnLinkWithText("Disclosures");
            stepDefs.iStartToEditFirstDisclosureInCaseOnCaseDetailsScreen();
            SimpleSupport simpleSupport = new SimpleSupport();
            simpleSupport.setCreateOrEditDisclosure(dataTable.asMaps(String.class, String.class));
            stepDefs.iClickOnKeyActionSectionOnEditDisclosureScreen("Recommend for Approval");
            stepDefs.iFillApprovalFormWithFollowingDataOnEIMSubmitDisclosureForApprovalScreen(dataTable);
        }
    }

    @Then("^I approve \"(.*)\" disclosures:$")
    public void iApproveDisclosures(int disclosuresCount, DataTable dataTable) throws Throwable {
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("My Work->My Disclosures->Pending");
        waits.waitForElementVisibility(By.xpath("//td/input[@type='checkbox']"));
        int counter = 0;
        for (WebElement checkbox : driver.findElements(By.xpath("//td/input[@type='checkbox']"))) {
            checkbox.click();
            counter++;
            if (counter >= disclosuresCount) {
                break;
            }
        }
        genericStepDefs.iClickOnLinkWithText("Approve");
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setEimSubmitDisclosure(dataTable.asMaps(String.class, String.class));
        eimApproveDisclosurePage = EimApproveDisclosurePage.initPage();
        eimApproveDisclosurePage.fillActionCommentForm(simpleSupport.getEimSubmitDisclosure());
    }

    @Then("^I decline \"(.*)\" disclosures:$")
    public void iDeclineDisclosures(int disclosuresCount, DataTable dataTable) throws Throwable {
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("My Work->My Disclosures->Pending");
        waits.waitForElementVisibility(By.xpath("//td/input[@type='checkbox']"));
        int counter = 0;
        for (WebElement checkbox : driver.findElements(By.xpath("//td/input[@type='checkbox']"))) {
            checkbox.click();
            counter++;
            if (counter >= disclosuresCount) {
                break;
            }
        }
        genericStepDefs.iClickOnLinkWithText("Decline");
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setEimSubmitDisclosure(dataTable.asMaps(String.class, String.class));
        eimDeclineDisclosurePage = EimDeclineDisclosurePage.initPage();
        eimDeclineDisclosurePage.fillActionCommentForm(simpleSupport.getEimSubmitDisclosure());
    }

    @Then("^I disclose \"(.*)\" disclosures:$")
    public void iDiscloseDisclosures(int disclosureCount, DataTable dataTable) throws Throwable {
        for (int i = 0; i < disclosureCount; i++) {
            stepDefs.iAmOnMainMenu();
            stepDefs.iOpenMenuItem("Group Work->All Disclosures");
            stepDefs.iProvideAndSubmitASearchCriteriaOnEIMSearchDisclosuresScreen(dataTable);
            stepDefs.iOpenTheFirstNotLockedCaseFromMatchingDisclosuresOnEIMSearchDisclosuresScreen();
            genericStepDefs.iClickOnLinkWithText("Content");
            genericStepDefs.iClickOnLinkWithText("Disclosures");
            stepDefs.iStartToEditFirstDisclosureInCaseOnCaseDetailsScreen();
            stepDefs.iClickOnKeyActionSectionOnEditDisclosureScreen("File Disclosure");
            stepDefs.iFillFileFormWithFollowingDataOnEIMFileDisclosureScreen(dataTable);
        }
    }
}
