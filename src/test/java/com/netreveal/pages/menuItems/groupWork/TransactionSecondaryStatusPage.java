package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Arrays;
import java.util.List;

public class TransactionSecondaryStatusPage extends CommonNetRevealPage<TransactionSecondaryStatusPage> {

    public static final String SCREEN_NAME = "SNB_WLM_TransactionSecondaryStatus";
    public static final String SCREEN_TITLE = "Transaction Secondary Status";
    public static final String SEARCH_SECTION = "SNB_WLM_TransactionSecondaryStatus_Search";
    public static final String LIST_SECTION = "SNB_WLM_TransactionSecondaryStatus_List";
    public static final String RESULTS_TABLE_ID = "SNB_WLM_TransactionSecondaryStatus_List_interactiveListTable";

    public static final String COLUMN_NO_OF_ALERTS = "No. of Alerts";
    public static final String COLUMN_TRANSACTION_ID = "Transaction Id";
    public static final String COLUMN_COMP_OPS = "Transaction Secondary Status for Compliance and Payment Ops Domains";
    public static final String COLUMN_OTHER = "Transaction Secondary Status for Other Domains";
    public static final String COLUMN_ALERT_DATE_TIME = "Alert Date/Time";

    public static final List<String> COMP_OPS_FILTER_VALUES = Arrays.asList(
            "Compliance Completed/Payment Ops Completed",
            "Compliance Completed/Payment Ops Pending",
            "Compliance Pending/Payment Ops Completed",
            "Compliance Pending/Payment Ops Pending");

    public static final List<String> OTHER_FILTER_VALUES = Arrays.asList(
            "Authorization Pending Alert(s)",
            "Compliance Escalated Alert(s)",
            "Information Pending Alert(s)",
            "New Alert(s)",
            "Rejected Alert(s)",
            "Released Alert(s)",
            "Under Investigation Alert(s)");

    private static final String XPATH_FIRST_NO_OF_ALERTS_LINK = "(//td[contains(@class,'NO_OF_ALERTS')]/a)[1]";
    private static final String XPATH_NO_OF_ALERTS_BY_INDEX = "(//td[contains(@class,'NO_OF_ALERTS')]/a)[%d]";
    private static final String XPATH_FIRST_TRANSACTION_ID = "(//td[contains(concat(' ',normalize-space(@class),' '),' AT_ID ')])[1]";
    private static final String XPATH_RESULTS_INFO = "//*[@id='" + RESULTS_TABLE_ID + "_info']";
    private static final String XPATH_DATA_ROWS = "//table[@id='" + RESULTS_TABLE_ID + "']//tbody/tr";
    private static final String XPATH_ROW_BY_TRANSACTION_ID =
            "//table[@id='" + RESULTS_TABLE_ID + "']//tbody/tr"
                    + "[td[contains(concat(' ',normalize-space(@class),' '),' AT_ID ')][normalize-space(text())='%s']]";
    private static final String XPATH_CELL_COMP_OPS = "./td[contains(concat(' ',normalize-space(@class),' '),' COMP_OPS ')]";
    private static final String XPATH_CELL_OTHER = "./td[contains(concat(' ',normalize-space(@class),' '),' OTHER ')]";

    @FindBy(id = SEARCH_SECTION + "__" + SEARCH_SECTION + "_AlertDate__FROM")
    private WebElement alertDateFrom;

    @FindBy(id = SEARCH_SECTION + "__" + SEARCH_SECTION + "_AlertDate__TO")
    private WebElement alertDateTo;

    @FindBy(xpath = "//a[@data-cspid='Search_" + SEARCH_SECTION + "_right_bottom']")
    private WebElement searchButton;

    @FindBy(xpath = "//a[@data-cspid='clear_" + SEARCH_SECTION + "_left_bottom']")
    private WebElement clearButton;

    @FindBy(id = LIST_SECTION + SCREEN_NAME + "_ExportToExcel0")
    private WebElement exportToCsvButton;

    @FindBy(id = RESULTS_TABLE_ID)
    private WebElement resultsTable;

    @FindBy(id = RESULTS_TABLE_ID + "_processing")
    private WebElement listProcessing;

