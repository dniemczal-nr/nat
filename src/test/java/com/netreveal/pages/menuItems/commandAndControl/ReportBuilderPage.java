package com.netreveal.pages.menuItems.commandAndControl;

import com.google.common.collect.Iterables;
import com.netreveal.pages.CommonNetRevealPage;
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

    @FindBy(xpath = "//a[contains(@id, 'search_reports')]")
    private WebElement openSavedReportSectionButton;

    @FindBy(xpath = "//input[contains(@id, 'report_name')]")
    private WebElement reportNameField;

    @FindBy(xpath = "//table[contains(@id, 'saved_reports')]")
    private WebElement savedReportsTable;

    @FindBy(xpath = "//span[text()='Search']")
    private WebElement searchButton;

    @FindBy(xpath = "//form[contains(@name, 'sectionForm')]")
    private WebElement sectionForm;

    @FindBy(xpath = "//select[contains(@id, 'SERIES')]")
    private WebElement seriesDropdown;

    @FindBy(xpath = "//div[contains(@class, 'Content')]/table/tbody/tr[1]/th/..")
    private WebElement summaryViewDataFirstHeader;

    @FindBy(xpath = "//div[contains(@class, 'Content')]/table/tbody/tr[2]/th/..")
    private WebElement summaryViewDataSecondHeader;

    @FindBy(xpath = "//div[contains(@class, 'Content')]/table/tbody")
    private WebElement summaryViewTable;

    @FindBy(xpath = "//select[contains(@id, 'DIMENSION')]")
    private WebElement dimensionDropdown;

    @FindBy(xpath = "//select[contains(@id, 'METRIC')]")
    private WebElement metricDropdown;

    public static ReportBuilderPage initReportBuilderPage() {
        return new ReportBuilderPage().get();
    }

    public void fillCurrentReportForm(ReportBuilder reportBuilder) {
        waits.waitForElementVisibility(sectionForm);
        utils.selectElementByVisibleText(channelDropdown, reportBuilder.getChannel());
        utils.selectElementByVisibleText(dataSourceDropdown, reportBuilder.getDataSource());
        utils.selectElementByVisibleText(dimensionDropdown, reportBuilder.getXAxis());
        utils.selectElementByVisibleText(metricDropdown, reportBuilder.getYAxis());
        utils.selectElementByVisibleText(seriesDropdown, reportBuilder.getSeries());
        if (!reportBuilder.getGraphType().isEmpty()) {
            utils.selectElementByVisibleText(graphType, reportBuilder.getGraphType());
        }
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
        waits.waitForElementVisibility(dimensionDropdown);
        return utils.getDropdownOptionsAsStrings(dimensionDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getYAxisOptions() {
        waits.waitForElementVisibility(metricDropdown);
        return utils.getDropdownOptionsAsStrings(metricDropdown, (option) -> !option.isEmpty());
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
        return utils.getColumnNamesFromTable(detailedViewTableHeader);
    }

    public void openSavedReport(String reportName) {
        utils.fillTextField(reportNameField, reportName + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementVisibility(savedReportsTable);
        savedReportsTable.findElement(By.partialLinkText(reportName)).click();
    }

    public void openSavedReportSection() {
        waits.waitForElementToBeClickableAndClick(openSavedReportSectionButton);
    }

    public String getFirstHeaderText() {
        waits.waitForElementToBeClickable(summaryViewDataFirstHeader);
        return summaryViewDataFirstHeader.getText();
    }

    public boolean isTextInHeader(String text) {
        waits.waitForElementToBeClickable(summaryViewTable);
        System.out.println(utils.getMapsFromTable(summaryViewTable, getTableHeader()).get(0));
        return utils.getMapsFromTable(summaryViewTable, getTableHeader()).get(0).containsKey(text);
    }

    public boolean isTextInRow(String text) {
        waits.waitForElementToBeClickable(summaryViewTable);
        return Iterables.getLast(utils.getMapsFromTable(summaryViewTable, getTableHeader()))
                .containsValue(text);
    }

    public boolean isHeaderFilledWithValue() {
        waits.waitForElementToBeClickable(summaryViewTable);
        return utils.getMapsFromTable(summaryViewTable, getTableHeader()).get(0).keySet()
                .stream().anyMatch(header -> !header.isEmpty() && !header.equals("Total"));
    }

    public boolean isThereEmptyFieldInTotalRow() {
        waits.waitForElementToBeClickable(summaryViewTable);
        return Iterables.getLast(utils.getMapsFromTable(summaryViewTable, getTableHeader())).containsValue("");
    }

    private WebElement getTableHeader() {
        if (utils.isElementPresent(summaryViewDataSecondHeader)) {
            return summaryViewDataSecondHeader;
        }
        return summaryViewDataFirstHeader;
    }
}
