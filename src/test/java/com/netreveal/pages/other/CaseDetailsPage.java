package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.Map;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//table[@data-screen-name=\"AML__iCaseDetails_v32\"]")
    private WebElement caseDetailsPageScreen;

    @FindBy(id = "EIM_Narrative_3tab")
    private WebElement investigationSectionButton;

    @FindBy(id = "EIM_NarrativeSARtab")
    private WebElement sarNarrativeSectionButton;

    @FindBy(id = "EIM_Narrative_3__EIM_CaseNarrative_2")
    private WebElement investigationTextArea;

    @FindBy(id = "EIM_NarrativeSAR__EIM_CaseSARNarrative_3")
    private WebElement sarNarrativeTextArea;

    @FindBy(id = "EIM_Narrative_3EIM_UpdateNarrative10_spanicon")
    private WebElement investigationSaveButton;

    @FindBy(id = "EIM_NarrativeSAREIM_UpdateSARNarrative1_spanicon")
    private WebElement sarSaveButton;

    @FindBy(id = "F_EIM_uSarSignOff_spanicon")
    private WebElement sarSignOffButton;

    @FindBy(id = "F_EIM_u4eye_spanicon")
    private WebElement forEyeButton;

    @FindBy(id = "F_EIM_uRequestForInfo_spanicon")
    private WebElement requestForInfoButton;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__TypeSubType_RO_v32 ')]")
    private WebElement caseTypeSubtype;

    @FindBy(xpath = "//a[@id=\"AML__CaseDetails_CaseManagement_RO_v32\"]/img")
    private WebElement caseManagementExpander;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__CaseDetails_Status ')]")
    private WebElement caseStatus;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AssignedTo_RO_v32 ')]")
    private WebElement caseAssignee;

    @FindBy(xpath = "//table[@id=\"EIM_CaseEntitiesAlerts_interactiveListTable\"]/tbody")
    private WebElement alertIdCasesTabBody;

    @FindBy(id = "EIM_CaseEntitiesAlerts_interactiveListTable_EIM_CaseEntitiesAlerts_AlertID_filterCell_0")
    private WebElement alertIdSarReviewCasesInputSearch;


    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void iAmOnCaseDetailsPageAndICompleteSection(String sectionName) {
        waits.waitForElementVisibility(caseDetailsPageScreen);
        switch (sectionName.toLowerCase()) {
            case "investigation":
                waits.waitForElementToBeClickableAndClick(investigationSectionButton);
                waits.waitForElementVisibility(investigationTextArea);
                investigationTextArea.sendKeys("Investigation section - test narrative");
                waits.waitForElementToBeClickableAndClick(investigationSaveButton);
                break;
            case "sar":
                waits.waitForElementToBeClickableAndClick(sarNarrativeSectionButton);
                sarNarrativeTextArea.sendKeys("Sar section - test narrative");
                waits.waitForElementToBeClickableAndClick(sarSaveButton);
                break;
            case "notes":
                // select and complete sections
                break;
            default:
                break;
        }
    }

    public void iAmOnCaseDetailsPageAndSelectButton(String buttonName) {
        waits.waitForElementVisibility(caseDetailsPageScreen);
        switch (buttonName.toLowerCase()) {
            case "sar sign off":
                waits.waitForElementToBeClickableAndClick(sarSignOffButton);
                break;
            case "4 eye":
                waits.waitForElementToBeClickableAndClick(forEyeButton);
                break;
            case "request for info":
                waits.waitForElementToBeClickableAndClick(requestForInfoButton);
                break;
            default:
                break;
        }
    }

    public boolean verifyCaseProperties(Map<String, String> expectedData) throws Exception {
        boolean caseCorrect = true;
        for (String key : expectedData.keySet()) {
            switch (key.toLowerCase()) {
                case "status":
                    caseCorrect = caseCorrect && verifyCaseStatus(expectedData.get(key));
                    break;
                case "assigned to":
                    caseCorrect = caseCorrect && verifyCaseAssignee(expectedData.get(key));
                    break;
                case "type/sub-type":
                    caseCorrect = caseCorrect && verifyCaseTypeSubtype(expectedData.get(key));
                    break;
                default:
                    throw new Exception("Exception: Property not recognised!");
            }
        }
        return caseCorrect;
    }

    private boolean verifyCaseStatus(String expectedStatus) {
        waits.waitForElementVisibility(caseStatus);
        return caseStatus.getText().matches(expectedStatus);
    }

    private boolean verifyCaseAssignee(String expectedStatus) {
        try {
            waits.waitForElementVisibility(caseAssignee, 1);
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseManagementExpander);
        }
        waits.waitForElementVisibility(caseStatus);
        return caseAssignee.getText().matches(expectedStatus);
    }


    private boolean verifyCaseTypeSubtype(String expectedType) {
        waits.waitForElementVisibility(caseTypeSubtype);
        return caseTypeSubtype.getText().matches(expectedType);
    }


    public void iSelectTheAlertFromCurrentAlertsSectionOnCaseDetailsPage(String alertId) {
        waits.waitForElementVisibility(alertIdSarReviewCasesInputSearch);
        alertIdSarReviewCasesInputSearch.clear();
        alertIdSarReviewCasesInputSearch.sendKeys(alertId);
        waits.waitForElementVisibility(alertIdCasesTabBody);
        waits.waitForElementToBeClickableAndClick(alertIdCasesTabBody.findElement(
                By.xpath("tr/td/a[contains(text(),'" + alertId + "')]")));
    }
}


