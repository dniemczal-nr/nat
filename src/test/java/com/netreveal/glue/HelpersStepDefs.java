package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.DisclosureNarrativePage;
import com.netreveal.pages.EimApproveDisclosurePage;
import com.netreveal.pages.EimDeclineDisclosurePage;
import com.netreveal.pages.caseDetailsPages.CaseDetailsPage;
import com.netreveal.pages.menuItems.myWork.CreateCasePage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;

public class HelpersStepDefs extends BasePage<HelpersStepDefs> {
    StepDefs stepDefs = new StepDefs();
    GenericStepDefs genericStepDefs = new GenericStepDefs();
    Waits waits = new Waits();
    private CaseDetailsPage caseDetailsPage;
    private CreateCasePage createCasePage;
    private DisclosureNarrativePage disclosureNarrativePage;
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
            disclosureNarrativePage = DisclosureNarrativePage.initDisclosureNarrativePage();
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
            stepDefs.iFillApprovalFormWithFollowingDataOnEimSubmitDisclosureForApprovalScreen(dataTable);
        }
    }

    @Then("^I approve \"(.*)\" disclosures:$")
    public void iApproveDisclosures(int disclosuresCount, DataTable dataTable) throws Throwable {
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("My Work->My Disclosures->Pending");
        waits.waitForElementVisibility(By.xpath("//td/input[@type='checkbox']"));
        List<WebElement> checkboxes = driver.findElements(By.xpath("//td/input[@type='checkbox']"));
        for (int i = 0; i < disclosuresCount; i++) {
            checkboxes.get(i).click();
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
        List<WebElement> checkboxes = driver.findElements(By.xpath("//td/input[@type='checkbox']"));
        for (int i = 0; i < disclosuresCount; i++) {
            checkboxes.get(i).click();
        }
        genericStepDefs.iClickOnLinkWithText("Decline");
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setEimSubmitDisclosure(dataTable.asMaps(String.class, String.class));
        eimDeclineDisclosurePage = EimDeclineDisclosurePage.initEimDeclineDisclosurePage();
        eimDeclineDisclosurePage.fillActionCommentForm(simpleSupport.getEimSubmitDisclosure());
    }

    @Then("^I disclose \"(.*)\" disclosures:$")
    public void iDiscloseDisclosures(int disclosureCount, DataTable dataTable) throws Throwable {
        for (int i = 0; i < disclosureCount; i++) {
            stepDefs.iAmOnMainMenu();
            stepDefs.iOpenMenuItem("Group Work->All Disclosures");
            stepDefs.iProvideAndSubmitASearchCriteriaOnEimSearchDisclosuresScreen(dataTable);
            stepDefs.iOpenTheFirstNotLockedCaseFromMatchingDisclosuresOnEimSearchDisclosuresScreen();
            genericStepDefs.iClickOnLinkWithText("Content");
            genericStepDefs.iClickOnLinkWithText("Disclosures");
            stepDefs.iStartToEditFirstDisclosureInCaseOnCaseDetailsScreen();
            stepDefs.iClickOnKeyActionSectionOnEditDisclosureScreen("File Disclosure");
            stepDefs.iFillFileFormWithFollowingDataOnEimFileDisclosureScreen(dataTable);
        }
    }

    @Then("^I send all files from \"(.*)\" path to queue \"(.*)\"$")
    public void iSendAllFilesFromPathToQueue(String localPath, String queue) {
        File[] files = new File(localPath).listFiles();
        for (File file : files) {
            if (file.isFile()) {
                try {
                    byte[] encoded = Files.readAllBytes(Paths.get(file.getAbsolutePath()));
                    String content = new String(encoded, StandardCharsets.US_ASCII);
                    new Utils().putMsgToQueue(queue, content);
                } catch (IOException e) {
                    System.out.println("Could not read file" + file.getName());
                } catch (Throwable throwable) {
                    throwable.printStackTrace();
                }
            }
        }
    }
}
