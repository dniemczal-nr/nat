package com.netreveal.pages.menuItems.administration.authorisation;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.helperRecords.Orgunit;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.HashSet;
import java.util.List;

public class OrganisationalUnitsPage extends CommonNetRevealPage<OrganisationalUnitsPage> {
    @FindBy(xpath = "//tr[contains(@id, 'base_OrgUnitListrow')]")
    private List<WebElement> orgunitRows;

    public static OrganisationalUnitsPage initOrganisationalUnitsPage() {
        return new OrganisationalUnitsPage().get();
    }

    public HashSet<Orgunit> getOrgunits() throws IllegalArgumentException {
        HashSet<Orgunit> orgunits = new HashSet<>();
        for (var orgunitRow : orgunitRows) {
            if (orgunitEnabled(orgunitRow)) {
                String code = getOrgunitCode(orgunitRow);
                String name = getOrgunitName(orgunitRow);
                String desc = getOrgunitDesc(orgunitRow);
                if (!orgunits.add(new Orgunit(code, name, desc))) {
                    throw new IllegalArgumentException("Duplicated orgunit found");
                }
            }
        }
        return orgunits;
    }

    private String getOrgunitName(WebElement orgunitRow) {
        return orgunitRow.findElement(By.xpath(".//td[contains(@class, 'OrgUnitName')]")).getText();
    }

    private String getOrgunitCode(WebElement orgunitRow) {
        return orgunitRow.findElement(By.xpath(".//td[contains(@class, 'OrgUnitCode')]")).getText();
    }

    private String getOrgunitDesc(WebElement orgunitRow) {
        return orgunitRow.findElement(By.xpath(".//td[contains(@class, 'OrgUnitDesc')]")).getText();
    }

    private boolean orgunitEnabled(WebElement orgunitRow) {
        return orgunitRow.findElement(By.xpath(".//input[contains(@name, 'DELETED')]")).getAttribute("value").equals("N");
    }
}
