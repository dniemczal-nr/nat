package com.netreveal.pages.menuItems.watchlistManager.Lists;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Map;

public class ListsPage extends CommonNetRevealPage<ListsPage> {

    public static ListsPage initListsPage() {
        return new ListsPage().get();
    }

    // XPath templates for List Groups table columns
    public static final String XPATH_PATTERN_COLUMN = "//td[contains(@class,'%s')]//textarea[contains(normalize-space(.), \"%s\")]";
    public static final String XPATH_DEFAULT_COLUMN = "//td[contains(@class,'%s')]//span[contains(normalize-space(.), \"%s\")]";

    @FindBy(xpath = "//select[contains(@name,'LOAD_METHOD')]")
    private WebElement loadMethodDropdown;

    @FindBy(xpath = "//table[@id='sys_wlm_section_ListGroupListing_listTable']")
    private WebElement listGroupTable;

    @FindBy(xpath = "//a[@id='sys_wlm_section_ListGroupListingsys_wlm_button_CreateStdListGroup1']")
    private WebElement createStdListGroupButton;

    @FindBy(xpath = "//a[@id='sys_wlm_section_ListGroupListingsys_wlm_button_CreatePatternListGroup2']")
    private WebElement createPatternListGroupButton;

    @FindBy(xpath = "//th[@class='cell_sys_wlm_field_ListGroupID']")
    private WebElement listGroupIdHeader;

    @FindBy(xpath = "//th[@class='cell_sys_wlm_field_ListGroupDefinitionName']")
    private WebElement listGroupNameHeader;

    @FindBy(xpath = "//th[@class='cell_sys_wlm_field_ListGroupPattern']")
    private WebElement patternHeader;

    @FindBy(xpath = "//th[@class='cell_sys_wlm_field_EditListGroup']")
    private WebElement editHeader;

    @FindBy(xpath = "//th[@class='cell_sys_wlm_field_DeleteListGroup']")
    private WebElement deleteHeader;

    @FindBy(id = "SYSWLMAP_Metrics_ToolbarSYSWLMAP_Menu_WLMLists10")
    private WebElement wlmListsButton;

    @FindBy(id = "SYSWLMAP_Metrics_ToolbarSYSWLMAP_NavButton_WLMStandardListsSYSWLMAP_Menu_WLMLists10")
    private WebElement standardListsButton;

    @FindBy(id = "SYSWLMAP_Metrics_ToolbarSYSWLMAP_NavButton_WLMWCLists_DetailSYSWLMAP_Menu_WLMLists20")
    private WebElement worldcheckButton;

    @FindBy(id = "SYSWLMAP_Metrics_ToolbarSYSWLMAP_NavButton_WLMDJListsSYSWLMAP_Menu_WLMLists30")
    private WebElement dowJonesPfaButton;

    @FindBy(id = "SYSWLMAP_Metrics_ToolbarSYSWLMAP_NavButton_WLMAccuityListsSYSWLMAP_Menu_WLMLists40")
    private WebElement accuityButton;

    @FindBy(id = "SYSWLMAP_Metrics_ToolbarSYSWLMAP_NavButton_WLMListMetrics20")
    private WebElement wlmListMetricsButton;

    @FindBy(id = "SYSWLMAP_Metrics_ToolbarSYSWLMAP_NavButton_WLMIndexesMetrics30")
    private WebElement wlmIndexesMetricsButton;

    public void passListFileUsingChooseFileButton(String fileLocalPath) {
        utils.passFileUsingChooseFileButton("//input[contains(@name,'FILE_PATH')]", fileLocalPath);
    }

    public void chooseListLoadMethod(String methodName) {
        utils.chooseValueFromSelectDropdown(loadMethodDropdown, methodName);
    }

    // Helper methods for extracted elements
    public void clickCreateStdListGroup() {
        createStdListGroupButton.click();
    }

    public void clickCreatePatternListGroup() {
        createPatternListGroupButton.click();
    }

    public WebElement getListGroupTable() {
        return listGroupTable;
    }

    public WebElement getListGroupIdHeader() {
        return listGroupIdHeader;
    }

    public WebElement getListGroupNameHeader() {
        return listGroupNameHeader;
    }

    public WebElement getPatternHeader() {
        return patternHeader;
    }

    public WebElement getEditHeader() {
        return editHeader;
    }

    public WebElement getDeleteHeader() {
        return deleteHeader;
    }

    // Helper methods for new elements
    public void clickWlmLists() {
        wlmListsButton.click();
    }

    public void clickStandardLists() {
        standardListsButton.click();
    }

    public void clickWorldcheck() {
        worldcheckButton.click();
    }

    public void clickDowJonesPfa() {
        dowJonesPfaButton.click();
    }

    public void clickAccuity() {
        accuityButton.click();
    }

    public void clickWlmListMetrics() {
        wlmListMetricsButton.click();
    }

    public void clickWlmIndexesMetrics() {
        wlmIndexesMetricsButton.click();
    }

    /**
     * Parses a comma-separated key:value string into a map.
     * Example: "key1:val1,key2:val2" -> {key1=val1, key2=val2}
     */
    public Map<String, String> parseKeyValueString(String sMap) {
        Map<String, String> fieldsValues = new java.util.HashMap<>();
        if (sMap == null || sMap.trim().isEmpty()) {
            return fieldsValues;
        }
        for (String pair : sMap.split(",")) {
            String[] kv = pair.split(":", 2);
            if (kv.length == 2) {
                fieldsValues.put(kv[0].trim(), kv[1].trim());
            }
        }
        return fieldsValues;
    }

    /**
     * Maps human-readable column names to their actual class names in the List Groups table.
     */
    public String getColumnClassByName(String columnName) {
        switch (columnName.trim()) {
            case "List Group Name":
                return "cell_sys_wlm_field_ListGroupDefinitionName";
            case "Pattern":
                return "cell_sys_wlm_field_ListGroupPattern";
            // Add more mappings as needed
            default:
                throw new IllegalArgumentException("Unknown column name: " + columnName);
        }
    }

    /**
     * Returns the correct XPath for searching a value in the List Groups table, depending on column type.
     */
    public String getListGroupsTableXpath(String columnClass, String value) {
        if ("cell_sys_wlm_field_ListGroupPattern".equals(columnClass)) {
            // Pattern column uses textarea
            return String.format(XPATH_PATTERN_COLUMN, columnClass, value);
        } else {
            // Other columns use span
            return String.format(XPATH_DEFAULT_COLUMN, columnClass, value);
        }
    }
}