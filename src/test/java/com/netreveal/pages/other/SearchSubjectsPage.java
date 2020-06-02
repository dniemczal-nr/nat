package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SearchAssociatedParty;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class SearchSubjectsPage extends CommonNetRevealPage<SearchSubjectsPage> {
    public static SearchSubjectsPage initSearchSubjectsPage() {
        return new SearchSubjectsPage().get();
    }

    @FindBy(xpath = "//a[contains(@id,'SearchAssociatedPartiestab')]")
    private WebElement searchAssociatedPartyTab;

    @FindBy(xpath = "//a[contains(@id,'SearchCustomertab')]")
    private WebElement searchCustomerTab;

    @FindBy(xpath = "//a[contains(@role,'button')][contains(.,\'Search\')]")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id,'AssociatedPartyName')]")
    private WebElement associatedPartyName;

    @FindBy(xpath = "//select[contains(@id,'SearchAssociatedParties__PARTY_TYPE_CODE')]")
    private WebElement associatedPartyTypeDropDown;

    @FindBy(xpath = "//span[contains(@id,'LinkCurrentCase')]")
    private WebElement linkToCurrentCaseButton;

    @FindBy(xpath = "//div[contains(@id, 'AlertsSearchResults_interactiveListTable_processing')]")
    private WebElement processingField;

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void expandAllCollapsedElementsOnSubjectPage() throws InterruptedException {
        expandAllCollapsedElementsOnPage();
        Thread.sleep(500);
        expandAllCollapsedElementsOnPage();
    }

    public void expandAllCollapsedElementsOnPage() {
        waits.waitForElementVisibility(By.xpath("//form[contains(@name, 'EIM_SearchAssociatedPartiesForm')]"));
        By xpath = By.xpath("//a[contains(@class,'collapsed')]");
        List<WebElement> elements = driver.findElements(xpath);
        for (WebElement element : elements) {
            waits.waitForElementToBeClickableAndClick(element);
        }
    }

    public void fillSearchAssociatedPartiesFields(
            SearchAssociatedParty searchAssociatedParty, List<Map<String, String>> mapList)
            throws InterruptedException {
        expandAllCollapsedElementsOnSubjectPage();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Associated Party Name":
                        waits.waitForElementVisibility(associatedPartyName);
                        associatedPartyName.sendKeys(searchAssociatedParty.getAssociatedPartyName());
                        break;
                    case "Associated Party Type":
                        waits.waitForElementVisibility(associatedPartyTypeDropDown);
                        utils.selectElementByVisibleText(
                                associatedPartyTypeDropDown, searchAssociatedParty.getAssociatedPartyType());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    private void processingWait() {
        try {
            waits.waitForElementVisibility(processingField);
        } catch (Exception ignore) {
            //ignore
        } finally {
            waits.waitForElementInvisibility(processingField);
        }
    }

    public void linkFirstMatchedAssociatedPartyToCurrentCase() {
        String firstCheckbox = "(//table[contains(@id,'ListAssociatedParties')]//td[contains(@class,'check')])[1]";
        waits.waitForElementToBeClickableAndClick(By.xpath(firstCheckbox));
        String selectedRow = "//table[contains(@id,'ListAssociatedParties')]//tbody/tr[contains(@class,'selected')]";
        waits.waitForElementVisibility(By.xpath(selectedRow));
        waits.waitForElementToBeClickableAndClick(linkToCurrentCaseButton);
    }
}