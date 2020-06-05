package com.netreveal.pages.menuItems.dashboards;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.FindBys;

import java.util.List;
import java.util.stream.Collectors;

public class AlertsDashboardPage extends CommonNetRevealPage<AlertsDashboardPage> {

    @FindBy(xpath = "//a[contains(@id, 'AlertsDashboardAlertAttributes') and img[contains(@src, 'plus')]]")
    private WebElement revealAlertAttributesButton;

    @FindBy(xpath = "//div[contains(@id, 'OrganizationUnit') and contains(@class, 'controllerElement')]")
    private WebElement orgUnitDropdown;

    @FindBys(@FindBy(xpath = "//div[contains(@id,'OrganizationUnit')]/div/div/ul/li"))
    private List<WebElement> orgUnitDropdownValues;

    public static AlertsDashboardPage initAlertsDashboardPage() {
        return new AlertsDashboardPage().get();
    }

    public List<String> getListOfElementsFromOrgUnitDropdown() {
        if (utils.isElementPresent(revealAlertAttributesButton)) {
            revealAlertAttributesButton.click();
        }
        waits.waitForElementToBeClickableAndClick(orgUnitDropdown);
        return orgUnitDropdownValues.stream().map(WebElement::getText).collect(Collectors.toList());
    }
}
