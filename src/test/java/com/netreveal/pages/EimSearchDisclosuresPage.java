package com.netreveal.pages;

import com.netreveal.support.pages.EimSearchDisclosures;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.disclosureCreator;

public class EimSearchDisclosuresPage extends CommonNetRevealPage<EimSearchDisclosuresPage> {

    @FindBy(xpath = "//table[contains(@id, 'Disclosures')]//tbody")
    private WebElement matchingDisclosures;

    @FindBy(xpath = "//select[contains(@id, 'STATUS')]")
    private WebElement disclosureStatus;

    @FindBy(xpath = "//span[text()='Search']")
    private WebElement searchButton;

    @FindBy(xpath = "//a[text()='Next']")
    private WebElement nextPageButton;

    @FindBy(xpath = " //input[contains(@id, 'CreatedBy')]")
    private WebElement createdBy;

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

    public void fillSearchForm(EimSearchDisclosures eimSearchDisclosures) {
        waits.waitForElementToBeClickable(disclosureStatus);
        utils.selectElementByVisibleText(disclosureStatus, eimSearchDisclosures.getDisclosureStatus());
        utils.fillTextField(createdBy, eimSearchDisclosures.getCreatedBy());
        searchButton.click();
    }

    public void openFirstNotLockedCase() {
        waits.waitForElementVisibility(matchingDisclosures);
        boolean found = false;
        List<WebElement> rows = matchingDisclosures.findElements(By.xpath("//tr[not(descendant::img)"
                + "and contains(@id, 'row')]"));
        for (int i = 0; i < rows.size(); i++) {
            rows.get(i).findElement(By.xpath("./td[contains(@class, 'caseName')]//a")).click();
            if (utils.isElementPresent(warning)) {
                backButton.click();
                waits.waitForElementVisibility(matchingDisclosures);
                rows = matchingDisclosures.findElements(By.xpath("//tr[not(descendant::img)and contains(@id, 'row')]"));
            } else {
                found = true;
                break;
            }
        }
        if (!found) {
            waits.waitForElementToBeClickableAndClick(nextPageButton);
            utils.waitForTableProcessingToFinish();
            openFirstNotLockedCase();
        }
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

    public void openCaseByDisclosureId(String disclosureId) {
        waits.waitForElementVisibility(matchingDisclosures);
        matchingDisclosures.findElement(By.xpath("//td[contains(@class, 'DisclosureID') and text()='" + disclosureId
                + "']/../td[contains(@class, 'case')]//a")).click();
    }
}