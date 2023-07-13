package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.DatabaseConnection;
import com.netreveal.support.Utils;
import io.cucumber.java.en.When;

import java.io.IOException;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import static com.google.common.truth.Truth.assertThat;

public class PerfCaseStepDefs extends BasePage<PerfCaseStepDefs> {

    public Utils utils;
    public BusinessWorkflowAmlStepDefs businessWorkflowAmlStepDefs;

    public PerfCaseStepDefs(Utils utils, BusinessWorkflowAmlStepDefs businessWorkflowAmlStepDefs) {
        this.utils = utils;
        this.businessWorkflowAmlStepDefs = businessWorkflowAmlStepDefs;
    }

    //1a . Cases AltInn Accepted 500 Cust x 1 Case
    @When("^I create \"(\\d*)\" cases with status AltInn Accepted on the customers from database$")
    public void iCreateCasesWithStatusAltInnAcceptedOnTheCustomersFromDatabase(int iterations) throws SQLException,
            IOException {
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
        for (int i = 209; i <= iterations; i++) {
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
            System.out.println(utils.getVariable("CUSTOMER_ID"));
            System.out.println(utils.getVariable("ORG_UNIT"));
        }
    }
}
