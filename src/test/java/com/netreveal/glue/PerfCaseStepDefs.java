package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.DatabaseConnection;
import com.netreveal.support.Utils;
import io.cucumber.java.en.When;

import java.sql.ResultSet;
import java.sql.Statement;

import static com.google.common.truth.Truth.assertThat;

public class PerfCaseStepDefs extends BasePage<PerfCaseStepDefs> {

    public Utils utils;
    public BusinessWorkflowAmlStepDefs businessWorkflowAmlStepDefs;
    private final GenericStepDefs genericStep;

    public PerfCaseStepDefs(Utils utils, BusinessWorkflowAmlStepDefs businessWorkflowAmlStepDefs) {
        this.utils = utils;
        this.businessWorkflowAmlStepDefs = businessWorkflowAmlStepDefs;
        this.genericStep = new GenericStepDefs(utils);
    }

    //1
    @When("^I create \"(\\d*)\" cases with status AltInn Accepted, \"(\\d*)\" cases per customer "
            + "from database$")
    public void iCreateCasesWithStatusAltInnAcceptedCasesPerCustomerFromDatabase(int iterations, int casesPerCustomer)
            throws Throwable {
        String count = "SELECT COUNT(*) FROM (SELECT DISTINCT CUSTOMER2_ID FROM CUSTOMER_CUSTOMER_LINK\n"
                + "WHERE CUSTOMER1_ID LIKE 'MS%'\n"
                + "AND CUSTOMER1_ID <> CUSTOMER2_ID\n"
                + "AND LINK_TYPE NOT IN ('FAMPEP', 'BUSPEP')\n"
                + "AND CUSTOMER2_ID IN (\n"
                + "SELECT CUSTOMER_ID FROM CUSTOMERS c\n"
                + "WHERE ORGUNIT_CODE LIKE '%NO'\n"
                + "AND CUSTOMER_ID LIKE 'MS%')\n"
                + "ORDER BY CUSTOMER2_ID)\n";
        Statement stm = DatabaseConnection.connection.createStatement();
        ResultSet rsCount = stm.executeQuery(count);
        assertThat(rsCount.next()).isTrue();
        utils.putVariable("COUNT", rsCount.getString("COUNT(*)"));
        String query = "";
        for (int i = 151; i <= iterations; i++) {
            if (i <= Integer.parseInt(utils.getVariable("COUNT"))) {
                query = "select CUSTOMER2_ID CUSTOMER_ID \n"
                        + "  from ( select a.*, rownum rnum\n"
                        + "  from ( SELECT DISTINCT CUSTOMER2_ID FROM CUSTOMER_CUSTOMER_LINK\n"
                        + "WHERE CUSTOMER1_ID LIKE 'MS%'\n"
                        + "AND CUSTOMER1_ID <> CUSTOMER2_ID\n"
                        + "AND LINK_TYPE NOT IN ('FAMPEP', 'BUSPEP')\n"
                        + "AND CUSTOMER2_ID IN (\n"
                        + "SELECT CUSTOMER_ID FROM CUSTOMERS \n"
                        + "WHERE ORGUNIT_CODE LIKE '%NO'\n"
                        + "AND CUSTOMER_ID LIKE 'MS%')\n"
                        + "ORDER BY CUSTOMER2_ID) a\n"
                        + " where rownum <= " + i + " )\n"
                        + " where rnum >= " + i;
            } else {
                query = "select CUSTOMER_ID \n"
                        + "  from ( select a.*, rownum rnum\n"
                        + "  from (SELECT CUSTOMER_ID FROM CUSTOMERS \n"
                        + "WHERE ORGUNIT_CODE LIKE '%NO'\n"
                        + "AND CUSTOMER_ID LIKE 'MS%') a\n"
                        + "where rownum <= " + i + " )\n"
                        + " where rnum >= " + i;
            }
            String orgUnitQuery = "SELECT O.NAME FROM CUSTOMERS C \n"
                    + "INNER JOIN ORGANIZATION_UNITS O\n"
                    + "ON C.ORGUNIT_ID=O.ID\n"
                    + "WHERE c.CUSTOMER_ID = (" + query + ")";
            ResultSet rs = stm.executeQuery(query);
            rs.next();
            utils.putVariable("CUSTOMER_ID", rs.getString("CUSTOMER_ID"));
            ResultSet rsOrgUnit = stm.executeQuery(orgUnitQuery);
            rsOrgUnit.next();
            utils.putVariable("ORG_UNIT", rsOrgUnit.getString("NAME"));
            for (int j = 1; j <= casesPerCustomer; j++) {
                businessWorkflowAmlStepDefs.iCreateNewCaseFromCustomerWithIdByToolbarButton(
                        utils.getVariable("CUSTOMER_ID"), "AML - Suspicious Activity",
                        utils.getVariable("ORG_UNIT"));
                businessWorkflowAmlStepDefs.iClickKeyActionButtonWithLabel("Create Altinn Report");
                genericStep.iSelectValueFromDropdownListWithName("Annet", "MT2_REASON_ID");
                genericStep.iClickButtonWithLabel("Save");
                businessWorkflowAmlStepDefs.iSubmitToAltinn();
            }
        }
    }

