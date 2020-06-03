package com.netreveal.pages.userPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

public class UserDetailsPage extends CommonNetRevealPage<UserDetailsPage> {

    public static UserDetailsPage initUserDetailPage() {
        return new UserDetailsPage().get();
    }

    private static final String LIST_TABLE_WRAPPER = "#base_UserDetailRoles_interactiveListTable_wrapper";

    @FindBy(id = "base_UserDetailRolestab")
    private WebElement rolesTab;

    @FindBy(id = "base_UserDetailRolesbase_UserGrantRole10_spanicon")
    private WebElement addNewRoleButton;

    @FindBy(id = "base_UserGrantNewRole__ROLE_ID")
    private WebElement roleDropdown;

    @FindBy(id = "base_UserGrantNewRole__DOMAIN_ID")
    private WebElement domainDropdown;

    @FindBy(xpath = "//select[contains(@id, \"ORGANIZATION_ID\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//span[@id='Save_spanicon' or @id='save_spanicon']")
    private WebElement saveButton;

    @FindBy(xpath = "//span[text()='Grant']")
    private WebElement grantButton;

    @FindBy(xpath = "//select[contains(@id,'fromList')]")
    private WebElement groupFromList;

    @FindBy(xpath = "//input[@type='image' and contains(@src, 'right')]")
    private WebElement addGroupToUserArrow;

    @FindBy(xpath = "//table[contains(@id, \"interactiveListTable\")]")
    private WebElement rolesTable;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'ROLE_NAME')]")
    private WebElement firstRoleNameInRolesTable;

    private Waits waits = new Waits();

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void goToRolesTab() {
        waits.waitForElementToBeClickableAndClick(rolesTab);
    }

    public void grantRole(String role, String domain, String organization) {
        waits.waitForElementVisibility(By.cssSelector(LIST_TABLE_WRAPPER));
        waits.waitForElementToBeClickableAndClick(addNewRoleButton);
        waits.waitForElementVisibility(roleDropdown);
        selectElementByVisibleText(roleDropdown, role);
        selectElementByVisibleText(domainDropdown, domain);
        selectElementByVisibleText(orgUnitDropdown, organization);
        waits.waitForElementToBeClickableAndClick(grantButton);
        waits.waitForElementVisibility(By.cssSelector(LIST_TABLE_WRAPPER));
    }

    public void addToGroup(String groupName) {
        waits.waitForElementVisibility(groupFromList);
        selectElementByVisibleText(groupFromList, groupName);
        addGroupToUserArrow.click();
        saveButton.click();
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
}