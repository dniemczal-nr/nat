package com.netreveal.pages.menuItems.watchlistManager.administration;

import com.netreveal.pages.CommonNetRevealPage;
import org.junit.Assert;
import org.openqa.selenium.By;

public class DataSourceChecksPage extends CommonNetRevealPage<DataSourceChecksPage> {
    public static DataSourceChecksPage initDataSourceChecks() {
        return new DataSourceChecksPage().get();
    }

    public void selectDataSource(String dataSource) {
        String xpath = String.format("//span[contains(text(), '%s')]//ancestor::a[contains(@id,'DataSources')]",
                dataSource);
        switch (dataSource.toLowerCase()) {
            case "generictransaction":
                dataSource = "GenericTransaction";
                waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
                break;
            case "swift":
                dataSource = "SWIFT";
                waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
                break;
            case "subject":
                dataSource = "Subject";
                waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
                break;
            default:
                Assert.fail("No such data source");
        }
    }

    public boolean isDataSourceCheckVisibleAndSwitchedOn(String dataSource) {
        String xpath = String.format("//span[contains(text(), 'On')]//ancestor::td//a[contains(text(), '%s')]",
                dataSource);
        return utils.isElementPresent(By.xpath(xpath));
    }
}
