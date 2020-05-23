package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class GroupDetailsPage extends CommonNetRevealPage<GroupDetailsPage> {

    public static GroupDetailsPage initGroupDetailsPage() {
        return new GroupDetailsPage().get();
    }

    @FindBy(xpath = "//a[contains(@id, \"base_GroupRolestab\")]")
    private WebElement rolesTab;

    @FindBy(xpath = "//span[contains(@id, \"base_GroupRolesbase_GroupGrantRole\")]")
    private WebElement addNewRoleButton;

    @FindBy(xpath = "//select[contains(@id, \"ORGANIZATION_ID\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//table[contains(@id, \"base_GroupRoles_interactiveListTable\")]")
    private WebElement rolesTable;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    public void goToRolesTab() {
        waits.waitForElementToBeClickableAndClick(rolesTab);
    }

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        goToRolesTab();
        waits.waitForElementToBeClickableAndClick(addNewRoleButton);
        waits.waitForElementToBeClickable(orgUnitDropdown);
    }

    public void showOrgUnitColumn() {
        if (!utils.isElementPresent(orgUnitTextField)) {
            waits.waitForElementToBeClickableAndClick(showHideColumnsButton);
            waits.waitForElementToBeClickableAndClick(orgUnitButtonOnShowHideColumnsList);
            utils.waitForTableProcessingToFinish();
        }
    }

    public void filterRolesByOrgUnit(String orgUnit) {
        utils.filterSearchResults(orgUnitTextField, orgUnit);
    }

    public boolean doAllRolesContainGivenOrgUnit(String orgUnit) {
        waits.waitForElementVisibility(rolesTable);
        boolean orgUnitsMatch = false;
        outerIf:
        if (utils.isElementPresent(rolesTable.findElement(By.xpath("//tr[1]/td[contains(@class, \"ROLE_NAME\")]")))) {
            List<String> orgUnitslist = rolesTable.findElements(By.xpath("//td[contains(@class, \"ORG_NAME\")]"))
                    .stream().map(element -> element.getText()).collect(Collectors.toList());
            for (String element : orgUnitslist) {
                if (!element.contains(orgUnit)) {
                    break outerIf;
                }
            }
            orgUnitsMatch = true;
        }
        return orgUnitsMatch;
    }

    public List<String> getListOfRolesFromRolesTable() {
        return rolesTable.findElements(By.xpath("//td[contains(@class, \"ROLE_NAME\")]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    public List<String> getListOfDomainsFromRolesTable() {
        return rolesTable.findElements(By.xpath("//td[contains(@class, \"DOMAIN_NAME\")]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    public List<String> getListOfOrgUnitsFromRolesTable() {
        return rolesTable.findElements(By.xpath("//td[contains(@class, \"ORG_NAME\")]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }
}
