package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

public class MyTasksDailyViewPage extends CommonNetRevealPage<MyTasksDailyViewPage> {
    public static MyTasksDailyViewPage initMyTasksDailyViewPage() {
        return new MyTasksDailyViewPage().get();
    }

    public void openFirstTaskWithDescription(String description) {
        By xpath = By.xpath("(//td[contains(@class, 'urlLink')][//text() = '" + description + "']/a)[1]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }
}
