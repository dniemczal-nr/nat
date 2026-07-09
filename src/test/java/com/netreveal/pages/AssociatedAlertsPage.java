package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class AssociatedAlertsPage extends CommonNetRevealPage<AssociatedAlertsPage> {

    /** Id of the interactive list table that holds the associated alerts. */
    private static final String TABLE_ID = "SNB_WLM_AlertsForSelectedTransaction_interactiveListTable";

    /** CSS class of the cell that carries the alert-opening {@code <a>} link. */
    private static final String ALERT_ID_COLUMN_CLASS = "ALERT_IDENTIFIER";

    /** Data rows (rows that actually contain an Alert Id cell – skips header / "No records" rows). */
    private static final String XPATH_DATA_ROWS =
            "//table[@id='" + TABLE_ID + "']//tbody/tr[td[contains(@class,'" + ALERT_ID_COLUMN_CLASS + "')]]";

    /**
     * Columns that reliably carry the business-domain token, checked (in order) when selecting an
     * alert by its domain.
     */
    private static final String[] DOMAIN_MATCH_COLUMN_CLASSES = {"CHECK_NAME", "ALERT_TEXT", "ASSIGNED_TO"};

    /** Visible column header -&gt; underlying {@code <td>}/{@code <th>} CSS class. */
    private static final Map<String, String> COLUMN_CLASS_BY_NAME = new LinkedHashMap<>();

    static {
        COLUMN_CLASS_BY_NAME.put("Alert Id", "ALERT_IDENTIFIER");
        COLUMN_CLASS_BY_NAME.put("Alert Date", "ALERT_DATE");
        COLUMN_CLASS_BY_NAME.put("Score", "ALERT_SCORE");
        COLUMN_CLASS_BY_NAME.put("Detection Check", "CHECK_NAME");
        COLUMN_CLASS_BY_NAME.put("Best Matches", "ALERT_TEXT");
        COLUMN_CLASS_BY_NAME.put("Assigned To", "ASSIGNED_TO");
        COLUMN_CLASS_BY_NAME.put("Status", "STATUS_CODE");
        COLUMN_CLASS_BY_NAME.put("No. of Matches", "MATCH_COUNT");
        COLUMN_CLASS_BY_NAME.put("Organization Unit", "ORGUNIT_ID");
        COLUMN_CLASS_BY_NAME.put("Data Source", "DATA_SOURCE_NAME");
    }

    @FindBy(xpath = "//h1[normalize-space(text())='Associated Alerts']")
    private WebElement screenHeader;

    public static AssociatedAlertsPage initAssociatedAlertsPage() {
        return new AssociatedAlertsPage().get();
    }

    // ---------------------------------------------------------------------------------------------
    // Presence / counts
    // ---------------------------------------------------------------------------------------------

    /** @return {@code true} if the "Associated Alerts" header is displayed. */
    public boolean isOnAssociatedAlertsScreen() {
        return utils.isElementPresent(screenHeader);
    }

    /** @return the number of associated alert rows currently shown in the table. */
    public int getAlertCount() {
        waits.waitForProcessingToFinish(processingTable);
        return dataRows().size();
    }

    /** @return the Alert Ids of every associated alert, top to bottom. */
    public List<String> getAllAlertIds() {
        waits.waitForProcessingToFinish(processingTable);
        List<String> ids = new ArrayList<>();
        for (WebElement row : dataRows()) {
            ids.add(cellText(row, ALERT_ID_COLUMN_CLASS));
        }
        return ids;
    }

    /** @return {@code true} if an alert with the given (exact) Alert Id is present. */
    public boolean isAlertPresent(String alertId) {
        return getAllAlertIds().stream().anyMatch(id -> id.equalsIgnoreCase(alertId.trim()));
    }

    /** @return {@code true} if any alert row has the given column containing the given value. */
    public boolean isAlertPresentWhereColumnContains(String columnName, String value) {
        return findRowWhereColumnContains(columnClass(columnName), value.trim()) != null;
    }

    // ---------------------------------------------------------------------------------------------
    // Reading cell values
    // ---------------------------------------------------------------------------------------------

    /**
     * Reads a single cell value.
     *
     * @param rowNumber  1-based row number
     * @param columnName visible column header (see {@link #COLUMN_CLASS_BY_NAME})
     * @return the trimmed cell text
     */
    public String getCellValue(int rowNumber, String columnName) {
        List<WebElement> rows = requireRows();
        if (rowNumber < 1 || rowNumber > rows.size()) {
            throw new AssertionError("Row " + rowNumber + " out of range.\n" + describeAlerts());
        }
        return cellText(rows.get(rowNumber - 1), columnClass(columnName));
    }

    /** @return every value found in the given column, top to bottom. */
    public List<String> getColumnValues(String columnName) {
        String cssClass = columnClass(columnName);
        List<String> values = new ArrayList<>();
        for (WebElement row : requireRows()) {
            values.add(cellText(row, cssClass));
        }
        return values;
    }

    // ---------------------------------------------------------------------------------------------
    // Opening alerts
    // ---------------------------------------------------------------------------------------------

    /**
     * Opens the alert in the given 1-based row.
     *
     * @param rowNumber 1-based row number in the associated alerts table
     */
    public void openAlertByRow(int rowNumber) {
        openAlertLink(() -> {
            List<WebElement> rows = requireRows();
            if (rowNumber < 1 || rowNumber > rows.size()) {
                throw new AssertionError("Cannot open row " + rowNumber + ".\n" + describeAlerts());
            }
            return alertLink(rows.get(rowNumber - 1));
        }, "row " + rowNumber);
    }

    /**
     * Opens the alert with the given (exact, case-insensitive) Alert Id.
     *
     * @param alertId the Alert Id, e.g. {@code WMR260708000000001001}
     */
    public void openAlertById(String alertId) {
        String wanted = alertId.trim();
        openAlertLink(() -> {
            for (WebElement row : requireRows()) {
                if (cellText(row, ALERT_ID_COLUMN_CLASS).equalsIgnoreCase(wanted)) {
                    return alertLink(row);
                }
            }
            throw new AssertionError("No alert with Id '" + alertId + "'.\n" + describeAlerts());
        }, "Alert Id '" + alertId + "'");
    }

    /**
     * Opens the first alert whose given column contains the given value (case-insensitive).
     * Use this when you know exactly which column discriminates the alert, e.g.
     * {@code openAlertWhereColumnContains("Detection Check", "SSUBlockList")}.
     *
     * @param columnName visible column header
     * @param value      substring to look for within that column
     */
    public void openAlertWhereColumnContains(String columnName, String value) {
        String cssClass = columnClass(columnName);
        openAlertLink(() -> {
            WebElement row = findRowWhereColumnContains(cssClass, value.trim());
            if (row == null) {
                throw new AssertionError("No alert with column '" + columnName + "' containing '"
                        + value + "'.\n" + describeAlerts());
            }
            return alertLink(row);
        }, "column '" + columnName + "' containing '" + value + "'");
    }

    /**
     * Opens the alert identified by its <b>Detection Check</b> value: finds the row whose
     * "Detection Check" column contains {@code detectionCheck} (case-insensitive) and clicks the
     * Alert Id link in that same row.
     *
     * <p>Convenience wrapper over {@link #openAlertWhereColumnContains(String, String)} for the
     * common case of selecting an associated alert by its detection check, e.g.
     * {@code openAlertByDetectionCheck("SenderAddress1_SSUBlockList_country")} or a distinctive
     * fragment such as {@code openAlertByDetectionCheck("SSUBlockList")}.</p>
     *
     * @param detectionCheck the Detection Check value (or a distinctive fragment of it)
     */
    public void openAlertByDetectionCheck(String detectionCheck) {
        openAlertWhereColumnContains("Detection Check", detectionCheck);
    }

    /**
     * Opens the alert that belongs to the given business domain (e.g. {@code "SSU"}, {@code "AML"}).
     *
     * <p>Because the table has no explicit domain column, the first row whose Detection Check,
     * Best Matches or Assigned To cell contains the domain token (case-insensitive) is opened.</p>
     *
     * @param domain business-domain token
     */
    public void openAlertForDomain(String domain) {
        String needle = domain.trim();
        openAlertLink(() -> {
            WebElement row = findRowForDomain(needle);
            if (row == null) {
                throw new AssertionError("No associated alert found for domain '" + domain + "'.\n"
                        + describeAlerts());
            }
            return alertLink(row);
        }, "domain '" + domain + "'");
    }

    // ---------------------------------------------------------------------------------------------
    // Row selection (checkboxes) and filtering
    // ---------------------------------------------------------------------------------------------

    /**
     * Ticks the "select row" checkbox of the alert in the given 1-based row.
     *
     * @param rowNumber 1-based row number
     */
    public void selectAlertCheckboxByRow(int rowNumber) {
        List<WebElement> rows = requireRows();
        if (rowNumber < 1 || rowNumber > rows.size()) {
            throw new AssertionError("Cannot select row " + rowNumber + ".\n" + describeAlerts());
        }
        clickCheckbox(rows.get(rowNumber - 1));
    }

    /**
     * Ticks the "select row" checkbox of the first alert whose column contains the given value.
     *
     * @param columnName visible column header
     * @param value      substring to look for within that column
     */
    public void selectAlertCheckboxWhereColumnContains(String columnName, String value) {
        WebElement row = findRowWhereColumnContains(columnClass(columnName), value.trim());
        if (row == null) {
            throw new AssertionError("No alert with column '" + columnName + "' containing '"
                    + value + "' to select.\n" + describeAlerts());
        }
        clickCheckbox(row);
    }

    /**
     * Types a value into the column filter of the associated alerts table and waits for the
     * table to reload.
     *
     * @param columnName visible column header to filter on
     * @param value      value to filter by
     */
    public void filterByColumn(String columnName, String value) {
        // Validate the column name early so callers get a clear error.
        columnClass(columnName);
        utils.filterResultsByColumnAndValue(columnName, value);
        waits.waitForProcessingToFinishOptimized(processingTable, 1, 10);
    }

    // ---------------------------------------------------------------------------------------------
    // Internals
    // ---------------------------------------------------------------------------------------------

    private List<WebElement> dataRows() {
        return driver.findElements(By.xpath(XPATH_DATA_ROWS));
    }

    /** Like {@link #dataRows()} but waits for processing and fails clearly when the table is empty. */
    private List<WebElement> requireRows() {
        waits.waitForProcessingToFinish(processingTable);
        List<WebElement> rows = dataRows();
        if (rows.isEmpty()) {
            throw new AssertionError("Associated Alerts table has no rows.");
        }
        return rows;
    }

    private WebElement findRowWhereColumnContains(String cssClass, String value) {
        String upper = value.toUpperCase();
        for (WebElement row : requireRows()) {
            if (cellText(row, cssClass).toUpperCase().contains(upper)) {
                return row;
            }
        }
        return null;
    }

    private WebElement findRowForDomain(String domain) {
        String upper = domain.toUpperCase();
        for (WebElement row : requireRows()) {
            for (String cssClass : DOMAIN_MATCH_COLUMN_CLASSES) {
                if (cellText(row, cssClass).toUpperCase().contains(upper)) {
                    return row;
                }
            }
        }
        return null;
    }

    private WebElement alertLink(WebElement row) {
        return row.findElement(By.xpath("./td[contains(@class,'" + ALERT_ID_COLUMN_CLASS + "')]//a"));
    }

    private void clickCheckbox(WebElement row) {
        WebElement checkbox = row.findElement(By.xpath("./td[contains(@class,'check')]//input[@type='checkbox']"));
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", checkbox);
        waits.waitForElementToBeClickableAndClick(checkbox);
    }

    /**
     * Resolves the alert link via {@code linkSupplier} and clicks it, retrying on stale elements.
     */
    private void openAlertLink(AlertLinkSupplier linkSupplier, String criteria) {
        waits.waitForProcessingToFinish(processingTable);
        int maxAttempts = 3;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                WebElement link = linkSupplier.get();
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", link);
                waits.waitForElementToBeClickable(link);
                logger.info("[AssociatedAlertsPage] Opening alert '{}' matching {}", link.getText(), criteria);
                link.click();
                return;
            } catch (StaleElementReferenceException e) {
                logger.debug("[AssociatedAlertsPage] Stale element opening alert ({}), attempt {}/{}",
                        criteria, attempt, maxAttempts);
                if (attempt == maxAttempts) {
                    throw new AssertionError("Failed to open alert matching " + criteria
                            + " after " + maxAttempts + " attempts (stale element)", e);
                }
            }
        }
    }

    private String columnClass(String columnName) {
        String cssClass = COLUMN_CLASS_BY_NAME.get(columnName == null ? null : columnName.trim());
        if (cssClass == null) {
            throw new IllegalArgumentException("Unknown Associated Alerts column '" + columnName
                    + "'. Known columns: " + COLUMN_CLASS_BY_NAME.keySet());
        }
        return cssClass;
    }

    private String cellText(WebElement row, String cssClass) {
        List<WebElement> cells = row.findElements(By.xpath("./td[contains(@class,'" + cssClass + "')]"));
        return cells.isEmpty() ? "" : cells.get(0).getText().trim();
    }

    /** Human-readable snapshot of the table, used to make "no match" errors actionable. */
    private String describeAlerts() {
        try {
            driver.manage().timeouts().implicitlyWait(0, java.util.concurrent.TimeUnit.MILLISECONDS);
            List<WebElement> rows = dataRows();
            if (rows.isEmpty()) {
                return "Associated Alerts table is empty (no rows).";
            }
            StringBuilder sb = new StringBuilder("Available associated alerts (" + rows.size() + "):");
            int idx = 0;
            for (WebElement row : rows) {
                idx++;
                sb.append(String.format(
                        "%n  [%d] AlertId='%s', DetectionCheck='%s', AssignedTo='%s', Status='%s'",
                        idx, cellText(row, "ALERT_IDENTIFIER"), cellText(row, "CHECK_NAME"),
                        cellText(row, "ASSIGNED_TO"), cellText(row, "STATUS_CODE")));
            }
            return sb.toString();
        } catch (Exception e) {
            return "Could not read Associated Alerts table: " + e.getMessage();
        } finally {
            driver.manage().timeouts().implicitlyWait(5, java.util.concurrent.TimeUnit.SECONDS);
        }
    }

    /** Small functional interface so link lookups can be retried on {@link StaleElementReferenceException}. */
    @FunctionalInterface
    private interface AlertLinkSupplier {
        WebElement get();
    }
}



