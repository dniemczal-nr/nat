package com.netreveal.pages.menuItems.dashboards.alertsDashboards;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class WlmCddPepAlertsSlaDashboardPage extends CommonNetRevealPage<WlmCddPepAlertsSlaDashboardPage> {

    @FindBy(xpath = "//td[@class='dc-table-column _6']")
    List<WebElement> statuses;

    @FindBy(xpath = "//td[contains(@class,'dc-table-column _3')]")
    List<WebElement> types;

    @FindBy(xpath = "//div[@id='bottomButtons-DNB_WLM_CDD_DashboardSearch']//span[text()='Search']")
    WebElement secondSearchBtn;

    String chartBarXpath = "//span[@class ='title' and contains(text(),'%s')"
            + "]//ancestor::div[@class='dc-chart']//*[local-name()='g' and contains(@class, 'row')]";

    String chartBarXpathWithBarTitle = "//span[@class ='title' and contains(text(),'%s')]//"
            + "ancestor::div[@class='dc-chart']//*[local-name()='title' and contains(text(), '%s')]"
            + "//ancestor::*[local-name()='g'][1]";

    String partOfPieChartXpath = "//span[@class ='title' and contains(text(),'%s')]//ancestor::div[@class='dc-chart']"
            + "//*[local-name()='g' and contains(@class, 'pie-label-group')]//*[local-name()='text' "
            + "and contains(text(), '%s')]";

    public static WlmCddPepAlertsSlaDashboardPage initWlmCddPepAlertsSlaDashboardPage() {
        return new WlmCddPepAlertsSlaDashboardPage().get();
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

    public String getPartOfPieChartXpath() {
        return partOfPieChartXpath;
    }
}