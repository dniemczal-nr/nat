package com.netreveal.pages.menuItems.dashboards;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class AlertsDashboardPage extends CommonNetRevealPage<AlertsDashboardPage> {

    @FindBy(xpath = "//a[contains(@id, \"AlertsDashboardAlertAttributes\") and img[contains(@src, \"plus\")]]")
    private WebElement revealAlertAttributesButton;

    @FindBy(xpath = "//div[@id=\"EIM__AlertsDashboardOrganizationUnit_tokenised_dropdown_EIM_AlertsDashboardSearch\"]")
    private WebElement orgUnitDropdown;

    public static AlertsDashboardPage initAlertsDashboardPage() {
        return new AlertsDashboardPage().get();
    }

    public List<String> getListOfElementsFromOrgUnitDropdown() {
        if (utils.isElementPresent(revealAlertAttributesButton)) {
            revealAlertAttributesButton.click();
        }
        waits.waitForElementToBeClickableAndClick(orgUnitDropdown);
        return driver.findElements(By.xpath("//div[contains(@id, \"EIM__AlertsDashboardOrganizationUnit_tokenised"
                + "_dropdown_EIM_AlertsDashboardSearch\")]/div/div/ul/li")).stream().map(element -> element.getText())
                .collect(Collectors.toList());
    }
}
