package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AllEFilesPage extends CommonNetRevealPage<AllEFilesPage> {

    public static AllEFilesPage initAllEFilesPage() {
        return new AllEFilesPage().get();
    }

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(xpath = "//td[contains(@class,'EFileKey')]/a")
    private WebElement efileIdAllEFiles;

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void searchDisclosureWithTextFieldAndValue(String fieldName, String searchText) {
        String xpath = "//span[label[text()='" + fieldName + "']]/following-sibling::span/input";
        driver.findElement(By.xpath(xpath)).clear();
        driver.findElement(By.xpath(xpath)).sendKeys(searchText);
    }

    public void clickFirstEFileIdFromAllEFilesTable() {
        waits.waitForElementToBeClickableAndClick(efileIdAllEFiles);
    }
}
