package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.AllDisclosuresDetails;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.ElementNotInteractableException;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

public class AllDisclosuresPage extends CommonNetRevealPage<AllDisclosuresPage> {

    public static AllDisclosuresPage initAllDisclosuresPage() {
        return new AllDisclosuresPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    // ===== CORE ATTRIBUTES =====
    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresCaseName')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresCaseId')]")
    private WebElement caseIdField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresCreatedBetween') and contains(@id,'FROM')]")
    private WebElement createdDateFromField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresCreatedBetween') and contains(@id,'TO')]")
    private WebElement createdDateToField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresLastUpdated') and contains(@id,'FROM')]")
    private WebElement lastUpdatedFromField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresLastUpdated') and contains(@id,'TO')]")
    private WebElement lastUpdatedToField;

    @FindBy(xpath = "//*[contains(@id,'DISC_Search_DISC_KEY')]")
    private WebElement disclosureIdField;

    // ===== SUPPLEMENTARY ATTRIBUTES =====
    @FindBy(xpath = "//a[contains(@id,'SupplementaryReg')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//*[contains(@id,'NCA_REPORT_TYPE')]")
    private WebElement disclosureTypeDropdown;

    @FindBy(xpath = "//*[contains(@id,'STATUS_ID')]")
    private WebElement disclosureStatusDropdown;

    @FindBy(xpath = "//*[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropdown;

    @FindBy(xpath = "//*[contains(@id,'ORGUNIT_CODE')]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresMainSubject')]")
    private WebElement subjectNameField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresSubjectId')]")
    private WebElement subjectIdField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchTIN')]")
    private WebElement subjectTaxNumberField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchAccountKey')]")
    private WebElement accountIdField;

    @FindBy(xpath = "//*[contains(@id,'DISC_Search_SAR_ID')]")
    private WebElement sarIdField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresFiledBetween') and contains(@id,'FROM')]")
    private WebElement filedBetweenFromField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresFiledBetween') and contains(@id,'TO')]")
    private WebElement filedBetweenToField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresCreatedBy')]")
    private WebElement createdByField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresActionedBy')]")
    private WebElement lastUpdatedByField;

    @FindBy(xpath = "//*[contains(@id,'DISC_SearchDisclosuresAssignedTo')]")
    private WebElement assignedToField;

    @FindBy(xpath = "//*[contains(@id,'GLOSSARY_CODE')]")
    private WebElement glossaryCodeDropdown;

    @FindBy(xpath = "//*[contains(@id,'DEFENCE_REQUESTED')]")
    private WebElement defenceRequestedDropdown;

    @FindBy(xpath = "(//td[contains(@class,'CASE_NAME')][not(preceding-sibling::"
            + "td[contains(@class,' ROW_LOCK')]/img)]/a)[1]")
    private WebElement firstAvailableDisclosureName;

    @FindBy(xpath = "(//td[contains(@class,'ActionCode')][not(preceding-sibling::"
            + "td[contains(@class,' ROW_LOCK')]/img)]/a[text()='Edit'])[1]")
    private WebElement firstAvailableDisclosureNameToEdit;

    @FindBy(xpath = "(//td[contains(@class,'ActionCode')][not(preceding-sibling::"
            + "td[contains(@class,' ROW_LOCK')]/img)]/a[text()='Review NCA Errors'])[1]")
    private WebElement firstAvailableDisclosureNameToReviewNCAErrors;

    @FindBy(xpath = "(//td[contains(@class,'ActionCode')][not(preceding-sibling::"
            + "td[contains(@class,' ROW_LOCK')]/img)]/a[text()='Enter Moratorium Period'])[1]")
    private WebElement firstAvailableDisclosureNameToEditMoratorium;

    @FindBy(xpath = "(//td[contains(@class,'ViewPreview')][not(preceding-sibling::"
            + "td[contains(@class,' ROW_LOCK')]/img)]/a[text()='View'])[1]")
    private WebElement firstAvailableDisclosureNameToView;

    @FindBy(xpath = "(//td[contains(@class,'AuditView')][not(preceding-sibling::"
            + "td[contains(@class,' ROW_LOCK')]/img)]//span)[1]")
    private WebElement firstAvailableDisclosureNameToSeeAuditLog;

    @FindBy(xpath = "(//td[contains(@class,'Search_MatchingDISC_KEY')][not(preceding-sibling::"
            + "td[contains(@class,'ROW_LOCK')]/img)]//span)[1]")
    private WebElement firstAvailableDisclosureKeyValue;

    @FindBy(xpath = "(//td[contains(@class,'Search_MatchingCASE_KEY')][not(preceding-sibling::"
            + "td[contains(@class,'ROW_LOCK')]/img)]//span)[1]")
    private WebElement firstAvailableCaseKeyValue;

    @FindBy(xpath = "(//td[contains(@class,'cell_DISC_DisclosureID_')]//span)[1]")
    private WebElement firstDisclosureIdValue;

    @FindBy(xpath = "(//td[contains(@class,'ActionCode')][not(preceding-sibling::"
            + "td[contains(@class,' ROW_LOCK')]/img)]/a[text()='Send File'])[1]")
    private WebElement sendFileLink;

    @FindBy(xpath = "//span[contains(@id, 'UPDT_DATE')]")
    private WebElement updtDateSpan;

    public boolean checkDisclosureDetailsFields(AllDisclosuresDetails disclosureDetails) {
        boolean check = true;

        waits.waitForElementVisibility(caseNameField);
        if (!(caseNameField.getAttribute("value").equals(disclosureDetails.getCaseName()))
                && disclosureDetails.getCaseName() != null) {
            check = false;
        }
        waits.waitForElementVisibility(caseIdField);
        if (!(caseIdField.getAttribute("value").equals(disclosureDetails.getCaseId()))
                && disclosureDetails.getCaseId() != null) {
            check = false;
        }
        waits.waitForElementVisibility(disclosureIdField);
        if (!(disclosureIdField.getAttribute("value").equals(disclosureDetails.getDisclosureId()))
                && disclosureDetails.getDisclosureId() != null) {
            check = false;
        }
        waits.waitForElementVisibility(subjectNameField);
        if (!(subjectNameField.getAttribute("value").equals(disclosureDetails.getSubjectName()))
                && disclosureDetails.getSubjectName() != null) {
            check = false;
        }
        waits.waitForElementVisibility(subjectIdField);
        if (!(subjectIdField.getAttribute("value").equals(disclosureDetails.getSubjectId()))
                && disclosureDetails.getSubjectId() != null) {
            check = false;
        }
        waits.waitForElementVisibility(orgUnitDropdown);
        if (!(new org.openqa.selenium.support.ui.Select(orgUnitDropdown).getFirstSelectedOption().getText().equals(disclosureDetails.getOrgUnit()))
                && disclosureDetails.getOrgUnit() != null) {
            check = false;
        }
        waits.waitForElementVisibility(assignedToField);
        if (!(assignedToField.getAttribute("value").equals(disclosureDetails.getAssignedTo()))
                && disclosureDetails.getAssignedTo() != null) {
            check = false;
        }
        waits.waitForElementVisibility(glossaryCodeDropdown);
        if (!(new org.openqa.selenium.support.ui.Select(glossaryCodeDropdown).getFirstSelectedOption().getText().equals(disclosureDetails.getGlossaryCode()))
                && disclosureDetails.getGlossaryCode() != null) {
            check = false;
        }
        waits.waitForElementVisibility(defenceRequestedDropdown);
        if (!(new org.openqa.selenium.support.ui.Select(defenceRequestedDropdown).getFirstSelectedOption().getText().equals(disclosureDetails.getDefenceRequested()))
                && disclosureDetails.getDefenceRequested() != null) {
            check = false;
        }
        return check;
    }

    private void expandSupplementaryAttributesLabel() {
        if (!disclosureTypeDropdown.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(supplementaryAttributesLabel);
            waits.waitForElementVisibility(disclosureTypeDropdown);
        }
    }

    public void fillAllDisclosureFields(List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        // expand other sections as required

        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Case Name":
                        waits.waitForElementVisibility(caseNameField);
                        caseNameField.clear();
                        caseNameField.sendKeys(value);
                        break;
                    case "Case ID":
                        waits.waitForElementVisibility(caseIdField);
                        caseIdField.clear();
                        caseIdField.sendKeys(value);
                        break;
                    case "Created Date From":
                        waits.waitForElementToBeClickableAndClick(createdDateFromField);
                        createdDateFromField.clear();
                        createdDateFromField.sendKeys(value);
                        createdDateFromField.sendKeys(Keys.TAB);
                        break;
                    case "Created Date To":
                        waits.waitForElementToBeClickableAndClick(createdDateToField);
                        createdDateToField.clear();
                        createdDateToField.sendKeys(value);
                        createdDateToField.sendKeys(Keys.TAB);
                        break;
                    case "Last Updated From":
                        waits.waitForElementToBeClickableAndClick(lastUpdatedFromField);
                        lastUpdatedFromField.clear();
                        lastUpdatedFromField.sendKeys(value);
                        lastUpdatedFromField.sendKeys(Keys.TAB);
                        break;
                    case "Last Updated To":
                        waits.waitForElementToBeClickableAndClick(lastUpdatedToField);
                        lastUpdatedToField.clear();
                        lastUpdatedToField.sendKeys(value);
                        lastUpdatedToField.sendKeys(Keys.TAB);
                        break;
                    case "Disclosure ID":
                        waits.waitForElementVisibility(disclosureIdField);
                        disclosureIdField.clear();
                        disclosureIdField.sendKeys(value);
                        break;
                    case "Disclosure Type":
                        waits.waitForElementVisibility(disclosureTypeDropdown);
                        utils.chooseValueFromSelectDropdown(disclosureTypeDropdown, value);
                        break;
                    case "Disclosure Status":
                        waits.waitForElementVisibility(disclosureStatusDropdown);
                        utils.chooseValueFromSelectDropdown(disclosureStatusDropdown, value);
                        break;
                    case "Type / Sub Type":
                        waits.waitForElementVisibility(typeSubTypeDropdown);
                        utils.chooseValueFromSelectDropdown(typeSubTypeDropdown, value);
                        break;
                    case "Org Unit":
                        waits.waitForElementVisibility(orgUnitDropdown);
                        utils.chooseValueFromSelectDropdown(orgUnitDropdown, value);
                        break;
                    case "Subject Name":
                        waits.waitForElementVisibility(subjectNameField);
                        subjectNameField.clear();
                        subjectNameField.sendKeys(value);
                        break;
                    case "Subject ID":
                        waits.waitForElementVisibility(subjectIdField);
                        subjectIdField.clear();
                        subjectIdField.sendKeys(value);
                        break;
                    case "Subject Tax Number":
                        waits.waitForElementVisibility(subjectTaxNumberField);
                        subjectTaxNumberField.clear();
                        subjectTaxNumberField.sendKeys(value);
                        break;
                    case "Account ID":
                        waits.waitForElementVisibility(accountIdField);
                        accountIdField.clear();
                        accountIdField.sendKeys(value);
                        break;
                    case "SAR ID":
                        waits.waitForElementVisibility(sarIdField);
                        sarIdField.clear();
                        sarIdField.sendKeys(value);
                        break;
                    case "Filed Date From":
                        waits.waitForElementToBeClickableAndClick(filedBetweenFromField);
                        filedBetweenFromField.clear();
                        filedBetweenFromField.sendKeys(value);
                        filedBetweenFromField.sendKeys(Keys.TAB);
                        break;
                    case "Filed Date To":
                        waits.waitForElementToBeClickableAndClick(filedBetweenToField);
                        filedBetweenToField.clear();
                        filedBetweenToField.sendKeys(value);
                        filedBetweenToField.sendKeys(Keys.TAB);
                        break;
                    case "Created By":
                        waits.waitForElementVisibility(createdByField);
                        createdByField.clear();
                        createdByField.sendKeys(value);
                        break;
                    case "Last Updated By":
                        waits.waitForElementVisibility(lastUpdatedByField);
                        lastUpdatedByField.clear();
                        lastUpdatedByField.sendKeys(value);
                        break;
                    case "Assigned To":
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(value);
                        break;
                    case "Glossary Code":
                        waits.waitForElementVisibility(glossaryCodeDropdown);
                        utils.chooseValueFromSelectDropdown(glossaryCodeDropdown, value);
                        break;
                    case "Defence Requested":
                        waits.waitForElementVisibility(defenceRequestedDropdown);
                        utils.chooseValueFromSelectDropdown(defenceRequestedDropdown, value);
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
            waits.waitForProcessingToFinish(processingTable);
        }
    }

    public void selectFirstAvailableCase() {
        waits.waitForElementToBeClickableAndClick(firstAvailableDisclosureName);
    }

    public void selectFirstAvailableCaseToEdit() {
        waits.waitForElementToBeClickableAndClick(firstAvailableDisclosureNameToEdit);
    }

    public void selectFirstAvailableCaseToReviewNCAErrors() {
        waits.waitForElementToBeClickableAndClick(firstAvailableDisclosureNameToReviewNCAErrors);
    }

    public void selectFirstAvailableCaseToEditMoratorium() {
        waits.waitForElementToBeClickableAndClick(firstAvailableDisclosureNameToEditMoratorium);
    }

    public void selectFirstAvailableCaseToView() {
        waits.waitForElementToBeClickableAndClick(firstAvailableDisclosureNameToView);
    }

    public void selectFirstAvailableCaseToSeeAuditLog() {
        waits.waitForElementToBeClickableAndClick(firstAvailableDisclosureNameToSeeAuditLog);
    }

    public void selectSendFile() {
        waits.waitForElementToBeClickableAndClick(sendFileLink);
    }

    public String getFirstDisclosureIDFromAllDisclosures() {
        waits.waitForProcessingToFinish(processingTable);
        return firstAvailableDisclosureKeyValue.getText();
    }

    public String getFirstCaseIDFromAllDisclosures() {
        waits.waitForProcessingToFinish(processingTable);
        return firstAvailableCaseKeyValue.getText();
    }

    public String getFirstDisclosureIDValue() {
        waits.waitForProcessingToFinish(processingTable);
        return firstDisclosureIdValue.getText();
    }

    public String getStatusForDisclosureId(String disclosureId) {
        String xpath = "//td[contains(@class,'cell_DISC_Search_MatchingDISC_KEY') and .//span[normalize-space(text())='" + disclosureId + "']]/following-sibling::td[contains(@class,'cell_DISC_Search_MatchingSTATUS_NAME')]//span";
        WebElement statusElement = driver.findElement(By.xpath(xpath));
        return statusElement.getText();
    }

    public void chooseSendFileForDisclosure(String disclosureId) {
        String xpath = "//td[contains(@class,'cell_DISC_Search_MatchingDISC_KEY') and .//span[normalize-space(text())='" + disclosureId + "']]"
                + "/following-sibling::td"
                + "[contains(@class,'Action') or contains(@class,'ActionCode')]"
                + "//a[normalize-space()='Send File']";
        WebElement sendFileLink = driver.findElement(By.xpath(xpath));
        waits.waitForElementToBeClickableAndClick(sendFileLink);
    }

    public void openAuditLogForDisclosure(String disclosureId) {
        String xpath =
                "//td[contains(@class,'cell_DISC_Search_MatchingDISC_KEY') and .//span[normalize-space(text())='" + disclosureId + "']]"
                        + "/following-sibling::td[contains(@class,'cell_DISC_Search_Matching_AuditView')]"
                        + "//a[.//span[normalize-space(text())='Audit Log']]";
        WebElement auditLogLink = driver.findElement(By.xpath(xpath));
        waits.waitForElementToBeClickableAndClick(auditLogLink);
    }

    public void assertEditOptionIsClickable() {
        try {
            // Wait until the element is present and clickable
            waits.waitForElementVisibility(firstAvailableDisclosureNameToEdit);
            waits.waitForElementToBeClickable(firstAvailableDisclosureNameToEdit);

            // Assert that it is displayed and enabled
            Assert.assertTrue("Edit link is not displayed!", firstAvailableDisclosureNameToEdit.isDisplayed());
            Assert.assertTrue("Edit link is not enabled!", firstAvailableDisclosureNameToEdit.isEnabled());

            // Try clicking to confirm no exceptions
            firstAvailableDisclosureNameToEdit.click();

        } catch (NoSuchElementException | ElementNotInteractableException e) {
            Assert.fail("Edit option is not clickable: " + e.getMessage());
        }
    }

    public void assertEditLinkExists() {
        try {
            Assert.assertTrue("Edit link does not exist!", firstAvailableDisclosureNameToEdit.isDisplayed());
        } catch (NoSuchElementException e) {
            Assert.fail("Edit link is not present in the DOM!");
        }
    }

    public void assertViewLinkExists() {
        try {
            Assert.assertTrue("View link does not exist!", firstAvailableDisclosureNameToView.isDisplayed());
        } catch (NoSuchElementException e) {
            Assert.fail("View link is not present in the DOM!");
        }
    }

    public void assertAuditLogLinkExists() {
        try {
            Assert.assertTrue("Audit Log link does not exist!", firstAvailableDisclosureNameToSeeAuditLog.isDisplayed());
        } catch (NoSuchElementException e) {
            Assert.fail("Audit Log link is not present in the DOM!");
        }
    }

    public void assertCaseNameLinkExists() {
        try {
            Assert.assertTrue("Case Name link does not exist!", firstAvailableDisclosureName.isDisplayed());
        } catch (NoSuchElementException e) {
            Assert.fail("Case Name link is not present in the DOM!");
        }
    }

    public void assertAllDisclosureLinksExist() {
        assertCaseNameLinkExists();
        assertEditLinkExists();
        assertAuditLogLinkExists();
    }

    public void enterDisclosureId(String disclosureId) {
        disclosureIdField.clear();
        disclosureIdField.sendKeys(disclosureId);
    }
}
