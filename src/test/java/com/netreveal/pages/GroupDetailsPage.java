package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class GroupDetailsPage extends CommonNetRevealPage<GroupDetailsPage> {

    public static GroupDetailsPage initGroupDetailsPage() {
        return new GroupDetailsPage().get();
    }

    @FindBy(xpath = "//a[contains(@id, 'GroupRolestab')]")
    private WebElement rolesTab;

    @FindBy(xpath = "//span[contains(@id, 'GroupGrantRole')]")
    private WebElement addNewRoleButton;

    @FindBy(xpath = "//select[contains(@id, 'ORGANIZATION_ID')]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//table[contains(@id, 'interactiveListTable')]")
    private WebElement rolesTable;

    @FindBy(xpath = "//input[contains(@class, 'ui-widget') and contains(@title, 'Organization Unit')]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, 'interactiveListTable')]/span[text()='+/- Columns']")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, 'interactiveListTable')]/span[text()='Organization Unit']")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'ROLE_NAME')]")
    private WebElement firstRoleNameInRolesTable;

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

    private boolean doOrgUnitsContainGivenValue(String value) {
        List<String> orgUnitsList = rolesTable.findElements(By.xpath("//td[contains(@class,'ORG_NAME')]")).stream()
                .map(WebElement::getText).collect(Collectors.toList());
        for (String element : orgUnitsList) {
            if (!element.contains(value)) {
                return false;
            }
        }
        return true;
    }

    public boolean doAllRolesContainGivenOrgUnit(String orgUnit) {
        boolean orgUnitsMatch = false;
        waits.waitForElementVisibility(rolesTable);
        utils.waitForTableProcessingToFinish();
        if (utils.isElementPresent(firstRoleNameInRolesTable)) {
            orgUnitsMatch = doOrgUnitsContainGivenValue(orgUnit);
        }
        return orgUnitsMatch;
    }

    public int getNumberOfRolesFromRolesTable() {
        return rolesTable.findElements(By.xpath("//td[contains(@class,'ROLE_NAME')]")).size();
    }

    public boolean isRolePresent(String roleName, String domain, String orgUnit) {
        List<String> roleAttributes = new ArrayList<>();
        roleAttributes.add(roleName);
        roleAttributes.add(domain);
        roleAttributes.add(orgUnit);
        for (int i = 1; i <= getNumberOfRolesFromRolesTable(); i++) {
            if (roleAttributes.equals(getValuesFromRow(i))) {
                return true;
            }
        }
        return false;
    }

    private List<String> getValuesFromRow(int rowNumber) {
        List<String> rowValues = new ArrayList<>();
        rowValues.add(rolesTable.findElement(By.xpath("//tr[" + rowNumber + "]/td[contains(@class,'ROLE_NAME')]"))
                .getText());
        rowValues.add(rolesTable.findElement(By.xpath("//tr[" + rowNumber + "]/td[contains(@class,'DOMAIN_NAME')]"))
                .getText());
        rowValues.add(rolesTable.findElement(By.xpath("//tr[" + rowNumber + "]/td[contains(@class,'ORG_NAME')]"))
                .getText());
        return rowValues;
    }
}
