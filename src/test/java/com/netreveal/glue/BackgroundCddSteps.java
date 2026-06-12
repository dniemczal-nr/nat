package com.netreveal.glue;

import com.netreveal.support.IfsBatchHandler;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.netreveal.support.batchgen.CustomerCustomerLinkFactory;
import com.netreveal.support.batchgen.CustomerFactory;
import io.cucumber.java.en.Given;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Function;

public class BackgroundCddSteps {

    @Given("^I prepare CDD 02 background data with (\\d+) mandate/customer cohort sets$")
    public void iPrepareCddBackgroundDataWithMandateCustomerCohortSets(int cohortCount) {
        List<String> customers = new ArrayList<>();
        List<String> customerCustomerLink = new ArrayList<>();
        CustomerFactory customerFactory = new CustomerFactory();
        Map<String, String> rolesMapping = new HashMap<>();
        CustomerCustomerLinkFactory customerCustomerLinkFactory = new CustomerCustomerLinkFactory();
        String customerPlaceholder;
        String idPlaceholder;
        String customerCustomerLinkPlaceholder;
        final String[] roles = {"C1", "C2", "C3", "M1", "M2", "M3", "M4", "M5"};
        final String[] roleLinks = {"M1:C1", "M2:C2", "M3:C2", "M4:C2"};
        Function<String, String> getId = s -> s.split("\\|")[1];
        for (String role : roles) {
            if (role.charAt(0) == 'C') {
                customerPlaceholder = customerFactory.produceCustomer();
            } else {
                customerPlaceholder = customerFactory.produceMandate();
            }
            idPlaceholder = getId.apply(customerPlaceholder);
            customers.add(customerPlaceholder);
            rolesMapping.put(role, idPlaceholder);
        }
        for (String roleLink : roleLinks) {
            customerCustomerLinkPlaceholder =
                    customerCustomerLinkFactory.produceAmlRelevantLinkRow(rolesMapping.get(roleLink.split(":")[0]),
                            rolesMapping.get(roleLink.split(":")[1]));
            customerCustomerLink.add(customerCustomerLinkPlaceholder);
        }
        ScenarioDataContainer.getInstance().putMap("WF_CDD02_CUSTOMERS", rolesMapping);
        IfsBatchHandler ifsBatchHandler = new IfsBatchHandler();
        ifsBatchHandler.clean().putArray(customers).nameFile("CUSTOMERS_YYYYMMDD.txt").save();
        ifsBatchHandler.clean().putArray(customerCustomerLink).nameFile("CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt").save();
        ArrayList<String> paths = new ArrayList<>();
        paths.add(ifsBatchHandler.getPath("CUSTOMERS_YYYYMMDD.txt"));
        paths.add(ifsBatchHandler.getPath("CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt"));
        new Utils().batchIngest(paths);
    }
}
