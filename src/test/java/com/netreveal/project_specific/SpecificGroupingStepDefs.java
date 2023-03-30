package com.netreveal.project_specific;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.glue.DatabaseStepDefs;
import com.netreveal.glue.GenericStepDefs;
import com.netreveal.support.Utils;
import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.testng.Assert;

/**
 * <h1>Handle all generic steps in BEAST</h1>
 * The SpecificGenericStepDefs implements generic Gherkin steps to build AT scenarios. Steps mimic the user-app
 * interaction.
 *
 * <h2>List of steps </h2>
 * <table border="1">
 * <caption>
 * Implemented business workflow steps
 * </caption>
 * <thead>
 * <tr>
 * <th>Area</th>
 * <th>Test Steps</th>
 * </tr>
 * </thead>
 * <tbody style="text-align: left">
 * <tr>
 * <th>
 * Generic
 * </th>
 * <th>
 * <ol>
 * <li
 * >{@link #iCreateNewCase(String name, String description, String type, String organizationUnit, String risk)      I
 * create new Case with name: "([^"]*)", description: "([^"]*)", type: "([^"]*)", Organization Unit: "([^"]*)" and
 * risk: "([^"]*)"$
 * </ol>
 * </th>
 * </tr>
 * <tr>
 * <th>
 * Predefined actions
 * </th>
 * <th>
 * <ol>
 * </ol>
 * </th>
 * </tr>
 * </tbody>
 * </table>
 *
 * <p>
 * The replacement container works in the same way as on screens or workflows. It allows to store and pass values
 * between steps by variables. To refer to the variable, put its name into square brackets.
 * In all parameters where the value is used e.g alert identifier: <strong>CDD2018122400001</strong>, we can use the
 * variable name <strong>[ALERT_IDENTIFIER]</strong>. It's name is stored in the replacement container.
 * The variable must be created/stored first in any previous step
 * </p>
 *
 * @author BAE Systems (Anna Rybacka-Kieruj)
 * @version 1.0 for APPS 4.8
 * @since 04 Jun 2020
 */

public class SpecificGroupingStepDefs extends BasePage<SpecificGroupingStepDefs> {

    private final GenericStepDefs genericStep;
    private final DatabaseStepDefs dbSteps;

    public SpecificGroupingStepDefs(Utils utils, DatabaseStepDefs dbSteps) {
        this.genericStep = new GenericStepDefs(utils);
        this.dbSteps = dbSteps;
    }


