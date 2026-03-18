package com.netreveal.pages.menuItems.watchlistManager.MatchExclusion;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.WebElement;

public class MatchExclusionPage extends CommonNetRevealPage<MatchExclusionPage> {

    private static final String XPATH_DATE_FROM_FIELD = "//input[@id='SYSWLMAP_RME_FilterSection__SYSWLMAPP_RMEFilter_TimePeriod__FROM']";
    private static final String XPATH_DATE_TO_FIELD = "//input[@id='SYSWLMAP_RME_FilterSection__SYSWLMAPP_RMEFilter_TimePeriod__TO']";
    private static final String XPATH_EXCLUSION_TEXT_FIELD = "//input[@id='SYSWLMAP_RME_FilterSection__SYSWLMAP_RMEFilter_ExclusionText']";
    private static final String XPATH_SUBMIT_BUTTON = "//a[@id='Submit_SYSWLMAP_RME_FilterSection_right_bottom' or contains(@data-cspid, 'Submit_SYSWLMAP_RME_FilterSection')]";
    private static final String XPATH_CLEAR_BUTTON = "//a[@id='clear' or contains(@data-cspid, 'clear_SYSWLMAP_RME_FilterSection')]";

    private static final String XPATH_DC_DATA_TABLE = "//table[@id='dcDataTable']";
    private static final String XPATH_DC_TABLE_ROWS = "//table[@id='dcDataTable']//tbody//tr[@class='dc-table-row']";
    private static final String XPATH_FIRST_ALERT_LINK = "//table[@id='dcDataTable']//tbody//tr[@class='dc-table-row']//td[@class='dc-table-column _1']//a[@class='column-click-handler'][1]";
    private static final String XPATH_ALERT_LINK_BY_INDEX = "(//table[@id='dcDataTable']//tbody//tr[@class='dc-table-row']//td[@class='dc-table-column _1']//a[@class='column-click-handler'])[%d]";
    private static final String XPATH_DATA_COUNT_DISPLAY = "//div[@id='dcDataCount']";

    public static MatchExclusionPage initMatchExclusionPage() {
        return new MatchExclusionPage().get();
    }

    public void setDateFrom(String date) {
        WebElement dateFromField = driver.findElement(By.xpath(XPATH_DATE_FROM_FIELD));
        waits.waitForElementVisibility(dateFromField);
        dateFromField.clear();
        dateFromField.sendKeys(date);
    }

    public void setDateTo(String date) {
        WebElement dateToField = driver.findElement(By.xpath(XPATH_DATE_TO_FIELD));
        waits.waitForElementVisibility(dateToField);
        dateToField.clear();
        dateToField.sendKeys(date);
    }

    public void setExclusionText(String text) {
        WebElement exclusionTextField = driver.findElement(By.xpath(XPATH_EXCLUSION_TEXT_FIELD));
        waits.waitForElementVisibility(exclusionTextField);
        exclusionTextField.clear();
        exclusionTextField.sendKeys(text);
    }

    public void clickSubmit() {
        waits.waitForElementToBeClickableAndClick(By.xpath(XPATH_SUBMIT_BUTTON));
        waits.waitForProcessingToFinish(processingTable);
    }

    public void clickClear() {
        waits.waitForElementToBeClickableAndClick(By.xpath(XPATH_CLEAR_BUTTON));
    }

    public int getNumberOfRecords() {
        try {
            WebElement dataCountDisplay = driver.findElement(By.xpath(XPATH_DATA_COUNT_DISPLAY));
            waits.waitForElementVisibility(dataCountDisplay);
            String text = dataCountDisplay.getText();
            String[] parts = text.split(" ");
            for (int i = 0; i < parts.length - 1; i++) {
                if (parts[i].equals("All")) {
                    return Integer.parseInt(parts[i + 1]);
                }
            }
        } catch (Exception e) {
            return -1;
        }
        return -1;
    }

    public boolean isDataTableVisible() {
        try {
            WebElement dcDataTable = driver.findElement(By.xpath(XPATH_DC_DATA_TABLE));
            return dcDataTable.isDisplayed();
        } catch (NoSuchElementException e) {
            return false;
        }
    }

    public int getNumberOfRows() {
        try {
            return driver.findElements(By.xpath(XPATH_DC_TABLE_ROWS)).size();
        } catch (Exception e) {
            return 0;
        }
    }

    public void openFirstAlert() {
        waitForDataTableRowsToLoad();
        openAlertByIndex(1);
    }

