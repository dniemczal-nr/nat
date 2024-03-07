package com.netreveal.pages.menuItems.dashboards.alertsDashboards;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class SlaDashboardPage extends CommonNetRevealPage<SlaDashboardPage> {

    @FindBy(xpath = "//td[@class='dc-table-column _6']")
    List<WebElement> statuses;

    @FindBy(xpath = "//td[contains(@class,'dc-table-column _3')]")
    List<WebElement> types;

    @FindBy(xpath = "//div[contains(@id,'SLA_DashboardSearch')]//span[contains(text(),'Search')]")
    WebElement secondSearchBtn;

    @FindBy(xpath = "//span[contains(text(), 'Alerts matching search criteria above: ')]//strong")
    WebElement amountOfAlerts;

    @FindBy(xpath = "//div[contains(@id, 'dcDataCount')]//strong")
    WebElement amountOfRows;

    @FindBy(xpath = "//tr[contains(@class, 'dc-table-row')]")
    List<WebElement> rows;

    @FindBy(xpath = "(//td[contains(@class, 'WW_CREATION_TIMESTAMP')])[1]")
    WebElement alertCreationTimestamp;

    @FindBy(xpath = "(//td[contains(@class, 'WW_DUE_TIMESTAMP')])[1]")
    WebElement alertDueDateTimestamp;

    @FindBy(xpath = "//td[contains(@class, 'First_Reason')][contains(text(), 'Total SUM')]"
            + "//following-sibling::td[contains(@class, 'TOTAL_Sum')]")
    WebElement totalSum;

    String chartBarXpath = "//span[@class ='title' and contains(text(),'%s')"
            + "]//ancestor::div[@class='dc-chart']//*[local-name()='g' and contains(@class, 'row')]";

    String chartBarXpathWithBarTitle = "//span[@class ='title' and contains(text(),'%s')]//"
            + "ancestor::div[@class='dc-chart']//*[local-name()='title' and contains(text(), '%s')]"
            + "//ancestor::*[local-name()='g'][1]";

    String partOfPieChartXpath = "//span[@class ='title' and contains(text(),'%s')]//ancestor::div[@class='dc-chart']"
            + "//*[local-name()='g' and contains(@class, 'pie-label-group')]//*[local-name()='text' "
            + "and contains(text(), '%s')]";

    public static SlaDashboardPage initSlaDashboardPage() {
        return new SlaDashboardPage().get();
    }

    public List<WebElement> getStatuses() {
        return statuses;
    }

    public List<WebElement> getTypes() {
        return types;
    }

    public String getChartBarXpath() {
        return chartBarXpath;
    }

    public WebElement getSecondSearchBtn() {
        return secondSearchBtn;
    }

    public String getChartBarXpathWithBarTitle() {
        return chartBarXpathWithBarTitle;
    }

    public String getAlertDueDateTimestamp() {
        return alertDueDateTimestamp.getText();
    }

    public void getAmountOfAlertsAndPutItInScenarioDataContainer() {
        scenarioDataContainer.putValue("amountOfAlerts", amountOfAlerts.getText());
    }

    public void getAlertCreationTimestampAndPutItInScenarioDataContainer() {
        scenarioDataContainer.putValue("alertCreationTimestamp", alertCreationTimestamp.getText());
    }

    public String getAlertCreationTimestampFromScenarioDataContainer() {
        return scenarioDataContainer.getValue("alertCreationTimestamp");
    }

    public void getSizeOfAlertsTableAndPutItInScenarioDataContainer() {
        scenarioDataContainer.putValue("sizeOfAlertsTable", String.valueOf(rows.size()));
    }

    public String getSizeOfAlertsTableFromScenarioDataContainer() {
        return scenarioDataContainer.getValue("sizeOfAlertsTable");
    }

    public String getAmountOfAlertsFromScenarioDataContainer() {
        return scenarioDataContainer.getValue("amountOfAlerts");
    }

    public int getAmountOfRows() {
        return Integer.parseInt(amountOfRows.getText());
    }

    public String getTotalSumFromScenarioDataContainer() {
        return scenarioDataContainer.getValue("totalSum");
    }

    public String getPartOfPieChartXpath() {
        return partOfPieChartXpath;
    }

    public void getTotalSumAndPutItInScenarioDataContainer() {
        scenarioDataContainer.putValue("totalSum", totalSum.getText());
    }
}