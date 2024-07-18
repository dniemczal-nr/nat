package com.netreveal.glue;

import com.netreveal.support.DatabaseDataHandler;
import com.util.Config;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

public class AmlDatabaseStepDefs {
    private DatabaseDataHandler databaseDataHandler;

    @When("^I insert the monitor for the following customer$")
    public void iInsterTheMonitorForTheFollowingCustomer(List<List<String>> monitorDefinition) {
        List<String> myMonitorDefinition = monitorDefinition.get(0);
        String query = """
                insert into customer_monitoring_list
                (customer_id, list_id, expiry_date, creation_timestamp, organisational_unit)
                values ('%s',
                (select shared_list_id from shared_list where name = 'CustomerMonitoringList'
                and application_domain_id = (select ID from domains where name = 'AML - Suspicious Activity')),
                to_date ('%s', 'YYYY-MM-DD HH24:MI:SS'), to_timestamp ('%s',
                'YYYY-MM-DD HH24:MI:SS.FF'), '%s')""".formatted(myMonitorDefinition.get(0),
                myMonitorDefinition.get(1),
                myMonitorDefinition.get(2),
                myMonitorDefinition.get(3));
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.executeInsertStatementAndCommit(query);
    }

    @When("^I insert the monitor for the following account")
    public void iInsterTheMonitorForTheFollowingAccount(List<List<String>> monitorDefinition) {
        List<String> myMonitorDefinition = monitorDefinition.get(0);
        String query = """
                insert into account_monitoring_list
                (account_id, list_id, expiry_date, creation_timestamp, organisational_unit, account_source_ref_id)
                values ('%s',
                (select shared_list_id from shared_list where name = 'AccountMonitoringList'
                and application_domain_id = (select ID from domains where name = 'AML - Suspicious Activity')),
                to_date ('%s', 'YYYY-MM-DD HH24:MI:SS'), to_timestamp ('%s',
                'YYYY-MM-DD HH24:MI:SS.FF'), '%s', '%s')""".formatted(myMonitorDefinition.get(0),
                myMonitorDefinition.get(1),
                myMonitorDefinition.get(2),
                myMonitorDefinition.get(3),
                myMonitorDefinition.get(4));
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.executeInsertStatementAndCommit(query);
    }

    @Then("I assert that the number of detections is at least for the following customer, scenario and model \"([^\"]*)\"$")
    public void iAssertThatTheNumberOfDetectionsIsAtLeastForTheFollowingCustomerScenarioAndModel(List<List<String>> cusDetScModel, String smModel) {
        String model = Config.getAmlConfig() == null ? smModel : Config.getAmlConfig();
        List<String> myCusDetScModel = cusDetScModel.get(0);
        String query = """
                select
                case when count(1) = 0 then 'False' else 'True' end as IS_DETECTED
                from smbd_detection
                where view_id = '%s'
                and trim(substr(check_name, 0, 5)) = '%s'
                and scenario_model_id = '%s'
                """.formatted(myCusDetScModel.get(0), myCusDetScModel.get(1), model);
        System.out.println(query);
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        boolean result = Boolean.parseBoolean(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "IS_DETECTED"));
        assertThat(result).isTrue();
    }


    @Then("I assert that no detections are present for the following customer, scenario and model")
    public void iAssertThatNoDetectionsArePresentForTheFollowingCustomerScenarioAndModel(List<List<String>> cusDetScModel) {
        List<String> myCusDetScModel = cusDetScModel.get(0);
        String query = """ 
                select case when count(1) = 0 then 'True' else 'False' end as IS_NOT_DETECTED
                from smbd_detection
                where view_id = '%s'
                and trim(substr(check_name, 0, 5)) = '%s'
                and scenario_model_id = '%s'
                """.formatted(myCusDetScModel.get(0), myCusDetScModel.get(1), myCusDetScModel.get(2));
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        boolean result = Boolean.parseBoolean(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "IS_NOT_DETECTED"));
        assertThat(result).isTrue();
    }

    @When("^I update ISP_DATA_LABEL_PARAMETERS for following org unit")
    public void iUpdateISPdataLabelParameters(List<List<String>> monitorDefinition) {
        List<String> myMonitorDefinition = monitorDefinition.get(0);
        String query = """
                update ISP_DATA_LABEL_PARAMETERS
                set %s = %s
                where ORGANISATIONAL_UNIT like '%s'
                """.formatted(myMonitorDefinition.get(0),
                myMonitorDefinition.get(1),
                myMonitorDefinition.get(2));
        System.out.println(query);
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.executeUpdateStatementAndCommit(query);

    }
}