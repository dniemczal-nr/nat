package com.netreveal.pages.menuItems.administration.queuingAndRouting;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class ManageQueuesPage extends CommonNetRevealPage<ManageQueuesPage> {

    //new queue
    @FindBy(xpath = "//a[contains(@title, 'Create Queue')]")
    private WebElement createQueueButton;

    @FindBy(xpath = "//input[contains(@type, 'text') and contains(@id, 'new_queue_section__wqr_queue_name_field')]")
    private WebElement queueNameField;

    @FindBy(xpath = "//textarea[contains(@name, 'DESCRIPTION')]")
    private WebElement descriptionTextField;

    @FindBy(xpath = "//select[contains(@id, 'new_queue_section__CM_ENTITY_ID')]")
    private WebElement entityDropdown;

    @FindBy(xpath = "//select[contains(@id, 'new_queue_section__DOMAIN_ID')]")
    private WebElement typeSubtypeDropdown;

    @FindBy(xpath = "//select[contains(@id, 'new_queue_section__WF_LOGICAL_EXPRESSION_ID')]")
    private WebElement expressionDropdown;

    @FindBy(xpath = "//a[contains(@id, 'save')]")
    private WebElement saveButton;

    //Main page
    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    public static ManageQueuesPage initManageQueuesPage() {
        return new ManageQueuesPage().get();
    }

    public void createNewQueue(List<Map<String, String>> mapList) {
        waits.waitForElementToBeClickableAndClick(createQueueButton);
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field.toLowerCase()) {
                    case "queue name":
                        waits.waitForElementVisibility(queueNameField);
                        utils.fillTextField(queueNameField, value);
                        break;
                    case "description":
                        waits.waitForElementVisibility(descriptionTextField);
                        utils.fillTextField(descriptionTextField, value);
                        break;
                    case "entity":
                        waits.waitForElementVisibility(entityDropdown);
                        utils.chooseValueFromSelectDropdown(entityDropdown, value);
                        break;
                    case "type/sub-type":
                        waits.waitForElementVisibility(typeSubtypeDropdown);
                        utils.chooseValueFromSelectDropdown(typeSubtypeDropdown, value);
                        break;
                    case "expression":
                        waits.waitForElementVisibility(expressionDropdown);
                        utils.chooseValueFromSelectDropdown(expressionDropdown, value);
                        waits.waitForElementToBeClickableAndClick(saveButton);
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void seeNoRowsFoundLabel() {
        waits.waitForElementVisibility(noRowsFoundLabel);
    }
}
