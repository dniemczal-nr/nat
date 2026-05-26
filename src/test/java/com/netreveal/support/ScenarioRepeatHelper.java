package com.netreveal.support;

import io.cucumber.testng.PickleWrapper;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.ArrayList;
import java.util.List;

/**
 * Helper that allows repeating Cucumber scenarios N times by adding
 * a {@code @Repeat:N} tag directly in the .feature file.
 *
 * <p>Usage in feature file:
 * <pre>
 *   {@literal @}Repeat:1000
 *   Scenario Outline: My scenario ...
 * </pre>
 *
 * <p>Usage in TestNG runner – override scenarios() DataProvider:
 * <pre>
 *   {@literal @}Override
 *   {@literal @}DataProvider(parallel = true)
 *   public Object[][] scenarios() {
 *       return ScenarioRepeatHelper.expandScenarios(super.scenarios());
 *   }
 * </pre>
 */
public class ScenarioRepeatHelper {

    private static final Logger logger = LogManager.getLogger(ScenarioRepeatHelper.class);
    private static final String REPEAT_TAG_PREFIX = "@Repeat:";

    private ScenarioRepeatHelper() {
        // utility class
    }

    /**
     * Expands the scenarios array so that any scenario tagged with
     * {@code @Repeat:N} appears N times in the returned array.
     * Scenarios without the tag are included exactly once (default behaviour).
     *
     * @param scenarios the original array returned by
     *                  {@code TestNGCucumberRunner#provideScenarios()}
     * @return expanded array with repeated entries
     */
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
            // Cucumber 6 stores tags WITHOUT the leading '@'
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




