package com.netreveal.pages;

import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.disclosureCreator;

public class EimSearchDisclosuresPage extends CommonNetRevealPage<EimSearchDisclosuresPage> {
    public static EimSearchDisclosuresPage initEimSearchDisclosuresPage() {
        return new EimSearchDisclosuresPage().get();
    }

    @FindBy(xpath = "//select[@name = 'STATUS_ID']")
    private WebElement disclosureStatusDropdown;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//table[contains(@id, 'SearchDisclosuresResults')]/tbody")
    private WebElement matchingDisclosuresTable;

    @FindBy(xpath = "//div[text() = 'no rows found'] "
            + "| (//table[contains(@id, 'SearchDisclosuresResults')]/tbody/tr[not(contains(@id, 'sort'))])[1]")
    private WebElement searchResultsContent;

    @FindBy(xpath = "//input[contains(@id, 'CaseName')]")
    private WebElement caseNameField;

    public void selectOptionFromDisclosureStatusDropdown(String option) {
        waits.waitForElementToBeClickable(disclosureStatusDropdown);
        utils.selectElementByVisibleText(disclosureStatusDropdown, option);
    }

    public void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void openFirstNotLockedCase() {
        waits.waitForElementVisibility(searchResultsContent);
        List<WebElement> tableRows = matchingDisclosuresTable.findElements(
                By.xpath("./tr[not(contains(@id, 'sort'))]"));

        WebElement caseNameLink;
        boolean found = false;
        int i = 1;

        while (!found &&  i <= tableRows.size()) {
            By caseName = By.xpath("(//table[contains(@id, 'SearchDisclosuresResults')]"
                    + "/tbody/tr[not(contains(@id, 'sort'))])[" + i + "]/td[contains(@class, 'caseName')]/a");
            caseNameLink = driver.findElement(caseName);
            caseNameLink.click();
            found = isCaseUnlocked();
            i++;
        }
    }

    private boolean isCaseUnlocked() {
        waits.waitForElementVisibility(By.xpath("//h1[contains(text(), 'EIM:')]"));
        if (utils.isElementPresent(By.xpath("//div[@class='warning']"))) {
            waits.waitForElementToBeClickableAndClick(getBackButton());
            return false;
        } else {
            return true;
        }
    }

    public void searchForSavedCase(String caseName) {
        waits.waitForElementToBeClickable(caseNameField);
        caseNameField.clear();
        caseNameField.sendKeys(caseName);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public List<String> getDisclosuresIds() {
        By xpath = By.xpath("//td[contains(@class, 'DisclosureID')]");
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        return listOfWebElements.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public String getStatusOfDisclosure(String disclosureId) {
        By xpath = By.xpath("//td[contains(@class, 'DisclosureID') and text() = '" + disclosureId + "']"
                + "/following-sibling::td[contains(@class, 'Status')]");
        return driver.findElement(xpath).getText();
    }

    public void openCase(String disclosureId) {
        By xpath = By.xpath("//td[contains(@class, 'DisclosureID') and text() = '" + disclosureId + "']"
                + "/following-sibling::td[contains(@class, 'caseName')]/a");
        driver.findElement(xpath).click();
    }

    public void saveCreatedByValue() {
        By xpath = By.xpath("(//td[contains(@class, 'createdBy')])[1]");
        String disclosureCredentials = driver.findElement(xpath).getText();
        ScenarioDataContainer.getInstance().putValue(disclosureCreator, disclosureCredentials);
    }

    public void clickButton(String buttonName) {
        By xpath = By.xpath("//span[contains(text(), '" + buttonName + "')]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }
}
