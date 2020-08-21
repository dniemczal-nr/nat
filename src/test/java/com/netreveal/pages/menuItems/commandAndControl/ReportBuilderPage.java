package com.netreveal.pages.menuItems.commandAndControl;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.pages.ReportBuilder;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.testng.asserts.SoftAssert;

import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import static com.netreveal.support.ScenarioDataContainer.Property.reportBuilder;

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
    @FindBy(xpath = "//div[contains(@class, 'Content')]/table/tbody/tr[2]")
    private WebElement summaryViewDataHeader;
    @FindBy(xpath = "//div[contains(@class, 'Content')]/table/tbody")
    private WebElement summaryViewTable;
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
        utils.fillTextField(reportNameField, reportName + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementVisibility(savedReportsTable);
        savedReportsTable.findElement(By.partialLinkText(reportName)).click();
    }

    public void openSavedReportSection() {
        waits.waitForElementToBeClickableAndClick(openSavedReportSectionButton);
    }

    public void isSummaryViewTableContainingCorrectData(List<Map<String, String>> dbData) throws Exception {
        ReportBuilder rb = (ReportBuilder) scenarioDataContainer.getObject(reportBuilder);
        SoftAssert sa;
        waits.waitForElementVisibility(summaryViewTable);
        if (!rb.getXAxis().isEmpty() && !rb.getYAxis().isEmpty() && !rb.getSeries().isEmpty()) {
            List<Map<String, String>> summaryViewMaps = Utils.getMapsFromTable(summaryViewTable, summaryViewDataHeader);
            sa = compareSummaryViewWithXAxisYAxisSeries(summaryViewMaps, dbData, rb);
        } else if (rb.getXAxis().isEmpty() && rb.getSeries().isEmpty() && rb.getMeasure().isEmpty()) {
            List<Map<String, String>> summaryViewMaps = Utils.getMapsFromTable(summaryViewTable,
                    summaryViewTable.findElements(By.tagName("tr")).get(0));
            sa = compareSummaryViewWithYAxis(summaryViewMaps, dbData, rb);
        } else {
            throw new Exception("Not supported summary view options");
        }
        sa.assertAll();
    }

    private SoftAssert compareSummaryViewWithYAxis(List<Map<String, String>> summaryViewMaps,
                                                   List<Map<String, String>> dbData, ReportBuilder rb) {
        SoftAssert sa = new SoftAssert();
        List<String> values = Arrays.asList(summaryViewMaps.get(0).get(rb.getYAxis())
                .replace(",", "").split(" \\| "));
        for (Map<String, String> dbRow : dbData) {
            sa.assertTrue(values.contains(dbRow.get(rb.getYAxis().toUpperCase())),
                    "Assertion failed screen values do not contains" + dbRow.get(rb.getYAxis()));
        }
        return sa;
    }

    private SoftAssert compareSummaryViewWithXAxisYAxisSeries(List<Map<String, String>> summaryViewMaps,
                                                              List<Map<String, String>> dbMaps, ReportBuilder rb) {
        SoftAssert sa = new SoftAssert();
        for (Map<String, String> row : summaryViewMaps) {
            boolean found = false;
            String currentSeries = row.get(rb.getSeries());
            for (Map<String, String> dbRow : dbMaps) {
                String rowValue = Optional.ofNullable(row.get(dbRow.get(rb.getXAxis().toUpperCase())))
                        .orElse(row.get(rb.getYAxis()));
                if (currentSeries.equalsIgnoreCase("Total")) {
                    found = true;
                    break;
                }
                if (currentSeries.equalsIgnoreCase("none") || currentSeries.contains("No")) {
                    if (dbRow.get(rb.getSeries().toUpperCase().replace(" ", "_")) == null) {
                        found = true;
                        sa.assertEquals(rowValue, dbRow.get("MEASURE"), String
                                .format("Assertion failed on series:%s, xAxis: %s", currentSeries, rb.getXAxis()));
                    }
                    continue;
                }
                if (Optional.ofNullable(dbRow.get(rb.getSeries().toUpperCase().replace(" ", "_")))
                        .orElse("").equalsIgnoreCase(currentSeries)) {
                    found = true;
                    sa.assertEquals(rowValue, dbRow.get("MEASURE"),
                            String.format("Assertion failed on series:%s, xAxis: %s", currentSeries, rb.getXAxis()));
                }
            }
            if (!found) {
                sa.fail("Cannot find series in db " + currentSeries);
            }
        }
        return sa;
    }
}
