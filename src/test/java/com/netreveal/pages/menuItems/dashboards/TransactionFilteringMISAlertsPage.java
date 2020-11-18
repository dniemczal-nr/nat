package com.netreveal.pages.menuItems.dashboards;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

public class TransactionFilteringMISAlertsPage extends CommonNetRevealPage<TransactionFilteringMISAlertsPage> {
    public static TransactionFilteringMISAlertsPage initTransactionFilteringMISAlertsPage() {
        return new TransactionFilteringMISAlertsPage().get();
    }

    public boolean isColumnPresent(String columnName) {
        By loader = By.xpath("//div[@class = 'loader']");
        By xpath = By.xpath("//div[@class = 'DataTables_sort_wrapper'][text() = '" + columnName + "']");
        By headerRow = By.xpath("//tr[@class = 'header']");

        waits.waitForElementInvisibility(loader);
        waits.waitForElementVisibility(headerRow);
        utils.moveToElement(driver.findElement(headerRow));

        return utils.isElementPresent(xpath);
    }
}
