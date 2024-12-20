package com.netreveal.pages.menuItems.administration.queuingAndRouting;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class ManageExpressionPage extends CommonNetRevealPage<ManageExpressionPage> {

    @FindBy(xpath = "//a[contains(@title, 'Add new expression')]")
    private WebElement addNewExpressionButton;

    //Create new expression popup
    @FindBy(xpath = "//input[contains(@type, 'text') and contains(@id, 'create_new_expression')]")
    private WebElement expressionNameTextField;

    @FindBy(xpath = "//textarea[contains(@id, 'description')]")
    private WebElement descriptionTextField;

    @FindBy(xpath = "//select[contains(@id, 'wqr_create_new_expression_section')]")
    private WebElement entityDropdown;

    @FindBy(xpath = "//a[contains(@id, 'save')]")
    private WebElement saveButtonAddExpression;

    //Editing expression
    @FindBy(xpath = "//a[contains(@title, 'Add Row')]")
    private WebElement addRowButton;

    @FindBy(xpath = "//select[contains(@name, 'EXPR_FIELD_ID')]")
    private WebElement fieldDropdown;

    @FindBy(xpath = "//select[contains(@name, 'EXPR_OPERATOR_SET_TYPE')]")
    private WebElement operatorSetDropdown;

    //has to be '=' due to operatorSetDropdown
    @FindBy(xpath = "//select[@name='EXPR_OPERATOR']")
    private WebElement operatorDropdown;

    @FindBy(xpath = "//a[contains(@data-cspid, 'save_wqr_logical_expression_part_add_section')]")
    private WebElement saveButtonAddRow;

    //Main page
    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "//input[contains(@name, 'EXPR_OPERAND')]")
    private WebElement valueTextField;

    @FindBy(xpath = "//select[contains(@name, 'EXPR_OPERAND')]")
    private WebElement valueDropdown;

    @FindBy(xpath = "//a[contains(@id, 'submitListButton')]")
    private WebElement saveButtonBuildExpression;

    public static ManageExpressionPage initManageExpressionPage() {
        return new ManageExpressionPage().get();
    }

    public void addNewExpression(List<Map<String, String>> mapList) {
        //Adding new expression
        waits.waitForElementToBeClickableAndClick(addNewExpressionButton);
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field.toLowerCase()) {
                    case "expression name":
                        waits.waitForElementVisibility(expressionNameTextField);
                        utils.fillTextField(expressionNameTextField, value);
                        break;
                    case "description":
                        waits.waitForElementVisibility(descriptionTextField);
                        utils.fillTextField(descriptionTextField, value);
                        break;
                    case "entity":
                        waits.waitForElementVisibility(entityDropdown);
                        utils.chooseValueFromSelectDropdown(entityDropdown, value);
                        waits.waitForElementToBeClickableAndClick(saveButtonAddExpression);
                        //Editing expression
                        waits.waitForElementToBeClickableAndClick(addRowButton);
                        break;
                    case "field":
                        waits.waitForElementVisibility(fieldDropdown);
                        utils.chooseValueFromSelectDropdown(fieldDropdown, value);
                        break;
                    case "operator set":
                        waits.waitForElementVisibility(operatorSetDropdown);
                        utils.chooseValueFromSelectDropdown(operatorSetDropdown, value);
                        break;
                    case "operator":
                        waits.waitForElementVisibility(operatorDropdown);
                        utils.chooseValueFromSelectDropdown(operatorDropdown, value);
                        waits.waitForElementToBeClickableAndClick(saveButtonAddRow);
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void addNewExpressionWithoutSavingAddingRow(List<Map<String, String>> mapList) {
        //Adding new expression
        waits.waitForElementToBeClickableAndClick(addNewExpressionButton);
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field.toLowerCase()) {
                    case "expression name":
                        waits.waitForElementVisibility(expressionNameTextField);
                        utils.fillTextField(expressionNameTextField, value);
                        break;
                    case "description":
                        waits.waitForElementVisibility(descriptionTextField);
                        utils.fillTextField(descriptionTextField, value);
                        break;
                    case "entity":
                        waits.waitForElementVisibility(entityDropdown);
                        utils.chooseValueFromSelectDropdown(entityDropdown, value);
                        waits.waitForElementToBeClickableAndClick(saveButtonAddExpression);
                        //Editing expression
                        waits.waitForElementToBeClickableAndClick(addRowButton);
                        break;
                    case "field":
                        waits.waitForElementVisibility(fieldDropdown);
                        utils.chooseValueFromSelectDropdown(fieldDropdown, value);
                        break;
                    case "operator set":
                        waits.waitForElementVisibility(operatorSetDropdown);
                        utils.chooseValueFromSelectDropdown(operatorSetDropdown, value);
                        break;
                    case "operator":
                        waits.waitForElementVisibility(operatorDropdown);
                        utils.chooseValueFromSelectDropdown(operatorDropdown, value);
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

    public void addValueToExpression(String value) {
        try {
            waits.waitForElementVisibility(valueTextField);
            utils.fillTextField(valueTextField, value);
        } catch (NoSuchElementException | TimeoutException e) {
            waits.waitForElementVisibility(valueDropdown);
            utils.chooseValueFromSelectDropdown(valueDropdown, value);
        }

    }

    public void clickButtonSaveForBuildExpression() {
        waits.waitForElementToBeClickableAndClick(saveButtonBuildExpression);
    }
}
