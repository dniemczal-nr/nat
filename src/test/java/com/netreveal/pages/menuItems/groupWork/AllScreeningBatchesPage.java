package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.BatchAlertDetails;
import org.openqa.selenium.By;
import org.openqa.selenium.NotFoundException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class AllScreeningBatchesPage extends CommonNetRevealPage<AllScreeningBatchesPage> {

    private static final String SCREENING_BATCHES_TABLE_ID = "WLM_ActiveWLMBatches_EimInt_interactiveListTable";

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

    public void sortByNewestBatch() {
        String[] candidateHeaders = {"Start Date", "Start Time", "Created Date", "Created Time", "Date", "Time"};
        for (String header : candidateHeaders) {
            if (trySortColumnDescendingByHeaderText(header)) {
                return;
            }
        }

        System.out.println("Could not find a known sortable date/time header on the Screening Batches page; using the current row order.");
    }

    public void waitForNewestBatchStatusToReach(String expectedStatus, int maxWaitSeconds) {
        int attempts = 0;
        while (attempts <= maxWaitSeconds) {
            sortByNewestBatch();
            waits.waitForProcessingToFinish(processingTable);
            List<WebElement> statusCells = driver.findElements(By.xpath(firstRowStatusXpath()));
            if (!statusCells.isEmpty() && expectedStatus.equals(statusCells.get(0).getText().trim())) {
                return;
            }

            if (attempts == maxWaitSeconds) {
                String actualStatus = statusCells.isEmpty() ? "<no batch row found>"
                        : statusCells.get(0).getText().trim();
                throw new NotFoundException("Expected Screening Batches status '" + expectedStatus
                        + "' but found '" + actualStatus + "' after waiting " + maxWaitSeconds + " seconds.");
            }

            clickRefreshButton();
            try {
                waits.waitForSeconds("1");
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new RuntimeException("Interrupted while waiting for Screening Batches status to reach "
                        + expectedStatus, e);
            }
            attempts++;
        }
    }

    private boolean trySortColumnDescendingByHeaderText(String headerText) {
        waits.waitForProcessingToFinish(processingTable);
        List<WebElement> headers = driver.findElements(By.xpath(String.format("//table[@id='%s']//thead//th",
                SCREENING_BATCHES_TABLE_ID)));
        for (WebElement header : headers) {
            String visibleHeaderText = normalizeHeaderText(extractHeaderText(header));
            if (visibleHeaderText.contains(headerText.toLowerCase())) {
                return sortHeaderDescending(header, headerText);
            }
        }
        return trySortFallbackDescending(headers);
    }

    private boolean trySortFallbackDescending(List<WebElement> headers) {
        WebElement fallbackHeader = null;
        for (WebElement header : headers) {
            String visibleHeaderText = normalizeHeaderText(extractHeaderText(header));
            if (visibleHeaderText.contains("date") || visibleHeaderText.contains("time")) {
                return sortHeaderDescending(header, visibleHeaderText);
            }
            if (fallbackHeader == null && isSortableHeader(header)) {
                fallbackHeader = header;
            }
        }

        if (fallbackHeader != null) {
            return sortHeaderDescending(fallbackHeader, normalizeHeaderText(extractHeaderText(fallbackHeader)));
        }

        return false;
    }

    private boolean sortHeaderDescending(WebElement header, String headerText) {
        String sortIconXpath = ".//span[contains(@class,'cs-icon')]";
        WebElement clickable = header;
        List<WebElement> sortIcons = header.findElements(By.xpath(sortIconXpath));
        if (!sortIcons.isEmpty()) {
            clickable = sortIcons.get(0);
        }

        int attempts = 0;
        while (attempts < 3) {
            clickable.click();
            waits.waitForProcessingToFinish(processingTable);

            List<WebElement> refreshedHeaders = driver.findElements(By.xpath(String.format("//table[@id='%s']//thead//th",
                    SCREENING_BATCHES_TABLE_ID)));
            for (WebElement refreshedHeader : refreshedHeaders) {
                if (normalizeHeaderText(extractHeaderText(refreshedHeader)).contains(headerText.toLowerCase())
                        && "descending".equalsIgnoreCase(refreshedHeader.getAttribute("aria-sort"))) {
                    return true;
                }
            }
            attempts++;
        }
        return false;
    }

    private boolean isSortableHeader(WebElement header) {
        return !header.findElements(By.xpath(".//span[contains(@class,'cs-icon')]")).isEmpty()
                || "ascending".equalsIgnoreCase(header.getAttribute("aria-sort"))
                || "descending".equalsIgnoreCase(header.getAttribute("aria-sort"))
                || normalizeHeaderText(header.getAttribute("class")).contains("sorting");
    }

    private String normalizeHeaderText(String text) {
        return text == null ? "" : text.replace('\u00a0', ' ').trim().toLowerCase();
    }

    private String extractHeaderText(WebElement header) {
        String visibleText = header.getText();
        if (visibleText != null && !visibleText.trim().isEmpty()) {
            return visibleText;
        }
        return header.getAttribute("textContent");
    }

    private String firstRowStatusXpath() {
        return String.format("//table[@id='%s']//tbody/tr[1]/td[contains(concat(' ', normalize-space(@class), ' '), ' BATCH_STATE ')]",
                SCREENING_BATCHES_TABLE_ID);
    }
}
