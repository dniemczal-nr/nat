package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.MatchExclusionRule;
import com.netreveal.support.pages.MatchExclusionRuleSet;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class MatchExclusionRulesPage extends CommonNetRevealPage<MatchExclusionRulesPage> {
    @FindBy(xpath = "//span[contains(@id,'SYSWLMAP_Rule_ListSYSWLMAP_AddRule')]")
    private WebElement addNewRuleButton;

    @FindBy(xpath = "//select[@id='SYSWLMAP_Rule_Add_Popup__LIST_ID']")
    private WebElement addNewRuleList;

    @FindBy(xpath = "//input[@id='SYSWLMAP_Rule_Add_Popup__SYSWLMAP_AddRule_ListEntityId']")
    private WebElement addNewRuleListEntityId;

    @FindBy(xpath = "//select[@id='SYSWLMAP_Rule_Add_Popup__LIST_INDEX_ID']")
    private WebElement addNewRuleListIndex;

    @FindBy(xpath = "//input[@id='SYSWLMAP_Rule_Add_Popup__SYSWLMAP_AddRule_MatchExclusionTerm']")
    private WebElement addNewRuleMatchExclusionTerm;

    @FindBy(xpath = "//input[@id='SYSWLMAP_Rule_Add_Popup__SYSWLMAP_AddRule_Name']")
    private WebElement addNewRuleName;

    @FindBy(xpath = "//span[contains(@id,'SYSWLMAP_Ruleset_ListSYSWLMAP_Add_Ruleset')]")
    private WebElement addNewRuleSetButton;

    @FindBy(xpath = "//textarea[@id='SYSWLMAP_Ruleset_Add_Popup__SYSWLMAP_Ruleset_Description_New']")
    private WebElement addNewRuleSetDescription;

    @FindBy(xpath = "//select[@id='SYSWLMAP_Ruleset_Add_Popup__DOMAIN_ID_NEW']")
    private WebElement addNewRuleSetDomain;

    @FindBy(xpath = "//select[@id='SYSWLMAP_Ruleset_Add_Popup__RULESET_ENABLED_NEW']")
    private WebElement addNewRuleSetEnabled;

    @FindBy(xpath = "//input[@id='SYSWLMAP_Ruleset_Add_Popup__SYSWLMAP_Ruleset_Name_New']")
    private WebElement addNewRuleSetName;

    @FindBy(xpath = "//select[@id='SYSWLMAP_Ruleset_Add_Popup__ORGUNIT_ID_NEW']")
    private WebElement addNewRuleSetOrgUnit;

    @FindBy(xpath = "//input[@id='SYSWLMAP_Rule_Add_Popup__SYSWLMAP_AddRule_WatchlistExpression']")
    private WebElement addNewRuleWatchlistExpression;

    @FindBy(xpath = "//select[contains(@id, 'DATA_SOURCE_ID')]")
    private WebElement editRuleDataSource;

    @FindBy(xpath = "//select[contains(@id, 'DATA_SOURCE_FIELD_ID')]")
    private WebElement editRuleDataSourceField;

    @FindBy(xpath = "//textarea[contains(@id, 'Rule_Description')]")
    private WebElement editRuleDescription;

    @FindBy(xpath = "//input[contains(@id, 'Rule_Enabled') and @type='checkbox']")
    private WebElement editRuleEnabledCheckbox;

    @FindBy(xpath = "//input[contains(@id, 'Rule_Name_Edit')]")
    private WebElement editRuleName;

    @FindBy(xpath = "//textarea[@id='SYSWLMAP_Ruleset_Edit_Popup__SYSWLMAP_Ruleset_Description_New']")
    private WebElement editRuleSetDescription;

    @FindBy(xpath = "//select[@id='SYSWLMAP_Ruleset_Edit_Popup__DOMAIN_ID_NEW']")
    private WebElement editRuleSetDomain;

    @FindBy(xpath = "//select[@id='SYSWLMAP_Ruleset_Edit_Popup__RULESET_ENABLED_NEW']")
    private WebElement editRuleSetEnabled;

    @FindBy(xpath = "//input[@id='SYSWLMAP_Ruleset_Edit_Popup__SYSWLMAP_Ruleset_Name_New']")
    private WebElement editRuleSetName;

    @FindBy(xpath = "//select[@id='SYSWLMAP_Ruleset_Edit_Popup__ORGUNIT_ID_NEW']")
    private WebElement editRuleSetOrgUnit;

    @FindBy(xpath = "//a[contains(@title, 'Go To Next Page')]")
    private WebElement nextRuleSetButton;

    @FindBy(id = "load")
    private WebElement processingField;

    @FindBy(xpath = "//table[contains(@id, 'SYSWLMAP_Ruleset_List')]//tbody")
    private WebElement ruleSetsTable;

    @FindBy(xpath = "//table[@id=\"SYSWLMAP_Rule_List_interactiveListTable\"]/tbody")
    private WebElement rulesTableBody;

    @FindBy(xpath = "//table[@id=\"SYSWLMAP_Rule_List_interactiveListTable\"]//thead//tr[@role='row']")
    private WebElement rulesTableHead;

    @FindBy(xpath = "//select[contains(@id, 'SAVE_ACTION')]")
    private WebElement saveActionField;

    @FindBy(xpath = "//a[@id='Save']//span[@id='Save_spanicon']")
    private WebElement saveButton;

    @FindBy(id = "screenPopupContainer")
    private WebElement screenPopupContainer;

    @FindBy(xpath = "//img[contains(@alt, 'Unlock')]")
    private WebElement startUnlockingConfigurationIcon;

    @FindBy(xpath = "//span[text()='Unlock']")
    private WebElement unlockButton;

    @FindBy(xpath = "//input[contains(@id, 'Rule_Name_filter')]")
    private WebElement ruleNameFilterField;

    public static MatchExclusionRulesPage initMatchExclusionRulesPage() {
        return new MatchExclusionRulesPage().get();
    }

    public void selectRuleSetByName(String name) {
        waitForProcessingToFinish();
        waits.waitForElementVisibility(ruleSetsTable);
        List<WebElement> tableRows = ruleSetsTable.findElements(By.xpath(".//tr"));
        for (int i = 1; i < tableRows.size(); i++) {
            if (tableRows.get(i).findElement(By.xpath(".//td[2]")).getText().equals(name)) {
                tableRows.get(i).findElement(By.xpath(".//td[1]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextRuleSetButton.click();
                waitForProcessingToFinish();
                waits.waitForElementVisibility(By.xpath(
                        "//div[@id='SYSWLMAP_Ruleset_List' and @style='opacity: 1;']"));
                tableRows = ruleSetsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    private void waitForProcessingToFinish() {
        try {
            waits.waitForElementVisibility(processingField, 10);
            waits.waitForElementInvisibility(processingField);
        } catch (Exception ignored) {
        }
    }

    public void createNewRuleSet(MatchExclusionRuleSet matchExclusionRuleSet) {
        if (utils.isElementPresent(startUnlockingConfigurationIcon)) {
            startUnlockingConfigurationIcon.click();
            waits.waitForElementToBeClickableAndClick(unlockButton);
        }
        waits.waitForElementToBeClickableAndClick(addNewRuleSetButton);
        fillNewRuleSetForm(matchExclusionRuleSet);
        saveButton.click();
    }

    private void fillNewRuleSetForm(MatchExclusionRuleSet matchExclusionRuleSet) {
        waits.waitForElementToBeClickable(addNewRuleSetName);
        addNewRuleSetName.sendKeys(matchExclusionRuleSet.getName());
        addNewRuleSetDescription.sendKeys(matchExclusionRuleSet.getDescription());
        utils.selectElementByVisibleText(addNewRuleSetOrgUnit, matchExclusionRuleSet.getOrgUnit());
        utils.selectElementByVisibleText(addNewRuleSetDomain, matchExclusionRuleSet.getDomain());
        utils.selectElementByVisibleText(addNewRuleSetEnabled, matchExclusionRuleSet.getEnabled());
    }

    /**
     * */
    public void editRuleSet(MatchExclusionRuleSet matchExclusionRuleSet) {
        waitForProcessingToFinish();
        waits.waitForElementVisibility(ruleSetsTable);
        List<WebElement> tableRows = ruleSetsTable.findElements(By.xpath(".//tr"));
        for (int i = 1; i < tableRows.size(); i++) {
            if (tableRows.get(i).findElement(By.xpath(".//td[2]")).getText().equals(
                    matchExclusionRuleSet.getName())) {
                tableRows.get(i).findElement(By.xpath(".//td[7]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextRuleSetButton.click();
                waitForProcessingToFinish();
                waits.waitForElementVisibility(ruleSetsTable);
                waits.waitForElementVisibility(
                        By.xpath("//div[@id='SYSWLMAP_Ruleset_List' and @style='opacity: 1;']"));
                tableRows = ruleSetsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
        fillEditRuleSetForm(matchExclusionRuleSet);
        saveButton.click();
    }


    private void fillEditRuleSetForm(MatchExclusionRuleSet matchExclusionRuleSet) {
        waits.waitForElementToBeClickable(editRuleSetName);
        editRuleSetName.clear();
        editRuleSetName.sendKeys(matchExclusionRuleSet.getName());
        editRuleSetDescription.clear();
        editRuleSetDescription.sendKeys(matchExclusionRuleSet.getDescription());
        utils.selectElementByVisibleText(editRuleSetOrgUnit, matchExclusionRuleSet.getOrgUnit());
        utils.selectElementByVisibleText(editRuleSetDomain, matchExclusionRuleSet.getDomain());
        utils.selectElementByVisibleText(editRuleSetEnabled, matchExclusionRuleSet.getEnabled());
    }

    public void createNewRule(MatchExclusionRule matchExclusionRule) {
        waits.waitForElementToBeClickableAndClick(addNewRuleButton);
        fillNewRuleForm(matchExclusionRule);
        saveButton.click();
    }

    private void fillNewRuleForm(MatchExclusionRule matchExclusionRule) {
        waits.waitForElementToBeClickable(addNewRuleName);
        addNewRuleName.sendKeys(matchExclusionRule.getName());
        addNewRuleMatchExclusionTerm.sendKeys(matchExclusionRule.getMatchExclusionTerm());
        utils.selectElementByVisibleText(addNewRuleList, matchExclusionRule.getList());
        utils.selectElementByVisibleText(addNewRuleListIndex, matchExclusionRule.getListIndex());
        addNewRuleListEntityId.sendKeys(matchExclusionRule.getListEntityId());
        addNewRuleWatchlistExpression.sendKeys(matchExclusionRule.getWatchlistExpression());
    }

    public List<Map<String, String>> getCommonRowsInMatchExclusionRuleSetTable(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(ruleSetsTable);
        List<Map<String, String>> matchesTable = utils.getMapsFromTable(ruleSetsTable,
                ruleSetsTable.findElement(By.xpath(".//tr[contains(@id,'HeaderRow')]")));
        while (utils.isElementPresent(nextRuleSetButton)) {
            nextRuleSetButton.click();
            utils.waitForTableProcessingToFinish();
            waits.waitForElementVisibility(ruleSetsTable);
            waits.waitForElementVisibility(
                    By.xpath("//div[@id='SYSWLMAP_Ruleset_List' and @style='opacity: 1;']"));
            matchesTable.addAll(utils.getMapsFromTable(ruleSetsTable,
                    ruleSetsTable.findElement(By.xpath(".//tr[contains(@id,'HeaderRow')]"))));
        }
        return utils.getCommonRowsFromTwoMapLists(matchesTable, expected);
    }

    public void editRule(MatchExclusionRule matchExclusionRule) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//td[contains(@class, 'RULE_ID')]//a"));
        waits.waitForElementToBeClickable(editRuleName);
        editRuleName.sendKeys(matchExclusionRule.getName());
        editRuleDescription.sendKeys(matchExclusionRule.getDescription());
        utils.selectElementByVisibleText(editRuleDataSource, matchExclusionRule.getDataSource());
        utils.selectElementByVisibleText(editRuleDataSourceField, matchExclusionRule.getDataSourceField());
        utils.selectElementByVisibleText(saveActionField, matchExclusionRule.getSaveAction());
        saveButton.click();
    }

    public List<Map<String, String>> getCommonRowsInMatchExclusionRuleTable(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(rulesTableBody);
        waits.waitForElementVisibility(rulesTableHead);
        List<Map<String, String>> matchesTable = utils.getMapsFromTable(rulesTableBody, rulesTableHead);
        return utils.getCommonRowsFromTwoMapLists(matchesTable, expected);
    }

    public void openRuleWithName(String name) {
        waits.waitForElementVisibility(rulesTableBody);
        utils.fillTextField(ruleNameFilterField, name);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(By.xpath("//td[contains(@class, 'RULE_ID')]//a"));
    }
}