    //2
    @When("^I create \"(\\d*)\" cases with status AltInn Accepted, Post Submission Data and \"(\\d*)\" cases "
            + "per customer from database$")
    public void iCreateCasesWithStatusAltInnAcceptedPostSubmissionDataAndCasesPerCustomerFromDatabase(
            int iterations, int casesPerCustomer) throws Throwable {
        String count = "SELECT COUNT(*) FROM (SELECT DISTINCT CUSTOMER2_ID FROM CUSTOMER_CUSTOMER_LINK\n"
                + "WHERE CUSTOMER1_ID LIKE 'MS%'\n"
                + "AND CUSTOMER1_ID <> CUSTOMER2_ID\n"
                + "AND LINK_TYPE NOT IN ('FAMPEP', 'BUSPEP')\n"
                + "AND CUSTOMER2_ID IN (\n"
                + "SELECT CUSTOMER_ID FROM CUSTOMERS c\n"
                + "WHERE ORGUNIT_CODE LIKE '%NO'\n"
                + "AND CUSTOMER_ID LIKE 'MS%')\n"
                + "ORDER BY CUSTOMER2_ID)\n";
        Statement stm = DatabaseConnection.connection.createStatement();
        ResultSet rsCount = stm.executeQuery(count);
        assertThat(rsCount.next()).isTrue();
        utils.putVariable("COUNT", rsCount.getString("COUNT(*)"));
        String query = "";
        for (int i = 1; i <= iterations; i++) {
            if (i <= Integer.parseInt(utils.getVariable("COUNT"))) {
                query = "select CUSTOMER2_ID CUSTOMER_ID \n"
                        + "  from ( select a.*, rownum rnum\n"
                        + "  from ( SELECT DISTINCT CUSTOMER2_ID FROM CUSTOMER_CUSTOMER_LINK\n"
                        + "WHERE CUSTOMER1_ID LIKE 'MS%'\n"
                        + "AND CUSTOMER1_ID <> CUSTOMER2_ID\n"
                        + "AND LINK_TYPE NOT IN ('FAMPEP', 'BUSPEP')\n"
                        + "AND CUSTOMER2_ID IN (\n"
                        + "SELECT CUSTOMER_ID FROM CUSTOMERS \n"
                        + "WHERE ORGUNIT_CODE LIKE '%NO'\n"
                        + "AND CUSTOMER_ID LIKE 'MS%')\n"
                        + "ORDER BY CUSTOMER2_ID) a\n"
                        + " where rownum <= " + i + " )\n"
                        + " where rnum >= " + i;
            } else {
                query = "select CUSTOMER_ID \n"
                        + "  from ( select a.*, rownum rnum\n"
                        + "  from (SELECT CUSTOMER_ID FROM CUSTOMERS \n"
                        + "WHERE ORGUNIT_CODE LIKE '%NO'\n"
                        + "AND CUSTOMER_ID LIKE 'MS%') a\n"
                        + "where rownum <= " + i + " )\n"
                        + " where rnum >= " + i;
            }
            String orgUnitQuery = "SELECT O.NAME FROM CUSTOMERS C \n"
                    + "INNER JOIN ORGANIZATION_UNITS O\n"
                    + "ON C.ORGUNIT_ID=O.ID\n"
                    + "WHERE c.CUSTOMER_ID = (" + query + ")";
            ResultSet rs = stm.executeQuery(query);
            rs.next();
            utils.putVariable("CUSTOMER_ID", rs.getString("CUSTOMER_ID"));
            ResultSet rsOrgUnit = stm.executeQuery(orgUnitQuery);
            rsOrgUnit.next();
            utils.putVariable("ORG_UNIT", rsOrgUnit.getString("NAME"));
            for (int j = 1; j <= casesPerCustomer; j++) {
                businessWorkflowAmlStepDefs.iCreateNewCaseFromCustomerWithIdByToolbarButton(
                        utils.getVariable("CUSTOMER_ID"), "AML - Suspicious Activity",
                        utils.getVariable("ORG_UNIT"));
                businessWorkflowAmlStepDefs.iClickKeyActionButtonWithLabel("Create Altinn Report");
                genericStep.iSelectValueFromDropdownListWithName("Annet", "MT2_REASON_ID");
                genericStep.iClickButtonWithLabel("Save");
                businessWorkflowAmlStepDefs.iSubmitToAltinn();
                businessWorkflowAmlStepDefs.iClickKeyActionButtonWithLabel("Enter Post Submission Data");
                genericStep.iEnterValueToTextField("TEST", "PS_CASE_NO_OKO");
                genericStep.iSelectValueFromDropdownListWithName("MT-report used for analysis",
                        "PS_DECISION_OKO");
                genericStep.iClickButtonWithLabel("Save & Exit");
            }
        }
    }

