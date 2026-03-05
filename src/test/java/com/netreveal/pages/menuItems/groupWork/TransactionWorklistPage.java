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
    private static final String XPATH_MESSAGE_ID_FILTER = "//input[@id='SNB_WLM_TransactionWorklist_SelectedActiveTransactions_interactiveListTable_WLM_SelectedTransactions_MessageID_filterCell_0']";
    private static final String XPATH_COLUMN_CHECKBOX_TEMPLATE = "//span[text()='%s']/preceding-sibling::input";
    private static final String XPATH_COLUMN_LABEL_TEMPLATE = "//div[text()=\"%s\"]";
    private static final String XPATH_NO_OF_ALERTS_FIRST = "(//td[@class='NO_OF_ALERTS sorting_1']/a)[1]";
    private static final String XPATH_NO_OF_ALERTS_BY_INDEX = "(//td[@class='NO_OF_ALERTS sorting_1']/a)[%d]";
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
            waits.waitForProcessingToFinish(processingTable);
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
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(changeOrResetViewDropdown);
        waits.waitForElementToBeClickableAndClick(resetResultViewButton);
    }

    public void applyCriteriaToTransactionWorklist(TransactionWorklist allTransactions, List<Map<String, String>> mapList) {
        resetResultView();
        WebElement sectionToExpand = driver.findElement(By.xpath(XPATH_SECTION_TO_EXPAND));
        boolean isCollapsed = sectionToExpand.getAttribute("class").contains("collapsed");
        if (isCollapsed) {
            sectionToExpand.click();
        }
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                System.out.println("Field: " + field + ", Value: " + value);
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
                        waits.waitForElementVisibility(dateFrom);
                        if (dateFrom != null && allTransactions.getDateFrom() != null) {
                            dateFrom.clear();
                            dateFrom.sendKeys(allTransactions.getDateFrom());
                        } else {
                            logger.error("'Date From' WebElement or Value is null.");
                        }
                        break;
                    default:
                        logger.info("\"" + field + "\"" + " - SUCH CRITERIA IS NOT IMPLEMENTED");
                        break;
                }
            } else {
                logger.error("Value is null.");
                return;
            }
        }
    }

    public void applyFiltersToTransactionWorklist(List<Map<String, String>> mapList) {
        resetResultView();
        Utils utils = new Utils();
        WebElement sectionToExpand = driver.findElement(By.xpath(XPATH_SECTION_TO_EXPAND));
        boolean isCollapsed = sectionToExpand.getAttribute("class").contains("collapsed");

        if (isCollapsed) {
            sectionToExpand.click();
        }

        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                switch (field) {
                    case "Message Id":
                        WebDriverWait wait = new WebDriverWait(driver, 20);
                        try {
                            WebElement messageIdInput = wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(XPATH_MESSAGE_ID_FILTER)));
                            wait.until(ExpectedConditions.elementToBeClickable(messageIdInput));

                            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", messageIdInput);

                            if (value.equals("remembered")) {
                                ((JavascriptExecutor) driver).executeScript("arguments[0].value=arguments[1];",
                                        messageIdInput, scenarioDataContainer.getValue("messageId"));
                            } else {
                                ((JavascriptExecutor) driver).executeScript("arguments[0].value=arguments[1];", messageIdInput, value);
                            }

                            messageIdInput.sendKeys(Keys.ENTER);
                        } catch (ElementNotInteractableException e) {
                            System.out.println("Element not interactable: " + e.getMessage());
                        } catch (StaleElementReferenceException e) {
                            System.out.println("Encountered StaleElementReferenceException, retrying...");
                        }
                        break;
                    default:
                        utils.filterResultsByColumnAndValue(field, value);
                        break;
                }
            }
        }
    }

    public void clickColumnIfNotSelectedOnPlusMinusDropdown(String column) {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            Thread.sleep(2000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }

    public void clickColumnOnPlusMinusDropdown(String column) {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String checkboxPath = String.format(XPATH_COLUMN_CHECKBOX_TEMPLATE, column);
        WebElement columnCheckbox = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(checkboxPath)));
        JavascriptExecutor js = (JavascriptExecutor) driver;
        try {
            js.executeScript("arguments[0].scrollIntoView();", columnCheckbox);
            Thread.sleep(500); // small pause
            js.executeScript("arguments[0].click();", columnCheckbox);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }

    public boolean isColumnVisible(String column) {
        String columnPath = String.format(XPATH_COLUMN_LABEL_TEMPLATE, column);
        return utils.isElementPresent(By.xpath(columnPath));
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
        clickColumnIfNotSelectedOnPlusMinusDropdown(column);
        clickColumnOnPlusMinusDropdown(column);
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String labelPath = String.format(XPATH_COLUMN_LABEL_TEMPLATE, column);
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(labelPath)));
        if (utils.isElementPresent(processingField)) {
            wait.until(ExpectedConditions.invisibilityOf(processingField));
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
                System.out.println("DEBUG: Attempt " + attempt + " - Finding message ID field...");

                WebElement messageIdField = null;
                String usedXPath = "UNKNOWN";

                // Try filter in All Transactions table first
                try {
                    System.out.println("DEBUG: Attempting to find Message ID filter in All Transactions table");
                    messageIdField = driver.findElement(By.xpath("//input[@id='SNB_WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_WLM_SelectedTransactions_MessageID_filterCell_0']"));
                    usedXPath = "XPATH_MESSAGE_ID_FILTER_ALL_TRANSACTIONS (table filter)";
                    System.out.println("DEBUG: Successfully found Message ID filter in All Transactions table");
                } catch (NoSuchElementException e) {
                    System.out.println("DEBUG: All Transactions table filter not found, trying Active Transactions filter");

                    // Try filter in Active Transactions table
                    try {
                        messageIdField = driver.findElement(By.xpath(XPATH_MESSAGE_ID_FILTER));
                        usedXPath = "XPATH_MESSAGE_ID_FILTER (table filter)";
                        System.out.println("DEBUG: Successfully found Message ID filter in Active Transactions table");
                    } catch (NoSuchElementException ex2) {
                        System.out.println("DEBUG: Active Transactions filter not found, trying parameter field");

                        // Try parameter field (primary)
                        try {
                            messageIdField = driver.findElement(By.xpath("//input[contains(@title,'Message Id') or contains(@title,'Message ID')]"));
                            usedXPath = "XPATH_MESSAGE_ID_INPUT (parameter field)";
                            System.out.println("DEBUG: Successfully found message ID parameter field using primary XPath");
                        } catch (NoSuchElementException ex3) {
                            // Try parameter field (alternative)
                            System.out.println("DEBUG: Primary parameter field not found, trying alternative XPath");
                            messageIdField = driver.findElement(By.xpath("//input[@id='SNB_WLM_AlertsSearch__WLM_AlertsSearch_MessageID']"));
                            usedXPath = "XPATH_MESSAGE_ID_ALERT_SEARCH (alternative parameter field)";
                            System.out.println("DEBUG: Successfully found message ID field using alternative XPath");
                        }
                    }
                }

                System.out.println("DEBUG: Using XPath: " + usedXPath);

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
                System.out.println("DEBUG: Attempt " + attempt + " - Finding message ID field...");

                WebElement messageIdField = null;
                String usedXPath = "UNKNOWN";

                // Try filter in All Transactions table first
                try {
                    System.out.println("DEBUG: Attempting to find Message ID filter in All Transactions table");
                    messageIdField = driver.findElement(By.xpath("//input[@id='SNB_WLM_TransactionWorklist_SelectedTransactions_interactiveListTable_WLM_SelectedTransactions_MessageID_filterCell_0']"));
                    usedXPath = "XPATH_MESSAGE_ID_FILTER_ALL_TRANSACTIONS (table filter)";
                    System.out.println("DEBUG: Successfully found Message ID filter in All Transactions table");
                } catch (NoSuchElementException e) {
                    System.out.println("DEBUG: All Transactions table filter not found, trying Active Transactions filter");

                    // Try filter in Active Transactions table
                    try {
                        messageIdField = driver.findElement(By.xpath(XPATH_MESSAGE_ID_FILTER));
                        usedXPath = "XPATH_MESSAGE_ID_FILTER (table filter)";
                        System.out.println("DEBUG: Successfully found Message ID filter in Active Transactions table");
                    } catch (NoSuchElementException ex2) {
                        System.out.println("DEBUG: Active Transactions filter not found, trying parameter field");

                        // Try parameter field (primary)
                        try {
                            messageIdField = driver.findElement(By.xpath("//input[contains(@title,'Message Id') or contains(@title,'Message ID')]"));
                            usedXPath = "XPATH_MESSAGE_ID_INPUT (parameter field)";
                            System.out.println("DEBUG: Successfully found message ID parameter field using primary XPath");
                        } catch (NoSuchElementException ex3) {
                            // Try parameter field (alternative)
                            System.out.println("DEBUG: Primary parameter field not found, trying alternative XPath");
                            messageIdField = driver.findElement(By.xpath("//input[@id='SNB_WLM_AlertsSearch__WLM_AlertsSearch_MessageID']"));
                            usedXPath = "XPATH_MESSAGE_ID_ALERT_SEARCH (alternative parameter field)";
                            System.out.println("DEBUG: Successfully found message ID field using alternative XPath");
                        }
                    }
                }

                System.out.println("DEBUG: Using XPath: " + usedXPath);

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


    public void openTransactionNew() {
        By linkBy = By.xpath(XPATH_TRANSACTION_LINK);

        // Wait for overlays before searching for and clicking link
        waits.waitForProcessingToFinish(processingTable);

        boolean clicked = false;
        int attempt = 0;
        while (!clicked && attempt < 5) {
            attempt++;
            try {
                WebElement link = driver.findElement(linkBy);

                // Scroll into view
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", link);

                // Wait for overlays again (in case they reappear after scroll or sort)
                waits.waitForProcessingToFinish(processingTable);

                waits.waitForElementToBeClickable(link);
                link.click();
                clicked = true;
            } catch (StaleElementReferenceException e) {
                // retry
            } catch (ElementClickInterceptedException e) {
                waits.waitForProcessingToFinish(processingTable);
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
