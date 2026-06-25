package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.pages.TransactionWorklist;
import org.openqa.selenium.*;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.List;
import java.util.Map;

public class TransactionWorklistPage extends CommonNetRevealPage<TransactionWorklistPage> {

    private static final String XPATH_SECTION_TO_EXPAND = "//span[contains(@class,'minMaxButton ab-collapse')]";
    private static final String XPATH_MESSAGE_ID_FILTER = "//input[contains(@id,'_interactiveListTable_WLM_SelectedTransactions_MessageID_filterCell_0')]";
    private static final String XPATH_MESSAGE_ID_FILTER_ANY = "//input[contains(@id,'_MessageID_filterCell_0')]";
    private static final String XPATH_COLUMN_CHECKBOX_TEMPLATE = "//span[text()='%s']/preceding-sibling::input";
    private static final String XPATH_COLUMN_LABEL_TEMPLATE =
            "//div[contains(@class,'DataTables_sort_wrapper')][normalize-space(text())=\"%s\"]";
    private static final String XPATH_NO_OF_ALERTS_FIRST = "(//td[contains(@class,'NO_OF_ALERTS')]/a)[1]";
    private static final String XPATH_NO_OF_ALERTS_BY_INDEX = "(//td[contains(@class,'NO_OF_ALERTS')]/a)[%d]";
    private static final String XPATH_ALERT_IDENTIFIER_BY_INDEX = "(//td[contains(@class,'ALERT_IDENTIFIER')]/a)[%d]";
    private static final String XPATH_TRANSACTION_LINK = "//td[contains(@class,'NO_OF_ALERTS')]/a[@convert-to-form and starts-with(@href, '/netreveal/screen/view.do') and @title]";

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//span[contains(@class,'hange') and contains(@class,'iew')]//parent::a")
    private WebElement changeOrResetViewDropdown;

    @FindBy(xpath = "//span[contains(text(), 'Reset to Default View')]")
    private WebElement resetResultViewButton;

    @FindBy(xpath = "//input[contains(@title,'Message Id')]")
    private WebElement messageIdInput;

    @FindBy(xpath = "//*[@class='ab-icon ab-icon-add-remove-columns']")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement processingField;

    @FindBy(xpath = "//input[@id='WLM_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM']")
    private WebElement dateFrom;

    @FindBy(xpath = "//input[@id='SNB_WLM_TransactionWorklist_SelectedActiveTransactions_interactiveListTable_WLM_SelectedTransactions_AlertDateTime_filterCell_0']")
    private WebElement dateFromFilter;

    @FindBy(xpath = "//input[@id='SNB_WLM_TransactionWorklist_SelectedActiveTransactions_interactiveListTable_WLM_SelectedTransactions_AlertDateTime_filterCell_1']")
    private WebElement dateToFilter;

    @FindBy(xpath = "//*[@id='WLM_TransactionWorklist_Parameters__ALERT_ASSIGNED_FLAG']")
    private WebElement assignedToField;

    @FindBy(xpath = "//*[@id='WLM_TransactionWorklist_Parameters__ACTIVE_ALERT_FLAG']")
    private WebElement activeFlag;

    @FindBy(xpath = "//*[@id='outerSectionWLM_TransactionWorklist_Parameters']")
    private WebElement sectionName;

    @FindBy(xpath = "(//td[contains(@class,'cell_WLM_SelectedTransaction_TransactionId')]/span)[1]")
    private WebElement firstAvailableTransactionId;

    public WebElement getDateFrom() {
        return dateFrom;
    }

