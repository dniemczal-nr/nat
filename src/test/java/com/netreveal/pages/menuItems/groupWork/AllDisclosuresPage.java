package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.DownloadHelper;
import org.openqa.selenium.By;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class AllDisclosuresPage extends CommonNetRevealPage<AllDisclosuresPage> {
    public static AllDisclosuresPage initAllDisclosuresPage() {
        return new AllDisclosuresPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;

    @FindBy(xpath = "//h1[contains(text(), 'Edit Disclosure')]")
    private WebElement editDisclosurePageHeader;

    @FindBy(xpath = "//a[@title='Select View' and @class!='menuClickPoint']")
    private WebElement selectViewDropdown;

    @FindBy(xpath = "//a[contains(@type,'button') and @title='Generic']")
    private WebElement selectGenericViewButton;

    @FindBy(xpath = "//a[contains(@type,'button') and @title='FinCEN']")
    private WebElement selectFinCENViewButton;

    @FindBy(xpath = "//input[contains(@id, 'CreatedBetween__FROM')]")
    private WebElement createdBetweenFromInput;

    @FindBy(xpath = "//button[@data-handler='today']")
    private WebElement todayButton;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class, 'Preview')])[1]/a")
    private WebElement previewButtonForFirstDisclosure;

    @FindBy(xpath = "(//td[contains(@class, 'STATUS')]/span)[1]")
    private WebElement firstDisclosureStatus;

    @FindBy(xpath = "//a[text()='Edit']")
    private WebElement disclosureEditButton;

    @FindBy(xpath = "//a[text()='Revoke Approval']")
    private WebElement disclosureRevokeApprovalButton;

    @FindBy(xpath = "//td[contains(@class, 'CASE_NAME')]/a")
    private WebElement linkedCaseName;

    @FindBy(xpath = "//a[span[text()='Audit Log']]")
    private WebElement auditLogButtonMatchingDisclosuresTable;

    @FindBy(xpath = "//a[text()='Search Audit Log']")
    private WebElement disclosureSearchAuditLogHeader;

    @FindBy(xpath = "//h1[contains(text(), 'Revoke Approval')]")
    private WebElement revokeApprovalHeader;

    @FindBy(xpath = "//table[contains(@id, 'SearchDisclosuresMatching_listTable')]//tbody//input[@type='checkbox']")
    private WebElement disclosuresTableCheckbox;

    @FindBy(xpath = "//a[@title='Assign']")
    private WebElement assignButton;

    @FindBy(xpath = "//a[contains(@id, 'AddToEFile')]")
    private WebElement addToEFileButton;

    @FindBy(xpath = "//input[contains(@id,'searchDFINUser_userName')]")
    private WebElement eimUserNameInput;

    @FindBy(xpath = "//a[contains(@id,'Search')]")
    private WebElement searchEimUserButton;

    @FindBy(xpath = "//tr[contains(@id, 'Resultsrow0')]//a")
    private WebElement firstEimUserFromList;

    @FindBy(xpath = "//td[contains(@class, 'EFILE_ID')]/a")
    private WebElement efileIdAllDisclosuresTable;

    @FindBy(xpath = "//div[contains(@class,'warning')]")
    private WebElement warningLabel;

    public void clickClearButtonToClearSearchCriteria() {
        waits.waitForElementToBeClickableAndClick(clearButton);
    }

    public void verifyUserIsPresentOnEditDisclosurePage() {
        waits.waitForElementVisibility(editDisclosurePageHeader);
    }

    public void changeSearchView(String view) {
        waits.waitForElementToBeClickableAndClick(selectViewDropdown);
        if (view.equals("Generic")) {
            waits.waitForElementToBeClickableAndClick(selectGenericViewButton);
        } else if (view.equals("FinCEN")) {
            waits.waitForElementToBeClickableAndClick(selectFinCENViewButton);
        } else {
            logger.error("FAIL  {}", "There is no such view to choose");
        }
    }

    public void searchDisclosuresCreatedToday() {
        waits.waitForElementToBeClickableAndClick(createdBetweenFromInput);
        waits.waitForElementToBeClickableAndClick(todayButton);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void clickPreviewButtonForFirstDisclosure() {
        DownloadHelper downloadHelper = new DownloadHelper();
        downloadHelper.prepareDownloadDirectory();
        waits.waitForElementToBeClickableAndClick(previewButtonForFirstDisclosure);
    }

    public void validateReportPdfIsDownloadedSuccessfully() {
        DownloadHelper downloadHelper = new DownloadHelper();
        try {
            downloadHelper.waitForFileDownload();
            if (!downloadHelper.isReportPdfDownloaded()) {
                throw new RuntimeException("Report PDF was not downloaded successfully");
            }
        } catch (Exception ex) {
            try {
                String href = previewButtonForFirstDisclosure.getAttribute("href");
                String filename = "report.pdf";
                downloadHelper.verifyDownloadedFileName(driver, href, filename);
            } catch (Exception e) {
                throw new RuntimeException("Error verifying downloaded file name", e);
            }
        }
    }

    public void searchDisclosureWithTextFieldAndValue(String fieldName, String searchText) {
        String xpath = "//span[label[text()='" + fieldName + "']]/following-sibling::span/input";
        driver.findElement(By.xpath(xpath)).clear();
        driver.findElement(By.xpath(xpath)).sendKeys(searchText);
    }

    public void clickSearchDisclosureButton() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
            waits.waitForProcessingToFinish(processingTable);
        }
    }

    public void validateFirstDisclosureStatus(String status) {
        waits.waitForElementVisibility(firstDisclosureStatus);
        String actualStatus = firstDisclosureStatus.getText();
        if (!actualStatus.equalsIgnoreCase(status)) {
            throw new RuntimeException("First disclosure status is: " + actualStatus + ". It does not match expected status: " + status);
        }
    }

    public void clickDisclosureEditButton() {
        waits.waitForElementToBeClickableAndClick(disclosureEditButton);
        verifyUserIsPresentOnEditDisclosurePage();
    }

    public void clickDisclosureRevokeApprovalButton() {
        waits.waitForElementToBeClickableAndClick(disclosureRevokeApprovalButton);
        waits.waitForElementVisibility(revokeApprovalHeader);
    }

    public void clickDisclosureLinkedCaseName() {
        waits.waitForElementToBeClickableAndClick(linkedCaseName);
    }

    public void clickDisclosureAuditLogButton() {
        waits.waitForElementToBeClickableAndClick(auditLogButtonMatchingDisclosuresTable);
        waits.waitForElementVisibility(disclosureSearchAuditLogHeader);
    }

    public void selectFirstDisclosureCheckbox() {
        utils.waitForTableProcessingToFinish();
        if (utils.isElementPresent(disclosuresTableCheckbox)) {
            waits.waitForElementToBeClickableAndClick(disclosuresTableCheckbox);
            String selectedDisclosureId = disclosuresTableCheckbox.findElement(By.xpath("./parent::td/following-sibling::td[contains(@class, 'DISC_KEY')]")).getText();
            scenarioDataContainer.putValue("disclosureIdRTM", selectedDisclosureId);
        }
    }

    public void clickAssignButton() {
        waits.waitForElementToBeClickableAndClick(assignButton);
    }

    public void clickAddToEFileButton() {
        waits.waitForElementToBeClickableAndClick(addToEFileButton);
    }

    public void searchAndSelectEimUserToAssignDisclosureTo(String user) {
        waits.waitForElementToBeClickableAndClick(eimUserNameInput);
        eimUserNameInput.clear();
        int maxLength = Integer.parseInt(eimUserNameInput.getAttribute("maxlength"));
        if (user.length() >= maxLength) {
            user = user.substring(0, maxLength - 1) + "%";
        }
        eimUserNameInput.sendKeys(user);
        waits.waitForElementToBeClickableAndClick(searchEimUserButton);
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(firstEimUserFromList);
    }

    public void getEfileIdFromAllDisclosures() {
        waits.waitForElementVisibility(efileIdAllDisclosuresTable);
        String efileId = efileIdAllDisclosuresTable.getText().trim();
        scenarioDataContainer.putValue("eFileIdRTM", efileId);
    }

    public Boolean isErrorMessageDisplayed() {
        String warningLabelExpected = "CFG-42001 - A selected Disclosure FINCEN is in the wrong state for the workflow action chosen.";
        try {
            WebDriverWait wait = new WebDriverWait(driver, 5);
            wait.until(ExpectedConditions.visibilityOf(warningLabel));
            String actualText = warningLabel.getText().replace("\n", "").replace("\r", "").trim();
            return actualText.equalsIgnoreCase(warningLabelExpected);
        } catch (TimeoutException e) {
            return false;
        }
    }
}