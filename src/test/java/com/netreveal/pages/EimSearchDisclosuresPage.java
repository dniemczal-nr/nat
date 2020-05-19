package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class EimSearchDisclosuresPage extends CommonNetRevealPage<EimSearchDisclosuresPage> {
    public static EimSearchDisclosuresPage initEimSearchDisclosuresPage() {
        return new EimSearchDisclosuresPage().get();
    }

    private CommonNetRevealPage commonNetRevealPage;

    @FindBy(xpath = "//select[@name = 'STATUS_ID']")
    private WebElement disclosureStatusDropdown;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//table[contains(@id, 'SearchDisclosuresResults')]/tbody")
    private WebElement matchingDisclosuresTable;

    @FindBy(xpath = "//div[text() = 'no rows found'] "
            + "| (//table[contains(@id, 'SearchDisclosuresResults')]/tbody/tr[not(contains(@id, 'sort'))])[1]")
    private WebElement searchResultsContent;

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
            waits.waitForElementToBeClickableAndClick(commonNetRevealPage.getBackButton());
            return false;
        } else {
            return true;
        }
    }
}
