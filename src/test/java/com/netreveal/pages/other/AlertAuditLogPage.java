package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.*;
import org.openqa.selenium.support.FindBy;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class AlertAuditLogPage extends CommonNetRevealPage<AlertAuditLogPage> {

    public static AlertAuditLogPage initAlertAuditLogPage() {
        return new AlertAuditLogPage().get();
    }

    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditComment')])[1]/textarea")
    private WebElement lastComment;
    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditComment')])[2]/textarea")
    private WebElement secondLastComment;
    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditComment')])[3]/textarea")
    private WebElement thirdLastComment;
    @FindBy(xpath = "//input[contains(@title, 'Date From')]")
    private WebElement dateFrom;
    @FindBy(xpath = "(//td[contains(@class, 'AuditReason')])[1]/span")
    private WebElement lastReason;
    @FindBy(xpath = "(//td[contains(@class, 'AuditReason')])[1]/span")
    private WebElement secondLastReason;
    @FindBy(xpath = "(//td[contains(@class, 'AuditReason')])[3]/span")
    private WebElement thirdLastReason;
    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditAction') and not(contains(@class, 'Date'))])[1]/span")
    private WebElement lastAction;
    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditAction') and not(contains(@class, 'Date'))])[2]/span")
    private WebElement secondLastAction;
    @FindBy(xpath = "(//td[contains(@class, 'cell_EIM_AuditAction') and not(contains(@class, 'Date'))])[3]/span")
    private WebElement thirdLastAction;
    @FindBy(xpath = "//td[contains(@class, 'cell_EIM_AuditFromStatus')]")
    private WebElement lastFromAlertStatus;
    @FindBy(xpath = "//td[contains(@class, 'cell_EIM_AuditToStatus')]")
    private WebElement lastToAlertStatus;
    @FindBy(xpath = "//td[contains(@class, 'cell_SNB_WLM_Domain')]")
    private WebElement domainValue;
    @FindBy(xpath = "//button[contains(text(), 'Done')]")
    private WebElement doneButton;
    @FindBy(xpath = "//button[contains(text(), 'Now')]")
    private WebElement nowButton;
    @FindBy(xpath = "//th[contains(@class,'ACTION_DATE')]")
    private WebElement dateSortFilterButton;

    @FindBy(id = "EIM_AuditLog_Results_interactiveListTable")
    private WebElement auditLogResultsTable;

    public String getLastComment() {
        return lastComment.getText();
    }

    public String getSecondLastComment() {
        return secondLastComment.getText();
    }

    public String getThirdLastComment() {
        return thirdLastComment.getText();
    }

    public String getLastReason() {
        return lastReason.getText();
    }

    public String getLastFromAlertStatus() {
        return lastFromAlertStatus.getText();
    }

    public String getLastToAlertStatus() {
        return lastToAlertStatus.getText();
    }

    public String getDomainAlertStatus() {
        return domainValue.getText();
    }

    public String getLastAction() {
        return lastAction.getText();
    }

    public String getSecondLastReason() {
        return secondLastReason.getText();
    }

    public String getSecondLastAction() {
        return secondLastAction.getText();
    }

    public String getThirdLastReason() {
        return thirdLastReason.getText();
    }

    public String getThirdLastAction() {
        String text = "";
        try {
            text = thirdLastAction.getText();
        } catch (NoSuchElementException ignored) {

        }
        return text;
    }

    public void fillDateFromFieldWithTodayDate() {
        Date today = Calendar.getInstance().getTime();
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy, HH:mm:ss");
        waits.waitForElementToBeClickableAndClick(dateFrom);
        try {
            String twoMinutesBeforeDate = utils.getDateWithMinutesChanged(sdf.format(today),
                    "dd/MM/yyyy, HH:mm:ss", -2);
            dateFrom.clear();
            dateFrom.sendKeys(twoMinutesBeforeDate);
            doneButton.click();
        } catch (Exception ex) {
            nowButton.click();
        }
    }

    public String getAuditDetailFieldText(String fieldName) {
        String columnName = String.format("(//table[@id='EIM_AuditLog_Results_interactiveListTable']//tbody//tr/td[count(preceding-sibling::td)=count(//table[@id='EIM_AuditLog_Results_interactiveListTable']//th[normalize-space()='%s']/preceding-sibling::th)])[1]", fieldName);
        waits.waitForElementVisibility(By.xpath(columnName));
        WebElement field = driver.findElement(By.xpath(columnName));
        return field.getText();
    }

    public List<String> getAuditDetailFieldValues(String fieldName) {
        waits.waitForElementVisibility(auditLogResultsTable);
        String headerXpath = String.format("//table[@id='EIM_AuditLog_Results_interactiveListTable']//th[normalize-space()='%s']", fieldName);
        if (driver.findElements(By.xpath(headerXpath)).isEmpty()) {
            throw new IllegalArgumentException("Unknown audit log field: " + fieldName);
        }

        String columnCellsXpath = String.format("//table[@id='EIM_AuditLog_Results_interactiveListTable']//tbody//tr/td[count(preceding-sibling::td)=count(//table[@id='EIM_AuditLog_Results_interactiveListTable']//th[normalize-space()='%s']/preceding-sibling::th)]", fieldName);
        List<WebElement> cells = driver.findElements(By.xpath(columnCellsXpath));
        List<String> values = new ArrayList<>();
        for (WebElement cell : cells) {
            values.add(cell.getText().trim());
        }
        return values;
    }

    public boolean isExpectedValuePresentInVisibleEntries(String fieldName, String expectedValue) {
        String normalizedExpectedValue = normalizeExpectedAuditValue(expectedValue);
        List<String> visibleValues = getAuditDetailFieldValues(fieldName);
        return visibleValues.stream()
                .map(this::normalizeAuditValue)
                .anyMatch(actual -> containsAuditValue(actual, normalizedExpectedValue));
    }

    public boolean isAnyVisibleAuditLogRowMatching(Map<String, String> expectedFieldValues) {
        waits.waitForElementVisibility(auditLogResultsTable);
        List<WebElement> rows = driver.findElements(By.xpath("//table[@id='EIM_AuditLog_Results_interactiveListTable']//tbody//tr"));
        Map<String, String> normalizedExpected = new LinkedHashMap<>();
        for (Map.Entry<String, String> expected : expectedFieldValues.entrySet()) {
            normalizedExpected.put(expected.getKey(), normalizeExpectedAuditValue(expected.getValue()));
        }

        for (WebElement row : rows) {
            boolean rowMatches = true;
            for (Map.Entry<String, String> expected : normalizedExpected.entrySet()) {
                String actualCellValue = getRowCellValue(row, expected.getKey());
                if (!containsAuditValue(normalizeAuditValue(actualCellValue), expected.getValue())) {
                    rowMatches = false;
                    break;
                }
            }
            if (rowMatches) {
                return true;
            }
        }

        return false;
    }

    private String getRowCellValue(WebElement row, String fieldName) {
        String headerXpath = String.format("//table[@id='EIM_AuditLog_Results_interactiveListTable']//th[normalize-space()='%s']", fieldName);
        if (driver.findElements(By.xpath(headerXpath)).isEmpty()) {
            throw new IllegalArgumentException("Unknown audit log field: " + fieldName);
        }

        String cellXpath = String.format("./td[count(preceding-sibling::td)=count(//table[@id='EIM_AuditLog_Results_interactiveListTable']//th[normalize-space()='%s']/preceding-sibling::th)]", fieldName);
        List<WebElement> cells = row.findElements(By.xpath(cellXpath));
        if (cells.isEmpty()) {
            return "";
        }
        return cells.get(0).getText();
    }

    private String normalizeExpectedAuditValue(String value) {
        if (value == null) {
            return "";
        }
        if (value.contains("->")) {
            String[] split = value.split("->", 2);
            return normalizeAuditValue(split[1]);
        }
        return normalizeAuditValue(value);
    }

    private String normalizeAuditValue(String value) {
        if (value == null) {
            return "";
        }
        return value.replaceAll("\\r?\\n", " ").replaceAll("\\s+", " ").trim();
    }

    private boolean containsAuditValue(String actual, String expected) {
        if (expected.isBlank()) {
            return actual.isBlank();
        }
        return actual.contains(expected);
    }

    public void sortAuditLogByLatest() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(dateSortFilterButton);
        if (dateSortFilterButton.getAttribute("aria-sort").equals("ascending")) {
            dateSortFilterButton.click();
        }
    }
}