    public static TransactionWorklistPage initTransactionWorklistPage() {
        return new TransactionWorklistPage().get();
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
            waits.waitForProcessingToFinishOptimized(processingTable, 2, 20);
        }
    }

    public void iMaximiseSection() throws Throwable {
        waits.waitForElementVisibility(sectionName);
        if (sectionName.getText().equals("Transaction Worklist Parameters")) {
            WebElement minMaxButton = sectionName.findElement(By.className("minMaxButton"));
            if (minMaxButton.getAttribute("title").contains("Maximise")) {
                minMaxButton.click();
            }
        }
    }

    public void resetResultView() {
        waits.waitForProcessingToFinishOptimized(processingTable, 1, 10);
        waits.waitForElementToBeClickableAndClick(changeOrResetViewDropdown);
        waits.waitForElementToBeClickableAndClick(resetResultViewButton);
    }

    private boolean isResultViewDirty() {
        try {
            driver.manage().timeouts().implicitlyWait(0, java.util.concurrent.TimeUnit.MILLISECONDS);
            List<WebElement> filterInputs = driver.findElements(
                    By.xpath("//input[contains(@id,'filterCell') and string-length(@value) > 0]"));
            boolean dirty = filterInputs.stream().anyMatch(el -> {
                try {
                    String val = el.getAttribute("value");
                    return val != null && !val.trim().isEmpty();
                } catch (Exception e) {
                    return false;
                }
            });
            logger.debug("[isResultViewDirty] dirty={}, filter cells with values: {}", dirty, filterInputs.size());
            return dirty;
        } catch (Exception e) {
            logger.warn("[isResultViewDirty] Could not check filter state, assuming dirty: {}", e.getMessage());
            return true;
        } finally {
            driver.manage().timeouts().implicitlyWait(5, java.util.concurrent.TimeUnit.SECONDS);
        }
    }

    /**
     * Resets the result-table column filters BEFORE a new filter value is applied.
     *
     * <p>Uses the dedicated "Clear Filters" tool button when present (lightweight – it keeps the
     * selected columns, sort and sizing), falling back to clearing every populated filter input
     * directly. Either way it always waits for the table to finish re-loading, so the next filter
     * starts from a clean, fully-rendered state and we never read rows left over from a previous
     * filter.</p>
     */
    private void clearAllColumnFilters() {
        long startTime = System.currentTimeMillis();
        boolean cleared = false;

        // Preferred path: click the "Clear Filters" tool button(s). There may be one per worklist
        // section (Active / All Transactions); click every match (via JS so a button that is
        // currently hidden inside the tools menu still fires its handler).
        try {
            List<WebElement> clearButtons = driver.findElements(
                    By.xpath("//a[contains(@class,'DTTT_button')][.//span[normalize-space(text())='Clear Filters']]"));
            for (WebElement btn : clearButtons) {
                try {
                    ((JavascriptExecutor) driver).executeScript("arguments[0].click();", btn);
                    cleared = true;
                } catch (Exception ignored) {
                    // try the next candidate / fall back below
                }
            }
            if (cleared) {
                logger.info("[clearAllColumnFilters] Clicked {} 'Clear Filters' button(s)", clearButtons.size());
            }
        } catch (Exception e) {
            logger.warn("[clearAllColumnFilters] 'Clear Filters' button lookup failed: {}", e.getMessage());
        }

        // Fallback: clear each populated filter input directly and fire the filter events.
        if (!cleared) {
            List<WebElement> filterInputs = driver.findElements(
                    By.xpath("//input[contains(@id,'filterCell') and string-length(@value) > 0]"));
            if (!filterInputs.isEmpty()) {
                logger.info("[clearAllColumnFilters] Clearing {} populated filter input(s) directly", filterInputs.size());
                for (WebElement input : filterInputs) {
                    try {
                        ((JavascriptExecutor) driver).executeScript(
                                "arguments[0].value='';"
                                        + "arguments[0].dispatchEvent(new Event('input',{bubbles:true}));"
                                        + "arguments[0].dispatchEvent(new Event('change',{bubbles:true}));"
                                        + "arguments[0].dispatchEvent(new KeyboardEvent('keyup',{bubbles:true,key:'Enter',keyCode:13}));"
                                        + "arguments[0].blur();",
                                input);
                    } catch (StaleElementReferenceException ignored) {
                        // input re-rendered as filters cleared – fine
                    }
                }
                cleared = true;
            }
        }

        if (cleared) {
            // Let the table re-load the full (unfiltered) result set before the next value is typed.
            waits.waitForProcessingToFinishOptimized(processingTable, 1, 10);
            logger.info("[clearAllColumnFilters] Filters cleared and table reloaded in {} ms",
                    System.currentTimeMillis() - startTime);
        } else {
            logger.info("[clearAllColumnFilters] No active filters to clear ({} ms)",
                    System.currentTimeMillis() - startTime);
        }
    }

    public void applyCriteriaToTransactionWorklist(TransactionWorklist allTransactions, List<Map<String, String>> mapList) {
        final long startTime = System.currentTimeMillis();
        logger.info("[applyCriteriaToTransactionWorklist] Starting, {} criteria to apply", mapList.size());

        // Optimize: Reset result view only if it's dirty (has active filters).
        // This saves ~14 seconds on a clean page while still ensuring reset when needed.
        long resetStart = System.currentTimeMillis();
        if (isResultViewDirty()) {
            logger.info("[applyCriteriaToTransactionWorklist] Dirty filter state detected – resetting result view");
            resetResultView();
            logger.info("[applyCriteriaToTransactionWorklist] resetResultView() took {} ms",
                    System.currentTimeMillis() - resetStart);
        } else {
            logger.info("[applyCriteriaToTransactionWorklist] Result view is clean – skipping reset (saved {} ms)",
                    System.currentTimeMillis() - resetStart);
        }

        WebElement sectionToExpand = driver.findElement(By.xpath(XPATH_SECTION_TO_EXPAND));
        boolean isCollapsed = sectionToExpand.getAttribute("class").contains("collapsed");
        if (isCollapsed) {
            sectionToExpand.click();
        }
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                long fieldStart = System.currentTimeMillis();
                switch (field) {
                    case "Assigned":
                        waits.waitForElementVisibility(assignedToField);
                        utils.chooseValueFromSelectDropdown(assignedToField, allTransactions.getAssigned());
                        break;
                    case "Active":
                        waits.waitForElementVisibility(activeFlag);
                        utils.chooseValueFromSelectDropdown(activeFlag, allTransactions.getActiveInactive());
                        break;
                    case "Date From":
                        // Expand the search section first if collapsed, then wait for the field to be interactable.
                        // Without this wait the field may still be hidden right after resetResultView().
                        waits.waitForElementToBeClickable(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(value);
                        break;
                    default:
                        logger.info("\"{}\" - SUCH CRITERIA IS NOT IMPLEMENTED", field);
                        break;
                }
                logger.info("[applyCriteriaToTransactionWorklist] field '{}' set in {} ms",
                        field, System.currentTimeMillis() - fieldStart);
            } else {
                logger.error("Value is null for field: {}", field);
                return;
            }
        }
        logger.info("[applyCriteriaToTransactionWorklist] All criteria applied in {} ms total",
                System.currentTimeMillis() - startTime);
    }

    public void applyFiltersToTransactionWorklist(List<Map<String, String>> mapList) {
        final long startTime = System.currentTimeMillis();
        logger.info("[applyFiltersToTransactionWorklist] Starting, {} filter(s) to apply", mapList.size());

        // Always reset the result-table filters BEFORE entering a new value, so each invocation
        // starts from a clean, fully-rendered state and never reads results left over from a
        // previous filter. clearAllColumnFilters() also waits for the table to finish re-loading.
        long resetStart = System.currentTimeMillis();
        clearAllColumnFilters();
        logger.info("[applyFiltersToTransactionWorklist] Filters reset before applying new value in {} ms",
                System.currentTimeMillis() - resetStart);

        Utils utils = new Utils();
        WebElement sectionToExpand = driver.findElement(By.xpath(XPATH_SECTION_TO_EXPAND));
        boolean isCollapsed = sectionToExpand.getAttribute("class").contains("collapsed");

        if (isCollapsed) {
            logger.info("[applyFiltersToTransactionWorklist] Filter section is collapsed – expanding");
            sectionToExpand.click();
        }

        String appliedMessageId = null;
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                long filterStart = System.currentTimeMillis();
                switch (field) {
                    case "Message Id":
                        String idToInsert = value.equals("remembered") ? resolveNumericMessageId() : value;
                        logger.info("[applyFiltersToTransactionWorklist] using Message Id = [{}]", idToInsert);
                        insertValueIntoVisibleMessageIdField(idToInsert);
                        appliedMessageId = idToInsert;
                        break;
                    default:
                        utils.filterResultsByColumnAndValue(field, value);
                        break;
                }
                logger.info("[applyFiltersToTransactionWorklist] Filter '{}' = '{}' applied in {} ms",
                        field, value, System.currentTimeMillis() - filterStart);
            }
        }

        long waitStart = System.currentTimeMillis();
        if (appliedMessageId != null) {
            // Hardened wait: do not just wait for "some" row – wait until the grid has fully
            // settled into its filtered state (every visible row carries the filtered Message Id),
            // so the subsequent row-1 read cannot pick up a stale, pre-filter transaction.
            waitForMessageIdFilterApplied(appliedMessageId);
        } else {
            waitForFilterResultsToAppear();
        }
        logger.info("[applyFiltersToTransactionWorklist] Verified filter results appeared in {} ms",
                System.currentTimeMillis() - waitStart);

        logger.info("[applyFiltersToTransactionWorklist] All filters applied in {} ms total",
                System.currentTimeMillis() - startTime);
    }

    private String resolveNumericMessageId() {
        String messageId = scenarioDataContainer.getValue("messageId");
        String currentTransactionId = scenarioDataContainer.getValue("currentTransactionId");
        System.out.println("DEBUG [resolveNumericMessageId]: messageId=[" + messageId + "], currentTransactionId=[" + currentTransactionId + "]");

        if (messageId != null && !messageId.trim().isEmpty() && messageId.trim().matches("\\d+")) {
            System.out.println("DEBUG [resolveNumericMessageId]: using 'messageId' (from UI)");
            return messageId.trim();
        }
        if (currentTransactionId != null && !currentTransactionId.trim().isEmpty() && currentTransactionId.trim().matches("\\d+")) {
            System.out.println("DEBUG [resolveNumericMessageId]: using 'currentTransactionId' (from SOAP/MQ)");
            return currentTransactionId.trim();
        }
        throw new AssertionError(
                "No numeric Message ID available. messageId=[" + messageId + "], currentTransactionId=[" + currentTransactionId + "]"
        );
    }

    /**
     * Finds the visible Message Id filter input (across both tabs), sets the given value
     * and triggers the filter events. Retries up to 3 times on StaleElementReferenceException.
     */
    private void insertValueIntoVisibleMessageIdField(String idToInsert) {
        int maxAttempts = 3;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                WebElement field = findVisibleMessageIdField();
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", field);

                // Try Selenium sendKeys first
                boolean set = false;
                try {
                    field.clear();
                    field.sendKeys(idToInsert);
                    if (idToInsert.equals(field.getAttribute("value"))) {
                        set = true;
                    }
                } catch (Exception ignored) {
                    // sendKeys failed – will fall back to JS
                }

                // Fallback to JS
                if (!set) {
                    ((JavascriptExecutor) driver).executeScript(
                            "arguments[0].value=''; arguments[0].value=arguments[1];", field, idToInsert);
                }

                // Trigger filter events and wait for table to react
                ((JavascriptExecutor) driver).executeScript(
                        "arguments[0].focus();"
                                + "arguments[0].dispatchEvent(new Event('input',{bubbles:true}));"
                                + "arguments[0].dispatchEvent(new Event('change',{bubbles:true}));"
                                + "arguments[0].dispatchEvent(new KeyboardEvent('keyup',{bubbles:true,key:'Enter',keyCode:13}));"
                                + "arguments[0].blur();",
                        field
                );

                // Wait for the table to finish processing using optimized version
                // Super aggressive timeout: 1s quick check, 10s max waiting
                // Filter operations should complete quickly or fail fast
                waits.waitForProcessingToFinishOptimized(processingTable, 1, 10);
                System.out.println("DEBUG [insertValueIntoVisibleMessageIdField]: value [" + idToInsert + "] inserted on attempt " + attempt);
                return;

            } catch (StaleElementReferenceException e) {
                System.out.println("WARN [insertValueIntoVisibleMessageIdField]: StaleElement on attempt " + attempt);
                if (attempt == maxAttempts) {
                    throw new AssertionError("Failed to insert Message Id after " + maxAttempts + " attempts due to stale element", e);
                }
                try {
                    Thread.sleep(300);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    public void clickColumnIfNotSelectedOnPlusMinusDropdown(String column) {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        // Wait for the column selector dropdown to appear instead of fixed sleep
        String checkboxPath = String.format(XPATH_COLUMN_CHECKBOX_TEMPLATE, column);
        new WebDriverWait(driver, 10).until(
                ExpectedConditions.presenceOfElementLocated(By.xpath(checkboxPath))
        );
    }

    public void clickColumnOnPlusMinusDropdown(String column) {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String checkboxPath = String.format(XPATH_COLUMN_CHECKBOX_TEMPLATE, column);
        WebElement columnCheckbox = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(checkboxPath)));
        JavascriptExecutor js = (JavascriptExecutor) driver;
        js.executeScript("arguments[0].scrollIntoView();", columnCheckbox);
        wait.until(ExpectedConditions.elementToBeClickable(columnCheckbox));
        js.executeScript("arguments[0].click();", columnCheckbox);
    }

    public boolean isColumnVisible(String column) {
        String columnPath = String.format(XPATH_COLUMN_LABEL_TEMPLATE, column);
        try {
            driver.manage().timeouts().implicitlyWait(0, java.util.concurrent.TimeUnit.MILLISECONDS);
            List<WebElement> elements = driver.findElements(By.xpath(columnPath));
            return !elements.isEmpty() && elements.get(0).isDisplayed();
        } catch (Exception e) {
            return false;
        } finally {
            driver.manage().timeouts().implicitlyWait(5, java.util.concurrent.TimeUnit.SECONDS);
        }
    }

    private boolean isColumnVisibleWithWait(String column, int seconds) {
        String columnPath = String.format(XPATH_COLUMN_LABEL_TEMPLATE, column);
        try {
            new WebDriverWait(driver, seconds)
                    .until(ExpectedConditions.visibilityOfElementLocated(By.xpath(columnPath)));
            return true;
        } catch (TimeoutException e) {
            return false;
        }
    }

    public void selectColumnToBeInvisible(String column) {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String checkboxPath = String.format(XPATH_COLUMN_CHECKBOX_TEMPLATE, column);
        WebElement columnCheckbox = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(checkboxPath)));
        wait.until(ExpectedConditions.elementToBeClickable(plusMinusColumns)).click();
        try {
            JavascriptExecutor js = (JavascriptExecutor) driver;
            js.executeScript("arguments[0].scrollIntoView();", columnCheckbox);
            js.executeScript("arguments[0].click();", columnCheckbox);
        } catch (Exception e) {
            System.out.println("Could not find the checkbox for the column");
        }
        clickColumnOnPlusMinusDropdown(column);
    }

    public void selectColumnToBeVisible(String column) {
        final long startTime = System.currentTimeMillis();

        waits.waitForProcessingToFinishOptimized(processingTable, 1, 10);
        if (isColumnVisibleWithWait(column, 5)) {
            logger.info("[selectColumnToBeVisible] Column '{}' already visible", column);
            return;
        }

        try {
            WebDriverWait wait = new WebDriverWait(driver, 5);

            // Click dropdown button
            wait.until(ExpectedConditions.elementToBeClickable(plusMinusColumns)).click();

            // Find and click checkbox
            String checkboxPath = String.format(XPATH_COLUMN_CHECKBOX_TEMPLATE, column);
            WebElement checkbox = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(checkboxPath)));
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true); arguments[0].click();", checkbox);

            // Wait for column to appear in the header
            String labelPath = String.format(XPATH_COLUMN_LABEL_TEMPLATE, column);
            wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(labelPath)));

            // Wait for processing then do multiple visibility checks with backoff
            // Super aggressive: 1s quick check, 10s max (column visibility should be fast)
            waits.waitForProcessingToFinishOptimized(processingTable, 1, 10);

            // Add additional verification attempts with small delays to ensure DOM has updated
            int maxVerificationAttempts = 3;
            int delayMs = 100;
            for (int attempt = 1; attempt <= maxVerificationAttempts; attempt++) {
                if (isColumnVisible(column)) {
                    long elapsedMs = System.currentTimeMillis() - startTime;
                    logger.info("[selectColumnToBeVisible] Column '{}' confirmed visible (attempt {}, {} ms total)",
                            column, attempt, elapsedMs);
                    return;
                }
                if (attempt < maxVerificationAttempts) {
                    try {
                        Thread.sleep(delayMs);
                        delayMs *= 2; // exponential backoff
                    } catch (InterruptedException e) {
                        Thread.currentThread().interrupt();
                    }
                }
            }

            // If we get here, column was not visible after all retries
            throw new AssertionError("Column '" + column + "' did not appear visible after selection (all verification attempts failed)");

        } catch (TimeoutException e) {
            long elapsedMs = System.currentTimeMillis() - startTime;
            throw new AssertionError("Failed to add column '" + column + "' within 5 seconds (elapsed: " + elapsedMs + "ms)", e);
        }
    }

    public void openTransaction() {
        boolean found = false;
        waits.waitForProcessingToFinish(processingTable);
        while (!found) {
            try {
                waits.waitForElementToBeClickableAndClick(By.xpath(XPATH_NO_OF_ALERTS_FIRST));
                found = true;
            } catch (StaleElementReferenceException e) {
                // catch
            }
        }
    }

    public void getFirstAvailableTransactionId() {
        String transactionId = firstAvailableTransactionId.getText();
        scenarioDataContainer.putValue("transactionId", transactionId);
        System.out.println("First available transactionId: " + transactionId);
    }

    public void openAlert(String alertNumber) {
        try {
            int rowNum = Integer.parseInt(alertNumber);
            String xpath = String.format(XPATH_ALERT_IDENTIFIER_BY_INDEX, rowNum);
            waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
        } catch (NumberFormatException e) {
            logger.error("Invalid alert number: " + alertNumber, e);
        }
    }

    public void openFirstAlert() {
        boolean found = false;
        int row = 1;
        // Wait for the table to finish (re)loading after filters are applied,
        // otherwise we may try to click the link before the rows are rendered.
        waits.waitForProcessingToFinish(processingTable);
        while (!found) {
            try {
                String path = String.format(XPATH_NO_OF_ALERTS_BY_INDEX, row);
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                found = true;
            } catch (StaleElementReferenceException e) {
                // catch exception and retry without message
            }
        }
    }

    public void removeValue(String key) {
        scenarioDataContainer.removeValue(key);
    }

    public void insertTransactionIdByIndexIntoMessageId(int index) {
        String trxIdsStr = scenarioDataContainer.getValue("transactionIds");
        if (trxIdsStr == null || trxIdsStr.isEmpty()) {
            throw new AssertionError("No remembered transaction IDs found.");
        }
        List<String> trxIds = List.of(trxIdsStr.replaceAll("[\\[\\]\\s]", "").split(","));
        if (index < 1 || index > trxIds.size()) {
            throw new AssertionError("Index out of bounds for transaction IDs list.");
        }
        final String txnId = trxIds.get(index - 1);
        System.out.println("DEBUG: Retrieved transaction ID (index " + index + "): " + txnId);

        System.out.println("DEBUG: Waiting for processing to finish...");
        waits.waitForProcessingToFinish(processingTable);

        // Retry mechanism to handle StaleElementReferenceException
        int maxAttempts = 3;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                System.out.println("DEBUG: Attempt " + attempt + " - Finding visible message ID field...");

                WebElement messageIdField = findVisibleMessageIdField();

                System.out.println("DEBUG: Waiting for element visibility...");
                waits.waitForElementVisibility(messageIdField);

                System.out.println("DEBUG: Element is visible, scrolling into view...");
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", messageIdField);

                // Try clearing and setting value using Selenium first (more reliable)
                boolean valueSetSuccessfully = false;
                try {
                    System.out.println("DEBUG: Attempting to set value using Selenium sendKeys...");
                    messageIdField.clear();
                    Thread.sleep(300);
                    messageIdField.sendKeys(txnId);
                    Thread.sleep(300);

                    String actualValue = messageIdField.getAttribute("value");
                    System.out.println("DEBUG: Selenium approach - field value: " + actualValue);

                    if (txnId.equals(actualValue)) {
                        System.out.println("✅ Value set successfully using Selenium sendKeys");
                        valueSetSuccessfully = true;
                    }
                } catch (Exception e) {
                    System.out.println("⚠️ Selenium sendKeys failed: " + e.getMessage());
                }

                // Fallback to JavaScript if Selenium didn't work
                if (!valueSetSuccessfully) {
                    System.out.println("DEBUG: Falling back to JavaScript approach...");
                    ((JavascriptExecutor) driver).executeScript("arguments[0].value='';", messageIdField);
                    Thread.sleep(200);
                    ((JavascriptExecutor) driver).executeScript("arguments[0].value=arguments[1];", messageIdField, txnId);

                    String actualValue = (String) ((JavascriptExecutor) driver).executeScript("return arguments[0].value;", messageIdField);
                    System.out.println("DEBUG: JavaScript approach - field value: " + actualValue);

                    if (txnId.equals(actualValue)) {
                        System.out.println("✅ Value set successfully using JavaScript");
                        valueSetSuccessfully = true;
                    }
                }

                if (!valueSetSuccessfully) {
                    System.out.println("❌ FAILED to set value in field!");
                    throw new AssertionError("Could not set transaction ID value in Message ID field");
                }

                // Trigger events to activate filter
                System.out.println("DEBUG: Triggering filter activation events...");
                ((JavascriptExecutor) driver).executeScript(
                        "arguments[0].focus();"
                                + "arguments[0].dispatchEvent(new Event('input', { bubbles: true }));"
                                + "arguments[0].dispatchEvent(new Event('change', { bubbles: true }));"
                                + "arguments[0].dispatchEvent(new Event('keyup', { bubbles: true }));"
                                + "arguments[0].blur();",
                        messageIdField
                );

                // Wait for filter to apply
                System.out.println("DEBUG: Waiting 2 seconds for filter to apply...");
                try {
                    Thread.sleep(2000);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }

                System.out.println("DEBUG: Waiting for table processing...");
                waits.waitForProcessingToFinish(processingTable);

                System.out.println("✅ Successfully inserted and filtered for transaction ID on attempt " + attempt);
                System.out.println("Inserted Message ID: " + txnId);
                return; // Success - exit method

            } catch (org.openqa.selenium.StaleElementReferenceException e) {
                System.out.println("⚠️ StaleElementReferenceException on attempt " + attempt + " - element became stale, retrying...");
                if (attempt == maxAttempts) {
                    System.out.println("❌ Failed after " + maxAttempts + " attempts due to stale element");
                    throw new AssertionError("Failed to insert transaction ID after " + maxAttempts + " attempts - element keeps becoming stale", e);
                }
                // Wait a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            } catch (Exception e) {
                System.out.println("❌ Unexpected error on attempt " + attempt + ": " + e.getMessage());
                if (attempt == maxAttempts) {
                    throw new AssertionError("Failed to insert transaction ID after " + maxAttempts + " attempts", e);
                }
                // Wait a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    public void insertRememberedTransactionIdIntoMessageId() {
        String txnId = scenarioDataContainer.getValue("currentTransactionId");
        System.out.println("DEBUG: Retrieved transaction ID from container: " + txnId);

        if (txnId == null || txnId.isEmpty()) {
            throw new AssertionError("No remembered transaction ID to insert.");
        }

        System.out.println("DEBUG: Waiting for processing to finish...");
        waits.waitForProcessingToFinish(processingTable);

        // Retry mechanism to handle StaleElementReferenceException
        int maxAttempts = 3;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                System.out.println("DEBUG: Attempt " + attempt + " - Finding visible message ID field...");

                WebElement messageIdField = findVisibleMessageIdField();

                System.out.println("DEBUG: Waiting for element visibility...");
                waits.waitForElementVisibility(messageIdField);

                System.out.println("DEBUG: Element is visible, scrolling into view...");
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", messageIdField);

                // Try clearing and setting value using Selenium first (more reliable)
                boolean valueSetSuccessfully = false;
                try {
                    System.out.println("DEBUG: Attempting to set value using Selenium sendKeys...");
                    messageIdField.clear();
                    Thread.sleep(300);
                    messageIdField.sendKeys(txnId);
                    Thread.sleep(300);

                    String actualValue = messageIdField.getAttribute("value");
                    System.out.println("DEBUG: Selenium approach - field value: " + actualValue);

                    if (txnId.equals(actualValue)) {
                        System.out.println("✅ Value set successfully using Selenium sendKeys");
                        valueSetSuccessfully = true;
                    }
                } catch (Exception e) {
                    System.out.println("⚠️ Selenium sendKeys failed: " + e.getMessage());
                }

                // Fallback to JavaScript if Selenium didn't work
                if (!valueSetSuccessfully) {
                    System.out.println("DEBUG: Falling back to JavaScript approach...");
                    ((JavascriptExecutor) driver).executeScript("arguments[0].value='';", messageIdField);
                    Thread.sleep(200);
                    ((JavascriptExecutor) driver).executeScript("arguments[0].value=arguments[1];", messageIdField, txnId);

                    String actualValue = (String) ((JavascriptExecutor) driver).executeScript("return arguments[0].value;", messageIdField);
                    System.out.println("DEBUG: JavaScript approach - field value: " + actualValue);

                    if (txnId.equals(actualValue)) {
                        System.out.println("✅ Value set successfully using JavaScript");
                        valueSetSuccessfully = true;
                    }
                }

                if (!valueSetSuccessfully) {
                    System.out.println("❌ FAILED to set value in field!");
                    throw new AssertionError("Could not set transaction ID value in Message ID field");
                }

                // Trigger events to activate filter
                System.out.println("DEBUG: Triggering filter activation events...");
                ((JavascriptExecutor) driver).executeScript(
                        "arguments[0].focus();"
                                + "arguments[0].dispatchEvent(new Event('input', { bubbles: true }));"
                                + "arguments[0].dispatchEvent(new Event('change', { bubbles: true }));"
                                + "arguments[0].dispatchEvent(new Event('keyup', { bubbles: true }));"
                                + "arguments[0].blur();",
                        messageIdField
                );

                // Wait for filter to apply
                System.out.println("DEBUG: Waiting 2 seconds for filter to apply...");
                try {
                    Thread.sleep(2000);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }

                System.out.println("DEBUG: Waiting for table processing...");
                waits.waitForProcessingToFinish(processingTable);

                System.out.println("✅ Successfully inserted and filtered for transaction ID on attempt " + attempt);
                System.out.println("Remembered Message ID: " + txnId);
                return; // Success - exit method

            } catch (org.openqa.selenium.StaleElementReferenceException e) {
                System.out.println("⚠️ StaleElementReferenceException on attempt " + attempt + " - element became stale, retrying...");
                if (attempt == maxAttempts) {
                    System.out.println("❌ Failed after " + maxAttempts + " attempts due to stale element");
                    throw new AssertionError("Failed to insert transaction ID after " + maxAttempts + " attempts - element keeps becoming stale", e);
                }
                // Wait a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            } catch (Exception e) {
                System.out.println("❌ Unexpected error on attempt " + attempt + ": " + e.getMessage());
                if (attempt == maxAttempts) {
                    throw new AssertionError("Failed to insert transaction ID after " + maxAttempts + " attempts", e);
                }
                // Wait a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    private WebElement findVisibleMessageIdField() {
        // First ensure the table has finished any processing using optimized version
        waits.waitForProcessingToFinishOptimized(processingTable, 1, 10);

        // Use WebDriverWait to poll until the visible filter input appears (reduced to 5s - field should be visible quickly)
        WebDriverWait wait = new WebDriverWait(driver, 5);
        try {
            WebElement field = wait.until(driver -> {
                List<WebElement> candidates = driver.findElements(By.xpath(XPATH_MESSAGE_ID_FILTER_ANY));
                for (WebElement el : candidates) {
                    try {
                        if (el.isDisplayed()) {
                            return el;
                        }
                    } catch (StaleElementReferenceException ignored) {
                        // element became stale – next poll will re-query
                    }
                }
                return null; // not found yet – WebDriverWait will retry
            });
            System.out.println("DEBUG: Using visible Message ID field with id=" + field.getAttribute("id"));
            return field;
        } catch (org.openqa.selenium.TimeoutException e) {
            // Log all candidate IDs for diagnostics
            List<WebElement> all = driver.findElements(By.xpath(XPATH_MESSAGE_ID_FILTER_ANY));
            List<String> ids = new java.util.ArrayList<>();
            for (WebElement el : all) {
                try {
                    ids.add(el.getAttribute("id"));
                } catch (Exception ex) {
                    ids.add("STALE");
                }
            }
            System.err.println("WARN [findVisibleMessageIdField]: " + all.size()
                    + " candidate(s) found but none visible. IDs: "
                    + String.join(", ", ids));
            throw new NoSuchElementException(
                    "No visible Message ID filter field found after 5s (xpath: " + XPATH_MESSAGE_ID_FILTER_ANY + ")", e);
        }
    }

    private void waitForFilterResultsToAppear() {
        final long startTime = System.currentTimeMillis();
        // Reduced from 20s to 10s for better performance after filter application
        final int maxWaitSeconds = 10;

        // NOTE: We intentionally do NOT call waitForProcessingToFinishOptimized here.
        // filterResultsByColumnAndValue() already waits for the table processing overlay to
        // disappear after applying the filter, so repeating that quick-check just wasted ~1s
        // on every filter. The row-presence wait below implicitly waits for the (re)load to
        // finish anyway, because rows only appear once processing is done.

        // Wait for at least one row to appear in the active worklist section
        String allTransactionsTableId = "SNB_WLM_TransactionWorklist_SelectedTransactions_interactiveListTable";
        String activeTransactionsTableId = "SNB_WLM_TransactionWorklist_SelectedActiveTransactions_interactiveListTable";

        // XPath that matches the data rows of whichever worklist table is present.
        // Each union branch must repeat the //tbody/tr suffix, otherwise XPath operator
        // precedence ('|' binds weakest) would make the first branch match the <table>
        // element itself instead of its rows.
        final String rowsXPath =
                "//table[@id='" + allTransactionsTableId + "']//tbody/tr"
                + " | //table[@id='" + activeTransactionsTableId + "']//tbody/tr";

        // Poll quickly (250ms) instead of the default 500ms so we react as soon as rows render.
        WebDriverWait wait = new WebDriverWait(driver, maxWaitSeconds, 250);

        try {
            // Check for either results rows OR "No records found" message
            wait.until(driver1 -> {
                // Check if "No records found" message is displayed
                try {
                    List<WebElement> noRecordsElements = driver1.findElements(
                            By.xpath("//td[contains(text(),'No records found')]")
                    );
                    if (!noRecordsElements.isEmpty() && noRecordsElements.get(0).isDisplayed()) {
                        logger.info("[waitForFilterResultsToAppear] No records found message displayed");
                        return true;
                    }
                } catch (Exception ignored) {
                }

                // Check for at least one data row in tbody
                try {
                    List<WebElement> rows = driver1.findElements(By.xpath(rowsXPath));
                    if (!rows.isEmpty()) {
                        long elapsedMs = System.currentTimeMillis() - startTime;
                        logger.info("[waitForFilterResultsToAppear] Results appeared with {} row(s) in {} ms",
                                rows.size(), elapsedMs);
                        return true;
                    }
                } catch (Exception ignored) {
                }

                return false;
            });

            // Verify row count has stabilized (check a second time after small delay)
            int rowCountFirst = driver.findElements(By.xpath(rowsXPath)).size();

            if (rowCountFirst > 0) {
                try {
                    Thread.sleep(200);
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                }

                int rowCountSecond = driver.findElements(By.xpath(rowsXPath)).size();
                long totalElapsedMs = System.currentTimeMillis() - startTime;

                if (rowCountFirst == rowCountSecond) {
                    logger.debug("[waitForFilterResultsToAppear] Row count stable at {} rows (elapsed: {} ms)",
                            rowCountFirst, totalElapsedMs);
                } else {
                    logger.warn("[waitForFilterResultsToAppear] Row count changed from {} to {} - data might still be loading",
                            rowCountFirst, rowCountSecond);
                }
            }

        } catch (TimeoutException e) {
            long elapsedMs = System.currentTimeMillis() - startTime;
            throw new AssertionError(
                    "Filter results did not appear within " + maxWaitSeconds + " seconds (elapsed: " + elapsedMs + "ms). "
                    + "Either table is empty, has no visible rows, or processing overlay did not disappear.",
                    e
            );
        }

        logger.info("[waitForFilterResultsToAppear] Filter results verification completed in {} ms",
                System.currentTimeMillis() - startTime);
    }

    private void waitForMessageIdFilterApplied(String expectedMessageId) {
        final long startTime = System.currentTimeMillis();
        final int maxWaitSeconds = 15;
        logger.info("[waitForMessageIdFilterApplied] Waiting until all visible rows carry Message Id = [{}]",
                expectedMessageId);

        // Ensure any table processing overlay has cleared before inspecting the rows.
        waits.waitForProcessingToFinishOptimized(processingTable, 1, maxWaitSeconds);

        final String allTable = "SNB_WLM_TransactionWorklist_SelectedTransactions_interactiveListTable";
        final String activeTable = "SNB_WLM_TransactionWorklist_SelectedActiveTransactions_interactiveListTable";
        // The "Message Id" column is rendered with the TRANSACTION_GROUP_ID css class in both sections.
        final String msgIdCellsXPath =
                "//table[@id='" + allTable + "']//tbody/tr/td[contains(@class,'TRANSACTION_GROUP_ID')]"
                        + " | //table[@id='" + activeTable + "']//tbody/tr/td[contains(@class,'TRANSACTION_GROUP_ID')]";

        WebDriverWait wait = new WebDriverWait(driver, maxWaitSeconds, 250);
        try {
            wait.until(d -> {
                try {
                    List<WebElement> cells = d.findElements(By.xpath(msgIdCellsXPath));
                    boolean sawDisplayedRow = false;
                    for (WebElement cell : cells) {
                        boolean displayed;
                        try {
                            displayed = cell.isDisplayed();
                        } catch (StaleElementReferenceException se) {
                            return false; // DOM is mutating – re-poll
                        }
                        if (!displayed) {
                            continue; // ignore rows in a collapsed/hidden section
                        }
                        sawDisplayedRow = true;
                        if (!expectedMessageId.equals(cell.getText().trim())) {
                            return false; // a stale / non-matching row is still rendered
                        }
                    }
                    // Success only when at least one row is shown AND every visible row matches.
                    return sawDisplayedRow;
                } catch (StaleElementReferenceException se) {
                    return false;
                }
            });
        } catch (TimeoutException e) {
            String actual = collectVisibleMessageIds(msgIdCellsXPath);
            throw new AssertionError(
                    "Message Id filter did not settle within " + maxWaitSeconds + "s. Expected the grid to show only"
                            + " rows with Message Id [" + expectedMessageId + "] but it showed: [" + actual + "]", e);
        }

        try {
            Thread.sleep(200);
        } catch (InterruptedException ie) {
            Thread.currentThread().interrupt();
        }
        String afterSettle = collectVisibleMessageIds(msgIdCellsXPath);
        for (String id : afterSettle.split(",\\s*")) {
            if (!id.isEmpty() && !expectedMessageId.equals(id.trim())) {
                throw new AssertionError(
                        "Message Id filter state was not stable. Expected only [" + expectedMessageId
                                + "] but grid showed: [" + afterSettle + "]");
            }
        }
        logger.info("[waitForMessageIdFilterApplied] Filter settled and verified in {} ms",
                System.currentTimeMillis() - startTime);
    }

    private String collectVisibleMessageIds(String msgIdCellsXPath) {
        try {
            List<WebElement> cells = driver.findElements(By.xpath(msgIdCellsXPath));
            java.util.List<String> ids = new java.util.ArrayList<>();
            for (WebElement cell : cells) {
                try {
                    if (cell.isDisplayed()) {
                        ids.add(cell.getText().trim());
                    }
                } catch (Exception ignored) {
                }
            }
            return String.join(", ", ids);
        } catch (Exception e) {
            return "<unavailable>";
        }
    }

    public void verifyValueInColumnAndRow(String expectedValue, String columnName, int rowNumber, String sectionName) {
        final long totalStartTime = System.currentTimeMillis();
        logger.info("[verifyValueInColumnAndRow] ===== STARTING VERIFICATION (section='{}', column='{}', row={}, expected='{}') =====",
                sectionName, columnName, rowNumber, expectedValue);

        String sectionId;
        if ("All Transactions".equalsIgnoreCase(sectionName)) {
            sectionId = "SNB_WLM_TransactionWorklist_SelectedTransactions";
        } else if ("Active Transactions".equalsIgnoreCase(sectionName)) {
            sectionId = "SNB_WLM_TransactionWorklist_SelectedActiveTransactions";
        } else {
            throw new IllegalArgumentException("Unknown Transaction Worklist section: " + sectionName);
        }

        String tableId = sectionId + "_interactiveListTable";

        // Step 1: Wait for table visibility
        long step1Start = System.currentTimeMillis();
        waits.waitForElementVisibility(By.id(tableId), 15);
        long step1Duration = System.currentTimeMillis() - step1Start;
        logger.info("[verifyValueInColumnAndRow] Step 1 - Table visibility wait: {} ms", step1Duration);

        // Step 2: Wait for processing to finish (optimized) - reduced timeouts for performance
        long step2Start = System.currentTimeMillis();
        waits.waitForProcessingToFinishOptimized(processingTable, 1, 10);
        long step2Duration = System.currentTimeMillis() - step2Start;
        logger.info("[verifyValueInColumnAndRow] Step 2 - Processing wait (optimized): {} ms", step2Duration);

        // Step 3: Find column index
        long step3Start = System.currentTimeMillis();
        int columnIndex = findColumnIndex(tableId, columnName, sectionName);
        long step3Duration = System.currentTimeMillis() - step3Start;
        logger.info("[verifyValueInColumnAndRow] Step 3 - Find column index: {} ms (columnIndex={})", step3Duration, columnIndex);

        if (columnIndex == -1) {
            throw new AssertionError("Column '" + columnName + "' not found in section '" + sectionName + "'");
        }

        // Step 4: Build XPath and wait for cell visibility
        long step4Start = System.currentTimeMillis();
        String cellXPath = "//table[@id='" + tableId + "']//tbody/tr[" + rowNumber + "]/td[" + columnIndex + "]";
        By cellLocator = By.xpath(cellXPath);

        try {
            waits.waitForElementVisibility(cellLocator, 15);
        } catch (TimeoutException e) {
            long step4Duration = System.currentTimeMillis() - step4Start;
            logger.error("[verifyValueInColumnAndRow] Step 4 - Cell visibility failed after {} ms", step4Duration);
            String detailedError = buildDetailedErrorMessage(tableId, rowNumber, columnIndex, columnName, sectionName);
            throw new AssertionError(detailedError, e);
        }
        long step4Duration = System.currentTimeMillis() - step4Start;
        logger.info("[verifyValueInColumnAndRow] Step 4 - Cell visibility wait: {} ms", step4Duration);

        // Step 5: Second processing wait before reading value - reduced timeouts for performance
        long step5Start = System.currentTimeMillis();
        waits.waitForProcessingToFinishOptimized(processingTable, 1, 10);
        long step5Duration = System.currentTimeMillis() - step5Start;
        logger.info("[verifyValueInColumnAndRow] Step 5 - Second processing wait (optimized): {} ms", step5Duration);

        // Step 6: Retrieve cell value with stability check (retry logic for race condition fix)
        long step6Start = System.currentTimeMillis();
        String actualValue = waitForCellValueStability(cellLocator, 5, 100);
        long step6Duration = System.currentTimeMillis() - step6Start;
        logger.info("[verifyValueInColumnAndRow] Step 6 - Get cell value: {} ms (actualValue='{}')", step6Duration, actualValue);

        long totalElapsedTime = System.currentTimeMillis() - totalStartTime;
        logger.info("[verifyValueInColumnAndRow] ===== VERIFICATION COMPLETE =====");
        logger.info("[verifyValueInColumnAndRow] BREAKDOWN: TableVis={}ms, ProcWait1={}ms, FindCol={}ms, CellVis={}ms, ProcWait2={}ms, GetValue={}ms | TOTAL={}ms",
                step1Duration, step2Duration, step3Duration, step4Duration, step5Duration, step6Duration, totalElapsedTime);

        if (!expectedValue.equals(actualValue)) {
            logger.error("[verifyValueInColumnAndRow] VALUE MISMATCH: expected='{}' but actual='{}'", expectedValue, actualValue);
            throw new AssertionError("Expected value '" + expectedValue + "' but found '" + actualValue
                    + "' in column '" + columnName + "', row " + rowNumber + ", section '" + sectionName + "'");
        }
        logger.info("[verifyValueInColumnAndRow] VALUE VERIFIED: '{}' matches expected value", actualValue);
    }

    /**
     * Waits for cell value to stabilize (handles race condition where element renders but text is still updating).
     * Reads the value multiple times and verifies it doesn't change between reads.
     *
     * @param cellLocator locator of the cell element
     * @param maxRetries maximum number of retry attempts
     * @param stabilityWaitMs wait time between stability checks in milliseconds
     * @return stable cell value
     */
    private String waitForCellValueStability(By cellLocator, int maxRetries, int stabilityWaitMs) {
        String previousValue = null;
        int attempt = 0;

        while (attempt < maxRetries) {
            try {
                WebElement cell = driver.findElement(cellLocator);
                String currentValue = cell.getText().trim();

                if (previousValue != null && previousValue.equals(currentValue)) {
                    // Value is stable - hasn't changed between reads
                    logger.debug("[waitForCellValueStability] Value stabilized after {} attempts: '{}'", attempt + 1, currentValue);
                    return currentValue;
                }

                previousValue = currentValue;

                if (attempt < maxRetries - 1) {
                    // Wait before next read to detect value changes
                    try {
                        Thread.sleep(stabilityWaitMs);
                    } catch (InterruptedException e) {
                        Thread.currentThread().interrupt();
                        return currentValue;
                    }
                }

                attempt++;
            } catch (StaleElementReferenceException e) {
                // Element became stale, re-find it and try again
                logger.debug("[waitForCellValueStability] StaleElementReferenceException on attempt {}, retrying", attempt + 1);
                attempt++;
                previousValue = null; // Reset previous value check
            }
        }

        // Return last stable value even if we didn't get perfect stability
        try {
            WebElement cell = driver.findElement(cellLocator);
            String finalValue = cell.getText().trim();
            logger.warn("[waitForCellValueStability] Value did not fully stabilize after {} attempts, returning last value: '{}'", maxRetries, finalValue);
            return finalValue;
        } catch (Exception e) {
            logger.error("[waitForCellValueStability] Failed to get cell value after {} attempts: {}", maxRetries, e.getMessage());
            throw new AssertionError("Failed to read cell value after " + maxRetries + " stability check attempts", e);
        }
    }

    /**
     * Finds the column index efficiently using JavaScript or fallback to Selenium
     */
    private int findColumnIndex(String tableId, String columnName, String sectionName) {
        JavascriptExecutor js = (JavascriptExecutor) driver;
        String columnNameEscaped = columnName.trim().replace("'", "\\'");
        String jsCode = "return Array.from(document.querySelectorAll(\"table[id='" + tableId + "'] thead tr:last-child th\")).findIndex(el => el.textContent.trim() === '" + columnNameEscaped + "') + 1";

        try {
            Object result = js.executeScript(jsCode);
            if (result instanceof Long) {
                int index = ((Long) result).intValue();
                if (index > 0) {
                    return index;
                }
            } else if (result instanceof Double) {
                int index = ((Double) result).intValue();
                if (index > 0) {
                    return index;
                }
            }
        } catch (Exception e) {
            logger.debug("[findColumnIndex] JS lookup failed, using Selenium fallback");
        }

        // Fallback: Selenium search
        String caseInsensitiveXPath = "//table[@id='" + tableId + "']//thead/tr[last()]/th";
        List<WebElement> headers = driver.findElements(By.xpath(caseInsensitiveXPath));
        for (int i = 0; i < headers.size(); i++) {
            if (headers.get(i).getText().trim().equalsIgnoreCase(columnName)) {
                return i + 1;
            }
        }
        return -1;
    }

    /**
     * Builds a detailed error message when cell verification fails
     */
    private String buildDetailedErrorMessage(String tableId, int rowNumber, int columnIndex, String columnName, String sectionName) {
        try {
            driver.manage().timeouts().implicitlyWait(0, java.util.concurrent.TimeUnit.MILLISECONDS);

            List<WebElement> rows = driver.findElements(By.xpath("//table[@id='" + tableId + "']//tbody/tr"));
            String baseMessage = "Row " + rowNumber + " not found in section '" + sectionName + "'";

            if (rowNumber <= rows.size()) {
                WebElement row = rows.get(rowNumber - 1);
                List<WebElement> cells = row.findElements(By.xpath("./td"));
                baseMessage = "Row " + rowNumber + " exists but has only " + cells.size() + " cells (need column index " + columnIndex + " for column '" + columnName + "')";
            } else {
                baseMessage = "Row " + rowNumber + " not found (total rows: " + rows.size() + ")";
            }

            return baseMessage;
        } catch (Exception e) {
            return "Unable to retrieve cell at row " + rowNumber + ", column '" + columnName + "' in section '" + sectionName + "'";
        } finally {
            driver.manage().timeouts().implicitlyWait(5, java.util.concurrent.TimeUnit.SECONDS);
        }
    }

    public void openTransactionNew() {
        final long startTime = System.currentTimeMillis();
        By linkBy = By.xpath(XPATH_TRANSACTION_LINK);

        // Wait for overlays before searching for and clicking link (optimized)
        // Reduced timeout from (3,60) to (2,20) for better performance
        waits.waitForProcessingToFinishOptimized(processingTable, 2, 20);

        boolean clicked = false;
        int attempt = 0;
        while (!clicked && attempt < 5) {
            attempt++;
            try {
                WebElement link = driver.findElement(linkBy);

                // Scroll into view
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", link);

                // Wait for overlays again (in case they reappear after scroll or sort) - optimized
                // Reduced timeout from (3,60) to (2,20) for better performance
                waits.waitForProcessingToFinishOptimized(processingTable, 2, 20);

                waits.waitForElementToBeClickable(link);
                link.click();
                clicked = true;
                long totalTime = System.currentTimeMillis() - startTime;
                logger.info("[openTransactionNew] Transaction opened successfully in {} ms", totalTime);
            } catch (StaleElementReferenceException e) {
                // retry
            } catch (ElementClickInterceptedException e) {
                // Reduced timeout from (3,60) to (2,20) for better performance
                waits.waitForProcessingToFinishOptimized(processingTable, 2, 20);
                // optionally sleep a tiny bit before retrying
                try {
                    Thread.sleep(300);
                } catch (InterruptedException ignored) {
                }
            }
        }
        if (!clicked) {
            throw new RuntimeException("Unable to click first open transaction after several attempts.");
        }
    }

}
