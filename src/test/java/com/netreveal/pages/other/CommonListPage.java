package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CommonListPage extends CommonNetRevealPage<CommonListPage> {
    public static CommonListPage initCommonListPage() {
        return new CommonListPage().get();
    }

    @FindBy(xpath = "//span[contains(@id, 'Import')]")
    private WebElement importList;

    public void clickImportList() {
        waits.waitForElementToBeClickableAndClick(importList);
    }
}
