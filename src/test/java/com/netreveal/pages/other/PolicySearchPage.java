package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.PolicySearch;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class PolicySearchPage extends CommonNetRevealPage<PolicySearchPage> {
    public static PolicySearchPage initPolicySearchPage() {
        return new PolicySearchPage().get();
    }

    @FindBy(xpath = "//input[contains(@id, 'SearchPolicyPolicyNumber')]")
    private WebElement policyNumber;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id, 'SearchPolicyIntermediaryNumber')]")
    private WebElement agentNumber;

    @FindBy(xpath = "//input[contains(@id, 'SearchPolicyInceptionDate')]")
    private WebElement inceptionDate;

    @FindBy(xpath = "//select[contains(@id, 'PRODUCT_SOURCE')]")
    private WebElement productName;

    @FindBy(xpath = "//select[contains(@id, 'POLICY_STATUS_CODE')]")
    private WebElement policyStatus;

    @FindBy(xpath = "//input[contains(@id, 'SearchPolicyPolicyAddress')]")
    private WebElement policyAddress;

    @FindBy(xpath = "//input[contains(@id, 'SearchPolicySurrenderDate__FROM')]")
    private WebElement surrenderDateFrom;

    @FindBy(xpath = "//input[contains(@id, 'SearchPolicySurrenderDate__TO')]")
    private WebElement surrenderDateTo;

    @FindBy(xpath = "//input[contains(@id, 'SearchPolicyIntermediaryName')]")
    private WebElement agentName;

    @FindBy(xpath = "//input[contains(@id, 'SearchPolicyBrokerAddress')]")
    private WebElement intermediaryAddress;

    @FindBy(xpath = "(//tr[@role = 'row' and @class]/child::td/a)[1]")
    private WebElement policyFromFirstRow;

    public void iOpenPolicyDetailsOfFirstPolicyFromList() {
        waits.waitForElementToBeClickableAndClick(policyFromFirstRow);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void iOpenDetailsOfPolicyFetchedFromDatabase(String policyId) {
        waits.waitForElementVisibility(policyNumber);
        policyNumber.clear();
        policyNumber.sendKeys(policyId);
        searchButton.click();
        iOpenPolicyDetailsOfFirstPolicyFromList();
    }

    /**
     * @param policySearch - separate object of Policy Search
     * @param mapList - mapping list
     */
    public void fillPolicySearchFields(PolicySearch policySearch, List<Map<String, String>> mapList) {
        expandAllCollapsedElementsOnPage();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Policy Number":
                        waits.waitForElementVisibility(policyNumber);
                        policyNumber.clear();
                        policyNumber.sendKeys(policySearch.getPolicyNumber());
                        break;
                    case "Agent / Broker Number":
                        waits.waitForElementVisibility(agentNumber);
                        agentNumber.clear();
                        agentNumber.sendKeys(policySearch.getAgentNumber());
                        break;
                    case "Inception date":
                        waits.waitForElementVisibility(inceptionDate);
                        inceptionDate.clear();
                        inceptionDate.sendKeys(policySearch.getInceptionDate());
                        break;
                    case "Product Name":
                        waits.waitForElementVisibility(productName);
                        utils.selectElementByVisibleText(productName, policySearch.getProductName());
                        break;
                    case "Policy Status":
                        waits.waitForElementVisibility(policyStatus);
                        utils.selectElementByVisibleText(policyStatus, policySearch.getPolicyStatus());
                        break;
                    case "Policy Address":
                        waits.waitForElementVisibility(policyAddress);
                        policyAddress.clear();
                        policyAddress.sendKeys(policySearch.getPolicyAddress());
                        break;
                    case "Surrender Date From":
                        waits.waitForElementVisibility(surrenderDateFrom);
                        surrenderDateFrom.clear();
                        surrenderDateFrom.sendKeys(policySearch.getSurrenderDateFrom());
                        break;
                    case "Surrender Date To":
                        waits.waitForElementVisibility(surrenderDateTo);
                        surrenderDateTo.clear();
                        surrenderDateTo.sendKeys(policySearch.getSurrenderDateTo());
                        break;
                    case "Agent / Broker Name":
                        waits.waitForElementVisibility(agentName);
                        agentName.clear();
                        agentName.sendKeys(policySearch.getAgentName());
                        break;
                    case "Intermediary Adress":
                        waits.waitForElementVisibility(intermediaryAddress);
                        intermediaryAddress.clear();
                        intermediaryAddress.sendKeys(policySearch.getIntermediaryAddress());
                        break;
                    default:
                        break;
                }
            }
        }
    }
}