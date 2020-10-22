package com.netreveal.pages.menuItems.commandAndControl;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ReportBuilder;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class ReportBuilderPage extends CommonNetRevealPage<ReportBuilderPage> {
    public static ReportBuilderPage initReportBuilderPage() {
        return new ReportBuilderPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'plot_button')]")
    private WebElement plotButton;

    @FindBy(xpath = "//span[contains(@id,'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@name,'SEARCH_REPORT_NAME')]")
    private WebElement nameField;

    @FindBy(xpath = "//select[contains(@name,'CHANNEL_ID')]")
    private WebElement channelDropdown;

    @FindBy(xpath = "//select[contains(@name,'DATASOURCE_ID')]")
    private WebElement dataSourceDropdown;

    @FindBy(xpath = "//select[contains(@name,'CATEGORY_ID')]")
    private WebElement categoryDropdown;

    @FindBy(xpath = "//select[contains(@name,'DIMENSION_ID')]")
    private WebElement dimensionXAxisDropdown;

    @FindBy(xpath = "//select[contains(@name,'METRIC_ID')]")
    private WebElement metricYAxisDropdown;

    @FindBy(xpath = "//select[contains(@name,'SERIES_ID')]")
    private WebElement seriesGroupedByDropdown;

    @FindBy(xpath = "//input[contains(@name,'TIME_WINDOW_REL_NUMBER')]")
    private WebElement relativeTimeWindowValueField;

    @FindBy(xpath = "//select[contains(@name,'TIME_WINDOW_REL_PERIOD')]")
    private WebElement relativeTimeWindowUnitDropdown;

    @FindBy(xpath = "//input[contains(@name,'TIME_WINDOW_ABS_FROM')]")
    private WebElement absoluteTimeWindowFromField;

    @FindBy(xpath = "//input[contains(@name,'TIME_WINDOW_ABS_TO')]")
    private WebElement absoluteTimeWindowToField;

    @FindBy(xpath = "//select[contains(@name,'GRAPH_TYPE')]")
    private WebElement graphTypeDropdown1;

    @FindBy(xpath = "//select[contains(@name,'GRAPH_TYPE')]")
    private WebElement graphTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,'CREATED_BY')]")
    private WebElement createdByDropdown;

    @FindBy(xpath = "//div[contains(@class,'chartTitle')]")
    private WebElement reportGraph;

    @FindBy(xpath = "//span[contains(text(),'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "(//tr[contains(@id,'saved_reports_sectionrow')]/td/a)[1]")
    private WebElement firstSavedReport;

    @FindBy(xpath = "//input[contains(@id,'new_report_name_field')]")
    private WebElement newReportNameField;

    @FindBy(xpath = "//span[contains(text(),'Save As New')]")
    private WebElement saveReportAsNewButton;

    public void fillAllReportBuilderFields(ReportBuilder reportBuilder, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Name":
                        waits.waitForElementVisibility(nameField);
                        relativeTimeWindowValueField.clear();
                        nameField.sendKeys(reportBuilder.getName());
                        break;
                    case "Channel":
                        waits.waitForElementVisibility(channelDropdown);
                        utils.selectElementByVisibleText(channelDropdown, reportBuilder.getChannel());
                        break;
                    case "Data Source":
                        waits.waitForElementVisibility(dataSourceDropdown);
                        utils.selectElementByVisibleText(dataSourceDropdown, reportBuilder.getDataSource());
                        break;
                    case "Category":
                        waits.waitForElementVisibility(categoryDropdown);
                        utils.selectElementByVisibleText(categoryDropdown, reportBuilder.getCategory());
                        break;
                    case "Dimension (X-axis)":
                        waits.waitForElementVisibility(dimensionXAxisDropdown);
                        utils.selectElementByVisibleText(dimensionXAxisDropdown, reportBuilder.getDimensionXAxis());
                        break;
                    case "Metric (Y-axis)":
                        waits.waitForElementVisibility(metricYAxisDropdown);
                        utils.selectElementByVisibleText(metricYAxisDropdown, reportBuilder.getMetricYAxis());
                        break;
                    case "Series (Grouped By)":
                        waits.waitForElementVisibility(seriesGroupedByDropdown);
                        utils.selectElementByVisibleText(seriesGroupedByDropdown, reportBuilder.getSeriesGroupedBy());
                        break;
                    case "Relative Time Window Value":
                        waits.waitForElementVisibility(relativeTimeWindowValueField);
                        relativeTimeWindowValueField.clear();
                        relativeTimeWindowValueField.sendKeys(reportBuilder.getRelativeTimeWindowValue());
                        break;
                    case "Relative Time Window Unit":
                        waits.waitForElementVisibility(relativeTimeWindowUnitDropdown);
                        utils.selectElementByVisibleText(relativeTimeWindowUnitDropdown,
                                reportBuilder.getRelativeTimeWindowUnit());
                        break;
                    case "Absolute Time Window From":
                        waits.waitForElementVisibility(absoluteTimeWindowFromField);
                        absoluteTimeWindowFromField.clear();
                        absoluteTimeWindowFromField.sendKeys(reportBuilder.getAbsoluteTimeWindowFrom());
                        break;
                    case "Absolute Time Window To":
                        waits.waitForElementVisibility(absoluteTimeWindowToField);
                        absoluteTimeWindowToField.clear();
                        absoluteTimeWindowToField.sendKeys(reportBuilder.getAbsoluteTimeWindowTo());
                        break;
                    case "Graph Type":
                        waits.waitForElementVisibility(graphTypeDropdown);
                        utils.selectElementByVisibleText(graphTypeDropdown, reportBuilder.getGraphType());
                        break;
                    case "Created By":
                        waits.waitForElementVisibility(createdByDropdown);
                        utils.selectElementByVisibleText(createdByDropdown, reportBuilder.getCreatedBy());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void clickPlot() {
        waits.waitForElementToBeClickableAndClick(plotButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isGraphPresent() {
        return utils.isElementPresent(reportGraph);
    }

    public void navigateToTab(String tabName) {
        String path = "//a[contains(@id,'report')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public boolean isSavedReportSectionEmpty() {
        return utils.isElementPresent(noRowsFoundLabel);
    }

    public void clickFirstSavedReport() {
        waits.waitForElementToBeClickableAndClick(firstSavedReport);
    }

    public void saveReportAsNew() {
        waits.waitForElementVisibility(newReportNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        newReportNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(saveReportAsNewButton);
    }
}
