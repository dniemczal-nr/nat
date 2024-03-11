package com.netreveal.pages.menuItems.dashboards.alertsDashboards;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class SlaDashboardInactivePage extends CommonNetRevealPage<SlaDashboardInactivePage> {

    @FindBy(xpath = "//td[@class='dc-table-column _6']")
    List<WebElement> statuses;

    @FindBy(xpath = "//td[contains(@class,'dc-table-column _3')]")
    List<WebElement> types;

    @FindBy(xpath = "//div[contains(@id,'SLA_DashboardSearch')]//span[contains(text(),'Search')]")
    WebElement secondSearchBtn;

    @FindBy(xpath = "//span[contains(text(), 'Alerts matching search criteria above: ')]//strong")
    WebElement amountOfAlerts;

    @FindBy(xpath = "//td[contains(@class, 'First_Reason')][contains(text(), 'Total SUM')]"
            + "//following-sibling::td[contains(@class, 'TOTAL_Sum')]")
    WebElement totalSum;

    @FindBy(xpath = "//td[contains(@class, 'TOTAL_Sum')]")
    List<WebElement> totalSumsOnCddAndWlmTabs;

    String chartBarXpath = "//span[@class ='title' and contains(text(),'%s')"
            + "]//ancestor::div[@class='dc-chart']//*[local-name()='g' and contains(@class, 'row')]";

    String chartBarXpathWithBarTitle = "//span[@class ='title' and contains(text(),'%s')]//"
            + "ancestor::div[@class='dc-chart']//*[local-name()='title' and contains(text(), '%s')]"
            + "//ancestor::*[local-name()='g'][1]";

    String partOfPieChartXpath = "//span[@class ='title' and contains(text(),'%s')]//ancestor::div[@class='dc-chart']"
            + "//*[local-name()='g' and contains(@class, 'pie-label-group')]//*[local-name()='text' "
            + "and contains(text(), '%s')]";

    public static SlaDashboardInactivePage initSlaDashboardInactivePage() {
        return new SlaDashboardInactivePage().get();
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

    public void getAmountOfAlertsAndPutItInScenarioDataContainer() {
        scenarioDataContainer.putValue("amountOfAlerts", amountOfAlerts.getText());
    }

    public String getAmountOfAlertsFromScenarioDataContainer() {
        return scenarioDataContainer.getValue("amountOfAlerts");
    }

    public String getPartOfPieChartXpath() {
        return partOfPieChartXpath;
    }

    public int getTotalSum() {
        int sum;
        try {
            //in inactive AML Dashboard Page totalSum is given
            sum = Integer.parseInt(totalSum.getText());
        } catch (Exception e) {
            //in WLM and CDD it has to be counted
            sum = 0;
            for (int i = 0; i < totalSumsOnCddAndWlmTabs.size(); i++) {
                sum = sum + Integer.parseInt(totalSumsOnCddAndWlmTabs.get(i).getText());
            }
        }
        return sum;
    }
}