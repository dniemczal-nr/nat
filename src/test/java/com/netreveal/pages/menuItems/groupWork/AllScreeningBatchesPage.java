package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.BatchAlertDetails;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AllScreeningBatchesPage extends CommonNetRevealPage<AllScreeningBatchesPage> {

    public static AllScreeningBatchesPage initScreeningBatchesPage() {
        return new AllScreeningBatchesPage().get();
    }

    @FindBy(xpath = "//td[@class='dc-table-column _1']")
    private WebElement subjectName;

    @FindBy(xpath = "//span[contains(@class,'WLM_numberMatches')]/span")
    private WebElement numberOfMatches;

    @FindBy(xpath = "//td[@class='dc-table-column _6']")
    private WebElement detectionCheck;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')]/a")
    private WebElement alertIdField;

    @FindBy(xpath = "//td[contains(@class,'ALERT_SCORE')]//span[contains(@class,'field-value')]")
    private WebElement scoreField;

    @FindBy(xpath = "//td[contains(@class,'SUBJECT_NAME')]")
    private WebElement subjectNameField;

    @FindBy(xpath = "//td[contains(@class,'SUBJECT_SOURCE_REF_ID')]")
    private WebElement subjectIdField;

    @FindBy(xpath = "//td[contains(@class,'ALERT_TEXT')]")
    private WebElement alertBestMatchesField;

    @FindBy(xpath = "//td[contains(@class,'NUMBER_OF_MATCHES')]/a")
    private WebElement matchesField;

    @FindBy(xpath = "//td[contains(@class,'STATUS_CODE')]")
    private WebElement statusField;

    @FindBy(xpath = "//td[contains(@class,'ASSIGNED_TO_NAME')]")
    private WebElement assignedToField;

    @FindBy(xpath = "//td[contains(@class,'ORGANIZATION_NAME')]")
    private WebElement organizationUnitField;

    @FindBy(xpath = "//td[contains(@class,'BEST_MATCH_LIST_NAME')]")
    private WebElement watchlistField;

    @FindBy(xpath = "//td[contains(@class,'BEST_CHECK_NAME')]")
    private WebElement checkNameField;

    public void verifySubject(String name) {
        assert subjectName.getText().equals(name);
    }

    public void verifyNumberOfAlerts(String number) {
        assert numberOfMatches.getText().equals(number);
    }

    public void verifyDetection(String detection) {
        assert detectionCheck.getText().equals(detection);
    }

    public boolean isFirstAlertPresentInStatus(String status) {
        waits.waitForElementVisibility(statusField);
        return statusField.getText().trim().equalsIgnoreCase(status.trim());
    }

    public boolean checkBatchAlertDetailsFields(BatchAlertDetails batchAlertDetails) {
        boolean check = true;
        waits.waitForElementVisibility(alertIdField);
        if (!(alertIdField.getText().equals(batchAlertDetails.getAlertId()))
                && batchAlertDetails.getAlertId() != null) {
            check = false;
        }
        waits.waitForElementVisibility(scoreField);
        if (!(scoreField.getText().equals(batchAlertDetails.getScore()))
                && batchAlertDetails.getScore() != null) {
            check = false;
        }
        waits.waitForElementVisibility(subjectNameField);
        if (!(subjectNameField.getText().equals(batchAlertDetails.getSubjectName()))
                && batchAlertDetails.getSubjectName() != null) {
            check = false;
        }
        waits.waitForElementVisibility(subjectIdField);
        if (!(subjectIdField.getText().equals(batchAlertDetails.getSubjectId()))
                && batchAlertDetails.getSubjectId() != null) {
            check = false;
        }
        waits.waitForElementVisibility(alertBestMatchesField);
        if (!(alertBestMatchesField.getText().equals(batchAlertDetails.getAlertBestMatches()))
                && batchAlertDetails.getAlertBestMatches() != null) {
            check = false;
        }
        waits.waitForElementVisibility(matchesField);
        if (!(matchesField.getText().equals(batchAlertDetails.getMatches()))
                && batchAlertDetails.getMatches() != null) {
            check = false;
        }
        waits.waitForElementVisibility(statusField);
        if (!(statusField.getText().equals(batchAlertDetails.getStatus()))
                && batchAlertDetails.getStatus() != null) {
            check = false;
        }
        waits.waitForElementVisibility(assignedToField);
        if (!(assignedToField.getText().equals(batchAlertDetails.getAssignedTo()))
                && batchAlertDetails.getAssignedTo() != null) {
            check = false;
        }
        waits.waitForElementVisibility(organizationUnitField);
        if (!(organizationUnitField.getText().equals(batchAlertDetails.getOrgUnit()))
                && batchAlertDetails.getOrgUnit() != null) {
            check = false;
        }
        waits.waitForElementVisibility(watchlistField);
        if (!(watchlistField.getText().equals(batchAlertDetails.getWatchlist()))
                && batchAlertDetails.getWatchlist() != null) {
            check = false;
        }
        waits.waitForElementVisibility(checkNameField);
        if (!(checkNameField.getText().equals(batchAlertDetails.getCheckName()))
                && batchAlertDetails.getCheckName() != null) {
            check = false;
        }
        return check;
    }
}