    private void waitForDataTableRowsToLoad() {
        long startTime = System.currentTimeMillis();
        long maxWaitTime = 10000;
        int previousRowCount = 0;
        int stableCount = 0;

        while (System.currentTimeMillis() - startTime < maxWaitTime) {
            try {
                int currentRowCount = getNumberOfRows();

                if (currentRowCount > 0) {
                    if (currentRowCount == previousRowCount) {
                        stableCount++;
                        if (stableCount >= 2) {
                            return;
                        }
                    } else {
                        stableCount = 0;
                        previousRowCount = currentRowCount;
                    }
                }

                Thread.sleep(100);
            } catch (InterruptedException e) {
                throw new RuntimeException("Interrupted while waiting for data table rows", e);
            }
        }

        throw new RuntimeException("Data table rows did not load within " + maxWaitTime + "ms");
    }

    public void openAlertByIndex(int index) {
        int attempts = 0;
        int maxAttempts = 3;
        long baseWaitTime = 100;

        while (attempts < maxAttempts) {
            try {
                String xpath;
                if (index == 1) {
                    xpath = "//table[@id='dcDataTable']//tbody//tr[@class='dc-table-row'][1]//td[@class='dc-table-column _1']//a[@class='column-click-handler']";
                } else {
                    xpath = String.format("//table[@id='dcDataTable']//tbody//tr[@class='dc-table-row'][%d]//td[@class='dc-table-column _1']//a[@class='column-click-handler']", index);
                }

                waits.waitForElementVisibility(By.xpath(xpath), 1);
                waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
                return;
            } catch (StaleElementReferenceException e) {
                attempts++;
                if (attempts < maxAttempts) {
                    long waitTime = baseWaitTime * (long) Math.pow(2, attempts - 1);
                    try {
                        Thread.sleep(waitTime);
                    } catch (InterruptedException ie) {
                        throw new RuntimeException("Interrupted while retrying alert click", ie);
                    }
                }
            } catch (org.openqa.selenium.TimeoutException e) {
                attempts++;
                if (attempts >= maxAttempts) {
                    throw new RuntimeException("Timeout waiting for alert element at index " + index, e);
                }
            } catch (NoSuchElementException e) {
                throw new RuntimeException("Unable to find alert at index " + index, e);
            }
        }

        throw new RuntimeException("Unable to click alert at index " + index + " after " + maxAttempts + " attempts");
    }

    public String getAlertIdByRowIndex(int rowIndex) {
        try {
            String xpath = String.format("(//table[@id='dcDataTable']//tbody//tr[@class='dc-table-row']//td[@class='dc-table-column _1']/a)[%d]", rowIndex);
            WebElement alertElement = driver.findElement(By.xpath(xpath));
            return alertElement.getText();
        } catch (Exception e) {
            return null;
        }
    }

    public String getCellValue(int rowIndex, int columnIndex) {
        try {
            String xpath = String.format("(//table[@id='dcDataTable']//tbody//tr[@class='dc-table-row'])[%d]//td[@class='dc-table-column _%d']", rowIndex, columnIndex);
            WebElement cell = driver.findElement(By.xpath(xpath));
            return cell.getText();
        } catch (Exception e) {
            return null;
        }
    }

    public String getAlertDate(int rowIndex) {
        return getCellValue(rowIndex, 0);
    }

    public String getRuleName(int rowIndex) {
        return getCellValue(rowIndex, 2);
    }

    public String getDataSource(int rowIndex) {
        return getCellValue(rowIndex, 4);
    }

    public boolean isAlertIdPresent(String alertId) {
        try {
            String xpath = "//table[@id='dcDataTable']//tbody//tr[@class='dc-table-row']//td[@class='dc-table-column _1']//a[contains(text(), '" + alertId + "')]";
            WebElement alertElement = driver.findElement(By.xpath(xpath));
            return alertElement != null;
        } catch (Exception e) {
            return false;
        }
    }

    public void clickAlertById(String alertId) {
        String xpath = "//table[@id='dcDataTable']//tbody//tr[@class='dc-table-row']//td[@class='dc-table-column _1']//a[contains(text(), '" + alertId + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
    }

    public void filterByDateRangeAndExclusionText(String dateFrom, String dateTo, String exclusionText) {
        setDateFrom(dateFrom);
        setDateTo(dateTo);
        setExclusionText(exclusionText);
        clickSubmit();
    }

    public void filterByExclusionText(String exclusionText) {
        setExclusionText(exclusionText);
        clickSubmit();
    }

    public void resetFilters() {
        clickClear();
        waits.waitForProcessingToFinish(processingTable);
    }

    public void waitForResultsToLoad() {
        waitForDataTableRowsToLoad();
    }
}