    //3
    @When("^I create \"(\\d*)\" cases with status Reported, \"(\\d*)\" cases per customer "
            + "from database$")
    public void iCreateCasesWithStatusReportedCasesPerCustomerFromDatabase(int iterations, int casesPerCustomer)
            throws Throwable {
        //        String count = "SELECT COUNT(*) FROM (SELECT DISTINCT CUSTOMER2_ID FROM CUSTOMER_CUSTOMER_LINK\n"
        //                + "WHERE CUSTOMER1_ID LIKE 'MS%'\n"
        //                + "AND CUSTOMER1_ID <> CUSTOMER2_ID\n"
        //                + "AND LINK_TYPE NOT IN ('FAMPEP', 'BUSPEP')\n"
        //                + "AND CUSTOMER2_ID IN (\n"
        //                + "SELECT CUSTOMER_ID FROM CUSTOMERS c\n"
        //                + "WHERE ORGUNIT_CODE NOT LIKE '%NO'\n"
        //                + "AND CUSTOMER_ID LIKE 'MS%')\n"
        //                + "ORDER BY CUSTOMER2_ID)\n";
        //        Statement stm = DatabaseConnection.connection.createStatement();
        //        ResultSet rsCount = stm.executeQuery(count);
        //        assertThat(rsCount.next()).isTrue();
        //        utils.putVariable("COUNT", rsCount.getString("COUNT(*)"));
        //        String query = "";
        //        for (int i = 1; i <= iterations; i++) {
        //            if (i <= Integer.parseInt(utils.getVariable("COUNT"))) {
        //                query = "select CUSTOMER2_ID CUSTOMER_ID \n"
        //                        + "  from ( select a.*, rownum rnum\n"
        //                        + "  from ( SELECT DISTINCT CUSTOMER2_ID FROM CUSTOMER_CUSTOMER_LINK\n"
        //                        + "WHERE CUSTOMER1_ID LIKE 'MS%'\n"
        //                        + "AND CUSTOMER1_ID <> CUSTOMER2_ID\n"
        //                        + "AND LINK_TYPE NOT IN ('FAMPEP', 'BUSPEP')\n"
        //                        + "AND CUSTOMER2_ID IN (\n"
        //                        + "SELECT CUSTOMER_ID FROM CUSTOMERS \n"
        //                        + "WHERE ORGUNIT_CODE NOT LIKE '%NO'\n"
        //                        + "AND CUSTOMER_ID LIKE 'MS%')\n"
        //                        + "ORDER BY CUSTOMER2_ID) a\n"
        //                        + " where rownum <= " + i + " )\n"
        //                        + " where rnum >= " + i;
        //            } else {
        //                query = "select CUSTOMER_ID \n"
        //                        + "  from ( select a.*, rownum rnum\n"
        //                        + "  from (SELECT CUSTOMER_ID FROM CUSTOMERS \n"
        //                        + "WHERE ORGUNIT_CODE NOT LIKE '%NO'\n"
        //                        + "AND CUSTOMER_ID LIKE 'MS%') a\n"
        //                        + "where rownum <= " + i + " )\n"
        //                        + " where rnum >= " + i;
        //            }
        Statement stm = DatabaseConnection.connection.createStatement();
        for (int i = 2; i <= iterations; i++) {
            String query = "select CUSTOMER_ID \n"
                                   + "  from ( select a.*, rownum rnum\n"
                                    + "  from (SELECT CUSTOMER_ID FROM CUSTOMERS \n"
                                    + "WHERE ORGUNIT_CODE NOT LIKE '%NO'\n"
                                    + "AND CUSTOMER_ID LIKE 'MS%') a\n"
                                    + "where rownum <= " + i + " )\n"
                                    + " where rnum >= " + i;

            String orgUnitQuery = "SELECT O.NAME FROM CUSTOMERS C \n"
                    + "INNER JOIN ORGANIZATION_UNITS O\n"
                    + "ON C.ORGUNIT_ID=O.ID\n"
                    + "WHERE c.CUSTOMER_ID = (" + query + ")";
            ResultSet rs = stm.executeQuery(query);
            rs.next();
            utils.putVariable("CUSTOMER_ID", rs.getString("CUSTOMER_ID"));
            ResultSet rsOrgUnit = stm.executeQuery(orgUnitQuery);
            rsOrgUnit.next();
            utils.putVariable("ORG_UNIT", rsOrgUnit.getString("NAME"));
            for (int j = 1; j <= casesPerCustomer; j++) {
                businessWorkflowAmlStepDefs.iCreateNewCaseFromCustomerWithIdByToolbarButton(
                        utils.getVariable("CUSTOMER_ID"), "AML - Suspicious Activity",
                        utils.getVariable("ORG_UNIT"));
                businessWorkflowAmlStepDefs.iClickKeyActionButtonWithLabel("Report to Regulator");
                genericStep.iClickButtonWithLabel("Save");
            }
        }
    }

