package com.netreveal.pages.menuItems.BackOffice.Subjects;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class CounterpartsFSGs extends CommonNetRevealPage<CounterpartsFSGs> {
    public static CounterpartsFSGs initCounterpartsFSGs() {
        return new CounterpartsFSGs().get();
    }

    @FindBy(id = "EIM_SearchCustomer__EIM_SearchCustomerSourceRefId")
    private WebElement searchId;

    @FindBy(id = "EIM_SearchCustomer__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(xpath = "//td[@class=\" CUSTOMER_NAME\"]/a[1]")
    private WebElement firstCustomerLink;

    public void searchForCounterpartUsingId(String idValue) {
        waits.waitForElementVisibility(searchId);
        searchId.clear();
        searchId.sendKeys(idValue);
        rechercherButton.click();
    }

    public void openCustomerWithId(String idValue) {
        waits.waitForElementToBeClickable(firstCustomerLink);
        driver.findElement(By.xpath("//td[contains(text(),\"" + idValue
                + "\")]/following-sibling::td[@class=\" CUSTOMER_NAME\"]")).click();
    }

    public boolean isOrgUnitOptionPresent(String option) {
        Select orgUnitDropDown = new Select(organizationUnitDropDown);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
