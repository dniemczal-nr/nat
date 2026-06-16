package com.netreveal.support;

import java.util.concurrent.atomic.AtomicBoolean;

public final class RiskFactorScenarioState {

    private static final AtomicBoolean scenariosReadyForTesting = new AtomicBoolean(false);

    private RiskFactorScenarioState() {
        // utility class
    }

    public static void setScenariosReadyForTesting(boolean ready) {
        scenariosReadyForTesting.set(ready);
    }

    public static boolean isScenariosReadyForTesting() {
        return scenariosReadyForTesting.get();
    }

    public static void reset() {
        scenariosReadyForTesting.set(false);
    }
}
