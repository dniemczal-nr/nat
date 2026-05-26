package com.netreveal.support;

import io.cucumber.testng.PickleWrapper;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.ArrayList;
import java.util.List;

public class ScenarioRepeatHelper {

    private static final Logger logger = LogManager.getLogger(ScenarioRepeatHelper.class);
    private static final String REPEAT_TAG_PREFIX = "@Repeat:";

    private ScenarioRepeatHelper() {
        // utility class
    }

    public static Object[][] expandScenarios(Object[][] scenarios) {
        List<Object[]> expanded = new ArrayList<>();
        for (Object[] scenario : scenarios) {
            int repeatCount = getRepeatCount(scenario);
            if (repeatCount > 1) {
                logger.info("Scenario '{}' will be repeated {} time(s)",
                        getScenarioName(scenario), repeatCount);
            }
            for (int i = 0; i < repeatCount; i++) {
                expanded.add(scenario);
            }
        }
        return expanded.toArray(new Object[0][]);
    }

    // -------------------------------------------------------------------------
    // private helpers
    // -------------------------------------------------------------------------

    private static int getRepeatCount(Object[] scenario) {
        if (scenario == null || scenario.length == 0 || !(scenario[0] instanceof PickleWrapper)) {
            return 1;
        }
        PickleWrapper pickleWrapper = (PickleWrapper) scenario[0];
        for (String tag : pickleWrapper.getPickle().getTags()) {
            if (tag.startsWith(REPEAT_TAG_PREFIX)) {
                String numberPart = tag.substring(REPEAT_TAG_PREFIX.length()).trim();
                try {
                    int count = Integer.parseInt(numberPart);
                    if (count < 1) {
                        logger.warn("@Repeat value must be >= 1, got '{}'. Defaulting to 1.", numberPart);
                        return 1;
                    }
                    return count;
                } catch (NumberFormatException e) {
                    logger.warn("Malformed @Repeat tag value: '{}'. Defaulting to 1.", numberPart);
                }
            }
        }
        return 1;
    }

    private static String getScenarioName(Object[] scenario) {
        if (scenario != null && scenario.length > 0 && scenario[0] instanceof PickleWrapper) {
            return ((PickleWrapper) scenario[0]).getPickle().getName();
        }
        return "<unknown>";
    }
}