    //4
    @When("^I create \"(\\d*)\" cases with status Reported Closed, \"(\\d*)\" cases per customer "
            + "from database$")
    public void iCreateCasesWithStatusReportedClosedCasesPerCustomerFromDatabase(int iterations, int casesPerCustomer)
            throws Throwable {
        //        String count = "SELECT COUNT(*) FROM (SELECT DISTINCT CUSTOMER2_ID FROM CUSTOMER_CUSTOMER_LINK\n"
        //                + "WHERE CUSTOMER1_ID LIKE 'MS%'\n"
        //                + "AND CUSTOMER1_ID <> CUSTOMER2_ID\n"
        //                + "AND LINK_TYPE NOT IN ('FAMPEP', 'BUSPEP')\n"
        //                + "AND CUSTOMER2_ID IN (\n"
        //                + "SELECT CUSTOMER_ID FROM CUSTOMERS c\n"
        //                + "WHERE ORGUNIT_CODE NOT LIKE '%NO'\n"
        //                + "AND CUSTOMER_ID LIKE 'MS%')\n"
        //                + "ORDER BY CUSTOMER2_ID)\n";
        //        Statement stm = DatabaseConnection.connection.createStatement();
        //        ResultSet rsCount = stm.executeQuery(count);
        //        assertThat(rsCount.next()).isTrue();
        //        utils.putVariable("COUNT", rsCount.getString("COUNT(*)"));
        //        String query = "";
        //        for (int i = 1; i <= iterations; i++) {
        //            if (i <= Integer.parseInt(utils.getVariable("COUNT"))) {
        //                query = "select CUSTOMER2_ID CUSTOMER_ID \n"
        //                        + "  from ( select a.*, rownum rnum\n"
        //                        + "  from ( SELECT DISTINCT CUSTOMER2_ID FROM CUSTOMER_CUSTOMER_LINK\n"
        //                        + "WHERE CUSTOMER1_ID LIKE 'MS%'\n"
        //                        + "AND CUSTOMER1_ID <> CUSTOMER2_ID\n"
        //                        + "AND LINK_TYPE NOT IN ('FAMPEP', 'BUSPEP')\n"
        //                        + "AND CUSTOMER2_ID IN (\n"
        //                        + "SELECT CUSTOMER_ID FROM CUSTOMERS \n"
        //                        + "WHERE ORGUNIT_CODE NOT LIKE '%NO'\n"
        //                        + "AND CUSTOMER_ID LIKE 'MS%')\n"
        //                        + "ORDER BY CUSTOMER2_ID) a\n"
        //                        + " where rownum <= " + i + " )\n"
        //                        + " where rnum >= " + i;
        //            } else {
        //                query = "select CUSTOMER_ID \n"
        //                        + "  from ( select a.*, rownum rnum\n"
        //                        + "  from (SELECT CUSTOMER_ID FROM CUSTOMERS \n"
        //                        + "WHERE ORGUNIT_CODE NOT LIKE '%NO'\n"
        //                        + "AND CUSTOMER_ID LIKE 'MS%') a\n"
        //                        + "where rownum <= " + i + " )\n"
        //                        + " where rnum >= " + i;
        //            }
        for (int i = 250; i <= iterations; i++) {
            String query = "select CUSTOMER_ID \n"
                    + "  from ( select a.*, rownum rnum\n"
                    + "  from (SELECT CUSTOMER_ID FROM CUSTOMERS \n"
                    + "WHERE ORGUNIT_CODE NOT LIKE '%NO'\n"
                    + "AND CUSTOMER_ID LIKE 'MS%') a\n"
                    + "where rownum <= " + i + " )\n"
                    + " where rnum >= " + i;
            String orgUnitQuery = "SELECT O.NAME FROM CUSTOMERS C \n"
                    + "INNER JOIN ORGANIZATION_UNITS O\n"
                    + "ON C.ORGUNIT_ID=O.ID\n"
                    + "WHERE c.CUSTOMER_ID = (" + query + ")";
            Statement stm = DatabaseConnection.connection.createStatement();
            ResultSet rs = stm.executeQuery(query);
            rs.next();
            utils.putVariable("CUSTOMER_ID", rs.getString("CUSTOMER_ID"));
            ResultSet rsOrgUnit = stm.executeQuery(orgUnitQuery);
            rsOrgUnit.next();
            utils.putVariable("ORG_UNIT", rsOrgUnit.getString("NAME"));
            for (int j = 1; j <= casesPerCustomer; j++) {
                businessWorkflowAmlStepDefs.iCreateNewCaseFromCustomerWithIdByToolbarButton(
                        utils.getVariable("CUSTOMER_ID"), "AML - Suspicious Activity",
                        utils.getVariable("ORG_UNIT"));
                businessWorkflowAmlStepDefs.iClickKeyActionButtonWithLabel("Report to Regulator");
                genericStep.iClickButtonWithLabel("Save");
                businessWorkflowAmlStepDefs.iClickKeyActionButtonWithLabel("Close");
                genericStep.iClickButtonWithLabel("Save");
            }
        }
    }
}
