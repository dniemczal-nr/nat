package com.netreveal.pages.menuItems.BackOffice.Subjects;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AssociatedPartiesPage extends CommonNetRevealPage<AssociatedPartiesPage> {

    public static AssociatedPartiesPage initAssociatedPartiesPage() {
        return new AssociatedPartiesPage().get();
    }

    @FindBy(id = "EIM_SearchAssociatedPartiestab")
    private WebElement searchAssociatedPartiesTab;

    @FindBy(id = "outerSectionEIM_ListAssociatedPartiesMatching")
    private WebElement listAssociatedParitesMatching;

    @FindBy(id = "EIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName")
    private WebElement searchId;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(xpath = "//td[contains(concat(' ',normalize-space(@class),' '),\"ASSOCIATED_PARTY_NAME\")]/a[1]")
    private WebElement firstConnectedPartyLink;

    public boolean isElementPresent(String element) {
        switch (element) {
            case "Matching Parties Connectées":
            case "Recherche Parties Connectées":
                return utils.isElementPresent(listAssociatedParitesMatching);
            case "Search for Parties Connectées":
            case "Parties Connectées filtrés":
                return utils.isElementPresent(searchAssociatedPartiesTab);
            default:
                return false;
        }
    }

    public void searchForConnectedPartyUsingId(String idValue) {
        waits.waitForElementVisibility(searchId);
        searchId.clear();
        searchId.sendKeys(idValue);
        rechercherButton.click();
    }

    public void openConnectedPartyWithId(String idValue) {
        waits.waitForElementToBeClickable(firstConnectedPartyLink);
        driver.findElement(By.xpath("//td/a[contains(text(),\"" + idValue + "\")]")).click();
    }
}