    @FindBy(id = RESULTS_TABLE_ID + "_next")
    private WebElement nextPageButton;

    @FindBy(xpath = XPATH_FIRST_NO_OF_ALERTS_LINK)
    private WebElement firstNoOfAlertsLink;

    @FindBy(xpath = XPATH_FIRST_TRANSACTION_ID)
    private WebElement firstTransactionId;

    @FindBy(id = RESULTS_TABLE_ID + "_" + SCREEN_NAME + "_NoOfAlerts_filterCell_0")
    private WebElement noOfAlertsFilter;

    @FindBy(id = RESULTS_TABLE_ID + "_WLM_SelectedTransactions_TransactionId_filterCell_0")
    private WebElement transactionIdFromFilter;

    @FindBy(id = RESULTS_TABLE_ID + "_WLM_SelectedTransactions_TransactionId_filterCell_1")
    private WebElement transactionIdToFilter;

    @FindBy(xpath = "//span[contains(@class,'ui-combobox')]//input[@title='" + COLUMN_COMP_OPS + "']")
    private WebElement compOpsFilter;

    @FindBy(xpath = "//span[contains(@class,'ui-combobox')]//input[@title='" + COLUMN_OTHER + "']")
    private WebElement otherFilter;

    @FindBy(id = RESULTS_TABLE_ID + "_" + SCREEN_NAME + "_AlertDateTime_filterCell_0")
    private WebElement alertDateTimeFromFilter;

    @FindBy(id = RESULTS_TABLE_ID + "_" + SCREEN_NAME + "_AlertDateTime_filterCell_1")
    private WebElement alertDateTimeToFilter;

    public static TransactionSecondaryStatusPage initTransactionSecondaryStatusPage() {
        return new TransactionSecondaryStatusPage().get();
    }

    public void setAlertDateFrom(String date) {
        waits.waitForElementToBeClickable(alertDateFrom);
        alertDateFrom.clear();
        alertDateFrom.sendKeys(date);
    }

    public void setAlertDateTo(String date) {
        waits.waitForElementToBeClickable(alertDateTo);
        alertDateTo.clear();
        alertDateTo.sendKeys(date);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
        waitForListToFinishProcessing();
    }

    public void clickClear() {
        waits.waitForElementToBeClickableAndClick(clearButton);
    }

    public void clickExportToCsv() {
        waits.waitForElementToBeClickableAndClick(exportToCsvButton);
    }

    public void openFirstAssociatedAlerts() {
        waitForListToFinishProcessing();
        boolean clicked = false;
        while (!clicked) {
            try {
                waits.waitForElementToBeClickableAndClick(By.xpath(XPATH_FIRST_NO_OF_ALERTS_LINK));
                clicked = true;
            } catch (StaleElementReferenceException ignored) {
            }
        }
    }

    public void openAssociatedAlertsByRow(int rowNumber) {
        waitForListToFinishProcessing();
        waits.waitForElementToBeClickableAndClick(
                By.xpath(String.format(XPATH_NO_OF_ALERTS_BY_INDEX, rowNumber)));
    }

    public void filterResultsBy(String columnName, String value) {
        waitForListToFinishProcessing();
        utils.filterResultsByColumnAndValue(columnName, value);
        waitForListToFinishProcessing();
    }

    public void filterByCompOps(String value) {
        filterResultsBy(COLUMN_COMP_OPS, value);
    }

    public void filterByOther(String value) {
        filterResultsBy(COLUMN_OTHER, value);
    }

    public void searchByRememberedTransactionId() {
        String transactionId = resolveRememberedTransactionId();
        enterTransactionIdToFilter(transactionId);
    }

    private String resolveRememberedTransactionId() {
        for (String key : new String[]{"currentTransactionId", "transactionId"}) {
            String value = scenarioDataContainer.getValue(key);
            if (value != null && !value.trim().isEmpty()) {
                return value.trim();
            }
        }
        String ids = scenarioDataContainer.getValue("transactionIds");
        if (ids != null && !ids.trim().isEmpty()) {
            String first = ids.replaceAll("[\\[\\]\\s]", "").split(",")[0];
            if (!first.isEmpty()) {
                return first;
            }
        }
        throw new AssertionError(
                "No remembered transaction ID found (checked 'currentTransactionId', 'transactionId', 'transactionIds')");
    }

