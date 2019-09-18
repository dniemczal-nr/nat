package com.netreveal.pages.menuItems.CommandAndControl;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class ReportBuilderPage extends CommonNetRevealPage<ReportBuilderPage> {
    public static ReportBuilderPage initReportBuilderPage() {
        return new ReportBuilderPage().get();
    }

    @FindBy(id = "sys_cc_current_report_section__CHANNEL_ID")
    private WebElement channelDropdown;

    @FindBy(id = "sys_cc_current_report_section__DATASOURCE_ID")
    private WebElement dataSourceDropdown;

    @FindBy(id = "sys_cc_current_report_section__CATEGORY_ID")
    private WebElement categoryDropdown;

    public boolean areReportOptionsAvailable(List<Map<String, String>> data) throws Exception {
        waits.waitForElementVisibility(channelDropdown);
        waits.waitForElementVisibility(dataSourceDropdown);
        waits.waitForElementVisibility(categoryDropdown);
        boolean optionsAreAvailable = true;
        String optionNotAvailabeMessage = "The following options are not available:\n";
        for (Map<String, String> item : data) {
            utils.selectElementByVisibleText(channelDropdown, item.get("Channel"));
            utils.selectElementByVisibleText(dataSourceDropdown, item.get("DataSource"));
            if (!utils.isOptionVisibleOnDropdown(categoryDropdown, item.get("Category"))) {
                optionsAreAvailable = false;
                optionNotAvailabeMessage += item.get("Category") + "\n";
            }
        }
        if (optionsAreAvailable == false) {
            throw new Exception(optionNotAvailabeMessage);
        }
        return optionsAreAvailable;
    }
}
