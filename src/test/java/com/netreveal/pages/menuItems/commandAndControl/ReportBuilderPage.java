package com.netreveal.pages.menuItems.commandAndControl;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.pages.ReportBuilder;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class ReportBuilderPage extends CommonNetRevealPage<ReportBuilderPage> {
    @FindBy(xpath = "//select[contains(@id, 'CATEGORY')]")
    private WebElement categoryDropdown;
    @FindBy(xpath = "//select[contains(@id, 'CHANNEL')]")
    private WebElement channelDropdown;
    @FindBy(xpath = "//select[contains(@id, 'DATASOURCE')]")
    private WebElement dataSourceDropdown;
    @FindBy(xpath = "//table[contains(@id, 'detailed')]/tbody/tr[contains(@id, 'Header')]")
    private WebElement detailedViewTableHeader;
    @FindBy(xpath = "//select[contains(@id, 'GRAPH')]")
    private WebElement graphType;
    @FindBy(xpath = "//a[text()='Next']")
    private WebElement nextLink;
    @FindBy(xpath = "//table[contains(@id, 'saved_reports')]")
    private WebElement savedReportsTable;
    @FindBy(xpath = "//span[text()='Search']")
    private WebElement searchButton;
    @FindBy(xpath = "//form[contains(@name, 'sectionForm')]")
    private WebElement sectionForm;
    @FindBy(xpath = "//select[contains(@id, 'SERIES')]")
    private WebElement seriesDropdown;
    @FindBy(xpath = "//select[contains(@id, 'DIMENSION')]")
    private WebElement xAxisDropdown;
    @FindBy(xpath = "//select[contains(@id, 'METRIC')]")
    private WebElement yAxisDropdown;

    public static ReportBuilderPage initReportBuilderPage() {
        return new ReportBuilderPage().get();
    }

    public void fillCurrentReportForm(ReportBuilder reportBuilder) {
        waits.waitForElementVisibility(sectionForm);
        utils.selectElementByVisibleText(channelDropdown, reportBuilder.getChannel());
        utils.selectElementByVisibleText(dataSourceDropdown, reportBuilder.getDataSource());
        utils.selectElementByVisibleText(xAxisDropdown, reportBuilder.getXAxis());
        utils.selectElementByVisibleText(yAxisDropdown, reportBuilder.getYAxis());
        utils.selectElementByVisibleText(seriesDropdown, reportBuilder.getSeries());
        utils.selectElementByVisibleText(graphType, reportBuilder.getGraphType());
    }

    public void fillSavedReportsForm(ReportBuilder reportBuilder) {
        waits.waitForElementVisibility(sectionForm);
        utils.selectElementByVisibleText(channelDropdown, reportBuilder.getChannel());
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public List<String> getCategoryOptions() {
        waits.waitForElementVisibility(categoryDropdown);
        return utils.getDropdownOptionsAsStrings(categoryDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getXAxisOptions() {
        waits.waitForElementVisibility(xAxisDropdown);
        return utils.getDropdownOptionsAsStrings(xAxisDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getYAxisOptions() {
        waits.waitForElementVisibility(yAxisDropdown);
        return utils.getDropdownOptionsAsStrings(yAxisDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getSeriesOptions() {
        waits.waitForElementVisibility(seriesDropdown);
        return utils.getDropdownOptionsAsStrings(seriesDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getChannelOptions() {
        waits.waitForElementVisibility(channelDropdown);
        return utils.getDropdownOptionsAsStrings(channelDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getDataSourceOptions() {
        waits.waitForElementVisibility(dataSourceDropdown);
        return utils.getDropdownOptionsAsStrings(dataSourceDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getDetailedViewColumns() {
        waits.waitForElementVisibility(detailedViewTableHeader);
        return Utils.getColumnNamesFromTable(detailedViewTableHeader);
    }

    public void openSavedReport(String reportName) {
        waits.waitForElementVisibility(savedReportsTable);
        if (utils.isElementPresent(By.linkText(reportName))) {
            savedReportsTable.findElement(By.linkText(reportName)).click();
        } else {
            waits.waitForElementToBeClickableAndClick(nextLink);
            waitProcessingToFinish();
            openSavedReport(reportName);
        }
    }

    public void openTab(String tabName) {
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath("//a[contains(text(), '"
                + tabName + "')]")));
    }
}