    private void enterTransactionIdToFilter(String transactionId) {
        // The Transaction Id filter is a range (From/To). Fill BOTH fields with the same
        // remembered transaction ID so the range collapses to that exact transaction.
        typeIntoTransactionIdFilterField(transactionIdFromFilter, transactionId, "Transaction Id From");
        typeIntoTransactionIdFilterField(transactionIdToFilter, transactionId, "Transaction Id To");
    }

    private void typeIntoTransactionIdFilterField(WebElement field, String transactionId, String fieldLabel) {
        waitForListToFinishProcessing();
        waits.waitForElementVisibility(field);
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", field);
        field.clear();
        field.sendKeys(transactionId);
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].dispatchEvent(new Event('input',{bubbles:true}));"
                        + "arguments[0].dispatchEvent(new Event('change',{bubbles:true}));"
                        + "arguments[0].dispatchEvent(new KeyboardEvent('keyup',{bubbles:true,key:'Enter',keyCode:13}));"
                        + "arguments[0].blur();",
                field);
        waitForListToFinishProcessing();
        System.out.println("DEBUG [searchByRememberedTransactionId]: typed transaction ID ["
                + transactionId + "] into '" + fieldLabel + "' filter");
    }

    public String getCompOpsStatusForRememberedTransaction() {
        return findStatusCellForRememberedTransaction(XPATH_CELL_COMP_OPS);
    }

    public String getOtherStatusForRememberedTransaction() {
        return findStatusCellForRememberedTransaction(XPATH_CELL_OTHER);
    }

    public boolean isStatusPresentForRememberedTransaction(String expectedStatus) {
        waitForListToFinishProcessing();
        WebElement row = findRowForRememberedTransaction();
        String compOps = row.findElement(By.xpath(XPATH_CELL_COMP_OPS)).getText().trim();
        String other = row.findElement(By.xpath(XPATH_CELL_OTHER)).getText().trim();
        System.out.println("DEBUG [isStatusPresentForRememberedTransaction]: COMP_OPS=["
                + compOps + "], OTHER=[" + other + "], expected=[" + expectedStatus + "]");
        return expectedStatus.equals(compOps) || expectedStatus.equals(other);
    }

    public boolean isCompOpsStatusPresentForRememberedTransaction(String expectedStatus) {
        waitForListToFinishProcessing();
        String compOps = findRowForRememberedTransaction()
                .findElement(By.xpath(XPATH_CELL_COMP_OPS)).getText().trim();
        System.out.println("DEBUG [isCompOpsStatusPresentForRememberedTransaction]: COMP_OPS=["
                + compOps + "], expected=[" + expectedStatus + "]");
        return expectedStatus.equals(compOps);
    }

    private String findStatusCellForRememberedTransaction(String cellXpath) {
        waitForListToFinishProcessing();
        return findRowForRememberedTransaction().findElement(By.xpath(cellXpath)).getText().trim();
    }

    private WebElement findRowForRememberedTransaction() {
        String transactionId = resolveRememberedTransactionId();
        By rowLocator = By.xpath(String.format(XPATH_ROW_BY_TRANSACTION_ID, transactionId));
        waits.waitForElementVisibility(rowLocator);
        return driver.findElement(rowLocator);
    }

    public String getFirstTransactionId() {
        waitForListToFinishProcessing();
        return firstTransactionId.getText().trim();
    }

    public String getResultsInfoText() {
        return driver.findElement(By.xpath(XPATH_RESULTS_INFO)).getText().trim();
    }

    public int getResultRowCount() {
        waitForListToFinishProcessing();
        return driver.findElements(By.xpath(XPATH_DATA_ROWS)).size();
    }

    public void waitForListToFinishProcessing() {
        waits.waitForProcessingToFinishOptimized(listProcessing, 1, 20);
    }

    public WebElement getExportToCsvButton() {
        return exportToCsvButton;
    }

    public WebElement getResultsTable() {
        return resultsTable;
    }

    public WebElement getFirstNoOfAlertsLink() {
        return firstNoOfAlertsLink;
    }
}





