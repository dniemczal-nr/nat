package com.netreveal.pages;

import com.netreveal.support.pages.EimSearchSubjects;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

import static com.netreveal.support.ScenarioDataContainer.Property.customerId;
import static com.netreveal.support.ScenarioDataContainer.Property.customerName;

public class EimSearchSubjectsPage extends CommonNetRevealPage<EimSearchSubjectsPage> {
    @FindBy(xpath = "//table[contains(@id, 'Customer')]//tbody")
    private WebElement customerSearchTableBody;

    @FindBy(xpath = "//table[contains(@id, 'Assoc')]//tbody")
    private WebElement associatedPartySearchTableBody;

    @FindBy(xpath = "//select[contains(@id, 'CUSTOMER_TYPE')]")
    private WebElement customerTypeSelect;

    @FindBy(xpath = "//span[text()='Search']")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id, 'CustomerName')]")
    private WebElement customerNameField;

    @FindBy(xpath = "//input[contains(@id, 'PartyName')]")
    private WebElement associatedPartyNameField;

    @FindBy(xpath = "//select[contains(@id,'TYPE')]")
    private WebElement associatedPartyTypeDropdown;

    @FindBy(xpath = "//select[contains(@id,'CATEGORY')]")
    private WebElement associatedPartyCategoryDropdown;

    @FindBy(xpath = "//input[contains(@id, 'Counterparty_Name')]")
    private WebElement counterpartyNameField;

    @FindBy(xpath = "//span[contains(text(), 'Supp')]/../a")
    private WebElement supplementaryAttributes;

    @FindBy(xpath = "//select[contains(@id, 'ORGUNIT')]")
    private WebElement orgunitDropdown;

    public static EimSearchSubjectsPage initEimSearchSubjectsPage() {
        return new EimSearchSubjectsPage().get();
    }

    public void fillSearchForSubject(EimSearchSubjects eimSearchSubjects) {
        switch (eimSearchSubjects.getSubjectType()) {
            case customer:
                fillSearchCustomersForm(eimSearchSubjects);
                break;
            case associatedParty:
                fillSearchAssociatedPartiesForm(eimSearchSubjects);
                break;
            case counterparty:
                fillSearchCounterPartiesForm(eimSearchSubjects);
                break;
            default:
                break;
        }
        searchButton.click();
        utils.waitForTableProcessingToFinish();
    }

    private void fillSearchCustomersForm(EimSearchSubjects eimSearchSubjects) {
        waits.waitForElementVisibility(customerNameField);
        openSupplementaryAttributesSection();
        utils.fillTextField(customerNameField, eimSearchSubjects.getCustomerName());
        utils.selectElementByVisibleText(customerTypeSelect, eimSearchSubjects.getCustomerType());
    }

    private void fillSearchAssociatedPartiesForm(EimSearchSubjects eimSearchSubjects) {
        waits.waitForElementVisibility(associatedPartyNameField);
        openSupplementaryAttributesSection();
        utils.fillTextField(associatedPartyNameField, eimSearchSubjects.getAssociatedPartyName());
        utils.selectElementByVisibleText(associatedPartyTypeDropdown, eimSearchSubjects.getAssociatedPartyType());
        utils.selectElementByVisibleText(associatedPartyCategoryDropdown,
                eimSearchSubjects.getAssociatedPartyCategory());
    }

    private void fillSearchCounterPartiesForm(EimSearchSubjects eimSearchSubjects) {
        waits.waitForElementVisibility(counterpartyNameField);
        openSupplementaryAttributesSection();
        utils.fillTextField(counterpartyNameField, eimSearchSubjects.getCounterpartName());
    }

    public void saveFirstMatchedCustomerName() {
        waits.waitForElementVisibility(customerSearchTableBody.findElement(By.xpath(".//tr")));
        scenarioDataContainer.putValue(customerName, customerSearchTableBody.findElement(By.xpath(".//tr[1]//a"))
                .getText().replace("Select:", "").trim());
    }

    public void selectFirstMatchedCustomer() {
        waits.waitForElementVisibility(customerSearchTableBody.findElement(By.xpath(".//tr")));
        scenarioDataContainer.putValue(customerId, customerSearchTableBody
                .findElement(By.xpath("(//td[contains(@class, 'CUSTOMER_SOURCE')])[1]")).getText());
        customerSearchTableBody.findElement(By.xpath(".//tr[1]//a")).click();
    }

    public void selectFirstMatchedAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(associatedPartySearchTableBody.findElement(By.xpath(".//td/a[1]")));
    }

    private void openSupplementaryAttributesSection() {
        waits.waitForElementVisibility(supplementaryAttributes);
        if (utils.isElementPresent(supplementaryAttributes.findElement(By.xpath("./img[contains(@src, 'plus')]")))) {
            supplementaryAttributes.click();
        }
    }

    public List<String> getOrganizationUnitDropdownOptions() {
        openSupplementaryAttributesSection();
        waits.waitForElementVisibility(orgunitDropdown);
        return utils.getDropdownOptionsAsStrings(orgunitDropdown, (option) -> !option.isEmpty());
    }
}