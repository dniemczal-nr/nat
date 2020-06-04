package com.netreveal.pages;

import com.netreveal.support.pages.EimSearchDisclosures;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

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

    @FindBy(xpath = "//input[contains(@id, 'FiledBy')]")
    private WebElement filedBy;

    public static EimSearchDisclosuresPage initEimSearchDisclosuresPage() {
        return new EimSearchDisclosuresPage().get();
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

    public void openCaseByDisclosureId(String disclosureId) {
        waits.waitForElementVisibility(matchingDisclosures);
        matchingDisclosures.findElement(By.xpath("//td[contains(@class, 'DisclosureID') and text()='" + disclosureId
                + "']/../td[contains(@class, 'case')]//a")).click();
    }
}