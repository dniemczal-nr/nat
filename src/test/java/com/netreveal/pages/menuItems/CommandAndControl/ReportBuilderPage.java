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

    @FindBy(id = "sys_cc_current_report_section__DIMENSION_ID")
    private WebElement dimensionDropdown;

    @FindBy(id = "sys_cc_current_report_section__SERIES_ID")
    private WebElement seriesDropdown;

    @FindBy(id = "sys_cc_current_report_section__METRIC_ID")
    private WebElement metricDropdown;

    /**
     * @param data
     * @return
     */
    public boolean areReportOptionsAvailable(List<Map<String, String>> data) throws Exception {
        //todo: lw0: refactor //tests 122 126
        waits.waitForElementVisibility(channelDropdown);
        waits.waitForElementVisibility(dataSourceDropdown);
        waits.waitForElementVisibility(categoryDropdown);
        waits.waitForElementVisibility(dimensionDropdown);
        waits.waitForElementVisibility(seriesDropdown);
        boolean optionsAreAvailable = true;
        String missingCategories = "Missing Categories:\n";
        String missingDimensions = "Missing Dimensions:\n";
        String missingMetrics = "Missing Metrics:\n";
        String missingSeries = "Missing Series:\n";
        for (Map<String, String> item : data) {
            utils.selectElementByVisibleText(channelDropdown, item.get("Channel"));
            utils.selectElementByVisibleText(dataSourceDropdown, item.get("DataSource"));
            if (!item.get("Category").isEmpty()) {
                if (!utils.isOptionVisibleOnDropdown(categoryDropdown, item.get("Category"))) {
                    optionsAreAvailable = false;
                    missingCategories += item.get("Channel") + " | "
                            + item.get("DataSource") + " | "
                            + item.get("Category") + "\n";
                }
            }
            if (!item.get("Dimension").isEmpty()) {
                if (!utils.isOptionVisibleOnDropdown(dimensionDropdown, item.get("Dimension"))) {
                    optionsAreAvailable = false;
                    missingDimensions += item.get("Channel") + " | "
                            + item.get("DataSource") + " | "
                            + item.get("Dimension") + "\n";
                }
            }
            if (!item.get("Metric").isEmpty()) {
                if (!utils.isOptionVisibleOnDropdown(metricDropdown, item.get("Metric"))) {
                    optionsAreAvailable = false;
                    missingMetrics += item.get("Channel") + " | "
                            + item.get("DataSource") + " | "
                            + item.get("Metric") + "\n";
                }
            }
            if (!item.get("Series").isEmpty()) {
                if (!utils.isOptionVisibleOnDropdown(seriesDropdown, item.get("Series"))) {
                    optionsAreAvailable = false;
                    missingSeries += item.get("Channel") + " | "
                            + item.get("DataSource") + " | "
                            + item.get("Series") + "\n";
                }
            }
        }
        if (optionsAreAvailable == false) {
            throw new Exception("The following options are not available or have different names:\n"
                    + missingCategories
                    + missingDimensions
                    + missingMetrics
                    + missingSeries);
        }
        return optionsAreAvailable;
    }
}
