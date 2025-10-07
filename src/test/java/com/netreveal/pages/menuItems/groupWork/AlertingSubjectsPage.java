package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AlertingSubjectsPage extends CommonNetRevealPage<AlertingSubjectsPage> {

    public static AlertingSubjectsPage initAlertingSubjectsPage() {
        return new AlertingSubjectsPage().get();
    }

    @FindBy(xpath = "//a[contains(@title, 'Select to hide or show columns')]")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement processingField;

    public boolean isColumnVisible(String column) {
        String columnPath = "//th[normalize-space(.)='" + column + "'] | //th/div[normalize-space(.)='" + column + "']";
        return utils.isElementPresent(By.xpath(columnPath));
    }

    public void selectColumnToBeVisibleScrollToView(String column) throws InterruptedException {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        waits.waitForSeconds("1");
        String checkboxPath = "//a[.//span[normalize-space(.)=\"" + column + "\"]]";
        WebElement columnOption = driver.findElement(By.xpath(checkboxPath));
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].scrollIntoView({block:'center'});", columnOption);
        WebElement checkbox = driver.findElement(By.xpath(checkboxPath));
        waits.waitForElementVisibility(checkbox);
        if (!checkbox.isSelected()) {
            checkbox.click();
        }
        if (utils.isElementPresent(processingField)) {
            waits.waitForElementInvisibility(processingField, 5);
        }
    }

}
