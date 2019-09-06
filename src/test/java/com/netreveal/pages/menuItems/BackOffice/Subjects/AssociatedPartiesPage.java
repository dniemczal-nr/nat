package com.netreveal.pages.menuItems.BackOffice.Subjects;

import com.netreveal.pages.CommonNetRevealPage;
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

}