    /**
     * I Create new Case [8.0(NR)]
     *
     * @param name e.g. name="Case_1234"
     * @param description e.g. description="Case for Automated test"
     * @param type e.g. type="AML"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @param risk e.g. risk="Low"
     * @throws Throwable exception
     */
    @And("^I create new Case with name: \"([^\"]*)\", description: \"([^\"]*)\", type: \"([^\"]*)\", Organization "
            + "Unit: \"([^\"]*)\" and risk: \"([^\"]*)\"$")
    public void iCreateNewCase(String name, String description, String type, String organizationUnit, String risk)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("My Work->My Cases->Create Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(name, "CASE_NAME");
        genericStep.iEnterValueToTextField(description, "CASE_DESCRIPTION");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGANIZATION_UNIT");
        genericStep.iClickButtonWithLabel("Continue");
        genericStep.iSelectValueFromDropdownListWithName(risk, "CASE_RISK");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * Scheme
     *
     * @param tmpDesc e.g. tmpDesc="Case for Automated test"
     * @param tmpType e.g. tmpType="AML"
     * @param tmpOrgUnit e.g. tmpOrgUnit="DNB Bank Norway"
     * @throws Throwable exception
     */
    @And("^I do sth with desc: \"([^\"]*)\", type: \"([^\"]*)\", Organization Unit: \"([^\"]*)\"$")
    public void iCreateScheme(String tmpDesc, String tmpType, String tmpOrgUnit) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen(
                "Menu1->Menu2->Menu3"); //Menu1 = "My Work", Menu2 = "My Cases", Menu3 = "Create AML Case"
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(tmpDesc, "FIELD_NAME"); //FIELD_NAME = "CASE_DESCRIPTION"
        genericStep.iSelectValueFromDropdownListWithName(tmpType, "LIST_NAME"); //LIST_NAME = "DOMAIN_ID"
        genericStep.iSelectValueFromDropdownListWithName(tmpOrgUnit, "LIST_NAME"); //LIST_NAME = "ORGANIZATION_UNIT"
        genericStep.iClickButtonWithLabel("Button"); //Button = "Save"
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It runs rescore on currently selected customer
     *
     * @throws Throwable exception
     */
    @And("^I run rescore on current customer$")
    public void iRunRescoreOnCurrentCustomer() throws Throwable {
        genericStep.iClickOnTabWithLabel("CDD Risk");
        // Check current number of rows (before run Rescore)
        String sectionName = "Customer CDD Risk History";
        WebElement section = genericStep.utils.getSectionByName(sectionName);
        By xpath = By.xpath(genericStep.utils.getLocatorPropValue("XPATH_TABLE_ROWS"));
        genericStep.utils.waitForElementVisibility(xpath);
        int numberOfRowsBeforeRescore = section.findElements(xpath).size();
        int numberOfRowsAfterRescore = -1;
        // Run score
        genericStep.iClickOnTabWithLabel("Rescore");
        genericStep.iEnterValueToPopUpTextField("AT Comment", "COMMENTS");
        genericStep.iClickButtonWithLabelinPopup("Submit");

        int maxNumberOfTry = 10;

        for (int i = 0; i < maxNumberOfTry; i++) {
            genericStep.iWaitHereForSeconds("10");
            genericStep.iClickIconButtonWithHint("[Alt+R] Refresh");
            section = genericStep.utils.getSectionByName(sectionName);
            genericStep.utils.waitForElementVisibility(xpath);
            numberOfRowsAfterRescore = section.findElements(xpath).size();

            if (numberOfRowsAfterRescore >= numberOfRowsBeforeRescore) {
                break;
            }
        }

        if (numberOfRowsAfterRescore < numberOfRowsBeforeRescore + 1) {
            Assert.fail("It seems that rescore did not calculate new score for the customers.\n"
                    + "Please check configuration and increase number of timeout if needed.");
        }

    }

    /**
     * It runs rescore on currently selected customer
     *
     * @throws Throwable exception
     */
    @And("^I run close active CDD alert and run rescore on customer: \"([^\"]*)\"$")
    public void iManuallyCloseCDDAlertAndRunRescore(String customerID) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Back Office->Subjects->Customers");
        genericStep.iEnterValueToTextField(genericStep.utils.getOrConvertValue(customerID), "CUSTOMER_SOURCE_REF_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CUSTOMER_NAME", "Matching Customers");


        dbSteps.iRunUpdateQuery("UPDATE ALERT_HEADER " + "SET ww_status_code = 'S_CDD_AL_003', "
                + "ww_status_id = (SELECT id FROM WORKFLOW_STATUSES WHERE code = 'S_CDD_AL_003'), "
                + "ww_status_active_flag = 'N', " + "is_open = 'N' " + "WHERE customer_id = '" + genericStep.utils
                .getOrConvertValue(customerID) + "' AND alert_identifier LIKE 'CDD%'");

        dbSteps.iRunUpdateQuery("UPDATE WORKFLOW_WORKITEM " + "SET status_code = 'S_CDD_AL_003', "
                + "status_id = (SELECT id FROM WORKFLOW_STATUSES WHERE code = 'S_CDD_AL_003') "
                + "WHERE entity_name = 'SM Alert' "
                + "AND entity_key = (SELECT alert_key FROM ALERT_HEADER WHERE customer_id = '" + genericStep.utils
                .getOrConvertValue(customerID) + "' AND alert_identifier LIKE 'CDD%')");

        iRunRescoreOnCurrentCustomer();
    }


}
