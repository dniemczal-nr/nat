package com.netreveal.glue;

import com.netreveal.support.IfsBatchHandler;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.netreveal.support.batchgen.CustomerCustomerLinkFactory;
import com.netreveal.support.batchgen.CustomerFactory;
import io.cucumber.java.en.Given;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Function;

public class BackgroundCddSteps {

    private static final Logger logger = LogManager.getLogger();
    private static final String WF_CDD02_POOL_KEY = "WF_CDD02_CUSTOMERS_POOL";

    @Given("^I prepare CDD 02 background data with (\\d+) mandate/customer cohort sets$")
    public void iPrepareCddBackgroundDataWithMandateCustomerCohortSets(int cohortCount) {
        ScenarioDataContainer scenarioData = ScenarioDataContainer.getInstance();

        @SuppressWarnings("unchecked")
        Map<String, Object> poolState = (Map<String, Object>) scenarioData.get(WF_CDD02_POOL_KEY);

        if (poolState == null) {
            poolState = new HashMap<>();
            poolState.put("currentIndex", 0);

            List<Map<String, String>> cohorts = new ArrayList<>();
            CustomerFactory customerFactory = new CustomerFactory();
            CustomerCustomerLinkFactory customerCustomerLinkFactory = new CustomerCustomerLinkFactory();
            Function<String, String> getId = s -> s.split("\\|")[1];

            List<String> customers = new ArrayList<>();
            List<String> customerCustomerLink = new ArrayList<>();

            final String[] roles = {"C1", "C2", "C3", "M1", "M2", "M3", "M4", "M5"};
            final String[] roleLinks = {"M1:C1", "M2:C2", "M3:C2", "M4:C2"};

            for (int i = 0; i < cohortCount; i++) {
                Map<String, String> rolesMapping = new HashMap<>();

                for (String role : roles) {
                    String customerPlaceholder;
                    if (role.charAt(0) == 'C') {
                        customerPlaceholder = customerFactory.produceCustomer();
                    } else {
                        customerPlaceholder = customerFactory.produceMandate();
                    }
                    String idPlaceholder = getId.apply(customerPlaceholder);
                    customers.add(customerPlaceholder);
                    rolesMapping.put(role, idPlaceholder);
                }

                for (String roleLink : roleLinks) {
                    String[] split = roleLink.split(":");
                    String customerCustomerLinkPlaceholder = customerCustomerLinkFactory
                            .produceAmlRelevantLinkRow(rolesMapping.get(split[0]), rolesMapping.get(split[1]));
                    customerCustomerLink.add(customerCustomerLinkPlaceholder);
                }

                rolesMapping.put("_AVAILABLE", "true");
                cohorts.add(rolesMapping);
            }

            poolState.put("cohorts", cohorts);
            scenarioData.put(WF_CDD02_POOL_KEY, poolState);

            if (logger.isTraceEnabled()) {
                StringBuilder sb = new StringBuilder("CDD02 cohort pool initialised with ")
                        .append(cohorts.size()).append(" cohort(s):\n");
                int idx = 0;
                for (Map<String, String> cohort : cohorts) {
                    sb.append("  Cohort ").append(idx++).append(" [_AVAILABLE=")
                            .append(cohort.get("_AVAILABLE"))
                            .append("] roles=")
                            .append(cohort)
                            .append('\n');
                }
                logger.trace(sb.toString());
            }

            IfsBatchHandler ifsBatchHandler = new IfsBatchHandler();
            ifsBatchHandler.clean().putArray(customers).nameFile("CUSTOMERS_YYYYMMDD.txt").save();
            ifsBatchHandler.clean().putArray(customerCustomerLink).nameFile("CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt").save();
            ArrayList<String> paths = new ArrayList<>();
            paths.add(ifsBatchHandler.getPath("CUSTOMERS_YYYYMMDD.txt"));
            paths.add(ifsBatchHandler.getPath("CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt"));
            new Utils().batchIngest(paths);
        }

        @SuppressWarnings("unchecked")
        List<Map<String, String>> cohorts = (List<Map<String, String>>) poolState.get("cohorts");

        Map<String, String> currentRolesMapping = null;
        int selectedIndex = -1;
        int idx = 0;
        for (Map<String, String> cohort : cohorts) {
            String available = cohort.getOrDefault("_AVAILABLE", "true");
            if (Boolean.parseBoolean(available)) {
                currentRolesMapping = cohort;
                cohort.put("_AVAILABLE", "false");
                selectedIndex = idx;
                break;
            }
            idx++;
        }

        if (logger.isTraceEnabled()) {
            StringBuilder sb = new StringBuilder("CDD02 cohort selection state after step call:\n");
            int logIdx = 0;
            for (Map<String, String> cohort : cohorts) {
                sb.append("  Cohort ").append(logIdx)
                        .append(logIdx == selectedIndex ? " (USED THIS RUN)" : "")
                        .append(" [_AVAILABLE=")
                        .append(cohort.get("_AVAILABLE"))
                        .append("] roles=")
                        .append(cohort)
                        .append('\n');
                logIdx++;
            }
            logger.trace(sb.toString());
        }

        if (currentRolesMapping == null) {
            throw new IllegalStateException("No unused CDD02 customer cohorts left in pool for this feature");
        }

        poolState.put("cohorts", cohorts);
        scenarioData.put(WF_CDD02_POOL_KEY, poolState);

        // Expose current cohort roles mapping under original key for downstream steps
        scenarioData.putMap("WF_CDD02_CUSTOMERS", currentRolesMapping);
    }
}
