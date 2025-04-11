package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.List;
import java.util.Map;

public class TransactionWorklistPage extends CommonNetRevealPage<TransactionWorklistPage> {

    public static TransactionWorklistPage initTransactionWorklistPage() {
        return new TransactionWorklistPage().get();
    }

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




    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
            waits.waitForProcessingToFinish(processingTable);
        }
    }

    public void resetResultView() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(changeOrResetViewDropdown);
        waits.waitForElementToBeClickableAndClick(resetResultViewButton);
    }

    public void applyFiltersToTransactionWorklist(List<Map<String, String>> mapList) {
        /* resetResultView(); */
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                switch (field) {
                    case "Message Id":
                        if (value.equals("remembered")) {
                            messageIdInput.sendKeys(scenarioDataContainer.getValue("messageId"));
                            messageIdInput.sendKeys(Keys.ENTER);
                        } else {
                            messageIdInput.sendKeys(value);
                            messageIdInput.sendKeys(Keys.ENTER);
                        }
                        break;

                    default:
                        logger.info("\"" + field + "\"" + " - SUCH FILTER IS NOT IMPLEMENTED");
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
        String checkboxPath = "//span[text()='" + column + "']/preceding-sibling::input";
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
        String columnPath = "//div[text()=\"" + column + "\"]";
        return utils.isElementPresent(By.xpath(columnPath));
    }

    public void selectColumnToBeInvisible(String column) {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String checkboxPath = "//span[text()=\"" + column + "\"]/preceding-sibling::input";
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
        String labelPath = "//div[text()=\"" + column + "\"]";
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(labelPath)));
        if (utils.isElementPresent(processingField)) {
            wait.until(ExpectedConditions.invisibilityOf(processingField));
        }
    }

}
