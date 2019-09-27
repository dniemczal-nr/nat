package com.netreveal.pages.menuItems.Cdd;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SharedListsManagementPage extends CommonNetRevealPage<SharedListsManagementPage> {
    public static SharedListsManagementPage initSharedListsManagementPage() {
        return new SharedListsManagementPage().get();
    }

    @FindBy(xpath = "//tr[td[text()=\"En production pour le moment\"]]//a")
    private WebElement productionConfiguration;

    public void openConfigurationDetails(String id) {
        driver.findElement(By.xpath("//a[text()=\"" + id + "\"]")).click();
    }

    public void openNewestConfigurationDetails() {
        productionConfiguration.click();
    }
}