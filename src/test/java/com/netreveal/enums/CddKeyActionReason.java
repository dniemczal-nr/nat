package com.netreveal.enums;

import java.util.Arrays;

public enum CddKeyActionReason {
    BANK_NOT_AML_APPROVED("Bank Not AML Approved", "Bank Not AML Approved"),
    CLOSE_AS_NON_SUSPICIOUS("Closed", "Onboarding Approved"),
    CLOSE_AS_SUSPICIOUS("Closed-Issue", "Onboarding Not Approved");

    private final String keyAction;
    private final String reason;

    CddKeyActionReason(String keyAction, String reason) {
        this.keyAction = keyAction;
        this.reason = reason;
    }

    public String getKeyAction() {
        return keyAction;
    }

    public String getReason() {
        return reason;
    }

    public static String reasonForAction(String keyAction) {
        return Arrays.stream(values())
                .filter(v -> v.keyAction.equalsIgnoreCase(keyAction))
                .map(CddKeyActionReason::getReason)
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException("No reason mapped for key action: " + keyAction));
    }
}
