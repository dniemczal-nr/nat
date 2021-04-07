package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.FindBys;

import java.util.List;
import java.util.Map;

public class GroupDetailsPage extends CommonNetRevealPage<GroupDetailsPage> {

    @FindBy(xpath = "//a[contains(@id,'GroupRolestab')]")
    private WebElement rolesTab;

    @FindBy(xpath = "//span[contains(@id,'GroupGrantRole')]")
    private WebElement addNewRoleButton;

    @FindBy(xpath = "//select[contains(@id,'ORGANIZATION_ID')]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//div[contains(@class,'Head')]//tr[contains(@role,'row')]")
    private WebElement rolesTableHeadRow;

    @FindBy(xpath = "//table[contains(@id,'GroupRoles')]//tbody")
    private WebElement rolesTableBody;

    @FindBy(xpath = "//input[contains(@class,'ui-widget') and contains(@title,'Organization Unit')]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable')]/span[text()='+/- Columns']")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable')]/span[text()='Organization Unit']")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'ROLE_NAME')]")
    private WebElement firstRoleNameInRolesTable;

    @FindBys(@FindBy(xpath = "//td[contains(@class,'ORG_NAME')]"))
    private List<WebElement> orgUnitValuesInRolesTable;

    @FindBys(@FindBy(xpath = "//td[contains(@class,'ROLE_NAME')]"))
    private List<WebElement> roleValuesInRolesTable;

    @FindBy(xpath = "//span[contains(@id,'cancel')]")
    private WebElement cancelButton;

    public static GroupDetailsPage initGroupDetailsPage() {
        return new GroupDetailsPage().get();
    }

    public void goToRolesTab() {
        waits.waitForElementToBeClickableAndClick(rolesTab);
    }

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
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

    private boolean doOrgUnitsContainGivenValue(String value) {
        return orgUnitValuesInRolesTable.stream().map(WebElement::getText)
                .allMatch(currentOrgUnit -> currentOrgUnit.contains(value));
    }

    public boolean doAllRolesContainGivenOrgUnit(String orgUnit) {
        boolean orgUnitsMatch = false;
        waits.waitForElementVisibility(rolesTableBody);
        utils.waitForTableProcessingToFinish();
        if (utils.isElementPresent(firstRoleNameInRolesTable)) {
            orgUnitsMatch = doOrgUnitsContainGivenValue(orgUnit);
        }
        return orgUnitsMatch;
    }

    public int getNumberOfRolesFromRolesTable() {
        return roleValuesInRolesTable.size();
    }

    public List<Map<String, String>> getCommonRowsInRolesTable(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(rolesTableBody);
        List<Map<String, String>> matchesTable = utils.getMapsFromTable(rolesTableBody, rolesTableHeadRow);
        return utils.getCommonRowsFromTwoMapLists(matchesTable, expected);
    }

    public void clickOnButton(String buttonName) {
        switch (buttonName) {
            case "Add New Role":
                waits.waitForElementToBeClickableAndClick(addNewRoleButton);
                break;
            case "Cancel":
                waits.waitForElementToBeClickableAndClick(cancelButton);
                break;
            default:
                System.out.println("Available buttons: Add New Role, Cancel");
        }
    }
}
