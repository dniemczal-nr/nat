package com.netreveal.pages.menuItems.BackOffice.Subjects;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Customers;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

public class CustomersPage extends CommonNetRevealPage<CustomersPage> {
    public static CustomersPage initCustomersPage() {
        return new CustomersPage().get();
    }

    @FindBy(id = "EIM_SearchCustomer__EIM_SearchCustomerName_7")
    private WebElement customerName;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_SearchCustomer__CUSTOMER_TYPE_CODE")
    private WebElement customerType;

    @FindBy(id = "EIM_SearchCustomer__ACTIVE_FLAG")
    private WebElement activeFlag;

    @FindBy(id = "EIM_OtherCustAttributesPartition")
    private WebElement otherCustomerAttributesPartition;

    @FindBy(xpath = "//div[@class=\"warning\"]")
    private WebElement warning;

    private static final String sBack = "back";
    @FindBy(id = sBack)
    private WebElement backButton;

    @FindBy(id = "EIM_ListCustomersMatching_interactiveListTable_next")
    private WebElement nextResultPage;

    @FindBy(id = "EIM_SearchCustomer__EIM_SearchCustomerSourceRefId")
    private WebElement searchCustomerSourceRefId;

    @FindBy(xpath = "//td[contains(concat(' ',normalize-space(@class),' '),\"CUSTOMER_NAME\")]/a[1]")
    private WebElement firstCustomerLink;

    /**
     * @param customers - separate object for Customers
     * @param mapList - mapping list
     */
    public void fillAccountsFields(Customers customers, List<Map<String, String>> mapList) {
        openAdditionalAttributesSection();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Customer ID":
                        waits.waitForElementVisibility(searchCustomerSourceRefId);
                        searchCustomerSourceRefId.sendKeys(customers.getCustomerId());
                        break;
                    case "Customer Name":
                        waits.waitForElementVisibility(customerName);
                        customerName.sendKeys(customers.getCustomerName());
                        break;
                    case "Customer Type":
                        waits.waitForElementVisibility(customerType);
                        utils.selectElementByVisibleText(customerType, customers.getCustomerType());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    private void openAdditionalAttributesSection() {
        if (!customerType.isDisplayed()) {
            otherCustomerAttributesPartition.click();
        }
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        } else {
            rechercherButton.click();
        }
    }

    public void openCustomerFromListWithRow(String row) {
        String path =
                "(//td[contains(concat(' ',normalize-space(@class),' '),' CUSTOMER_NAME')]/a[" + row + "])";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement selectedAccount = driver.findElement(By.xpath(path));
        selectedAccount.click();
    }

    public void selectTab(String tab) {
        WebElement element = driver.findElement(
                By.xpath("//ul[@class=\"tabs multipleTabs\"]//a[contains(text(),\"" + tab + "\")]"));
        waits.waitForElementToBeClickableAndClick(element);
    }

    /**
     *
     */
    public void openFirstAvailableCustomer() {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                String path =
                        "(//td[contains(concat(' ',normalize-space(@class),' '),'CUSTOMER_NAME')]/a)[" + row + "]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                    new Actions(driver).pause(2000)
                            .moveToElement(driver.findElement(By.id(sBack)))
                            .click()
                            .build()
                            .perform();
                    row++;
                } else {
                    found = true;
                }
            }
            if (!found) {
                nextResultPage.click();
                row = 1;
            }
        }
    }

    public void searchForCustomerUsingId(String idValue) {
        waits.waitForElementVisibility(searchCustomerSourceRefId);
        searchCustomerSourceRefId.clear();
        searchCustomerSourceRefId.sendKeys(idValue);
        rechercherButton.click();
    }


    public void openCustomerWithId(String idValue) {
        waits.waitForElementToBeClickable(firstCustomerLink);
        driver.findElement(By.xpath("//td/a[contains(text(),\"" + idValue + "\")]")).click();
    }

    public void searchCustomerIdField(String customerId) {
        waits.waitForElementToBeClickable(searchCustomerSourceRefId);
        searchCustomerSourceRefId.click();
        searchCustomerSourceRefId.sendKeys(customerId);
        searchButton.click();
    }

    public void iOpenDetailsOfCustomerFromFirstRow() {
        String path = "(//tr[@role = 'row' and @class]/child::td/a)[1]";
        try {
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        } catch (Exception e) {
            throw new NoSuchElementException(e.toString());
        }
    }

    public void selectCustomerType(String customerType) {
        waits.waitForElementToBeClickable(this.customerType);
        utils.selectElementByVisibleText(this.customerType, customerType);
    }
}
