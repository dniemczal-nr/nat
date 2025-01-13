package com.netreveal.pages.menuItems.commandAndControl;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

public class ReportBuilderPage extends CommonNetRevealPage<ReportBuilderPage> {
    public static ReportBuilderPage initReportBuilderPage() {
        return new ReportBuilderPage().get();
    }

    public boolean isColumnPopulated(String columnName) {
        String xpath = String.format("//th[contains(@class, 'cell_field')]//a[contains(text(), '%s')]", columnName);
        try {
            waits.waitForElementVisibility(By.xpath(xpath));
        } catch (Exception e) {
            return false;
        }
        return utils.isElementPresent(By.xpath(xpath));
    }

    public void clickViewTab(String tabName) {
        switch (tabName.toLowerCase()) {
            case "chart view":
                tabName = "Chart View";
                break;
            case "summary view":
                tabName = "Summary View";
                break;
            case "detailed view":
                tabName = "Detailed View";
                break;
            default:
                logger.info("No such table name");
                break;
        }
        String xpath = String.format("//a[contains(@id, 'view_sectiontab')][contains(text(), '%s')]", tabName);
        waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
    }
}
