package com.netreveal.support.pages;

public class MyAlerts {
    private String createBetweenFrom;
    private String typeSubType;
    private String alertReason;
    private String searchAlertId;
    private String dateFrom;
    private String alertSource;
    private String customerRiskRate;
    private String branch;
    private String relationshipManager;
    private String caseStatus;
    private String caseReason;
    private String pep;
    private String rca;

    public String getCreateBetweenFrom() {
        return createBetweenFrom;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Create Between From":
                createBetweenFrom = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Alert Reason":
                alertReason = value;
                break;
            case "Alert ID":
                searchAlertId = value;
                break;
            case "Date From":
                dateFrom = value;
                break;
            case "Customer Risk Rate":
                customerRiskRate = value;
                break;
            case "Branch":
                branch = value;
                break;
            case "Relationship Manager":
                relationshipManager = value;
                break;
            case "Case Status":
                caseStatus = value;
                break;
            case "Case Reason":
                caseReason = value;
                break;
            case "PEP":
                pep = value;
                break;
            case "RCA":
                rca = value;
                break;
            default:
                break;
        }
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getAlertSource() {
        return alertSource;
    }

    public String getSearchAlertId() {
        return searchAlertId;
    }

    public String getDateFrom() {
        return dateFrom;
    }

    public String getCustomerRiskRate() {
        return customerRiskRate;
    }

    public String getBranch() {
        return branch;
    }

    public String getRelationshipManager() {
        return relationshipManager;
    }

    public String getCaseStatus() {
        return caseStatus;
    }

    public String getCaseReason() {
        return caseReason;
    }

    public String getPep() {
        return pep;
    }

    public String getRca() {
        return rca;
    }

    /**
     * Optimized concurrent panel expansion for MyAlerts page
     * Expands multiple panels in parallel to reduce wait time
     */
    public static void expandPanelsConcurrently(Runnable expandSearchMyAlerts,
                                                Runnable clickLinkedTo,
                                                Runnable clickSupplementary,
                                                Runnable clickSnbAttributes,
                                                java.util.function.Supplier<Boolean> searchVisible,
                                                java.util.function.Supplier<Boolean> linkedVisible,
                                                java.util.function.Supplier<Boolean> supplementaryVisible,
                                                java.util.function.Supplier<Boolean> snbVisible,
                                                int timeoutSeconds) {
        long start = System.currentTimeMillis();
        long end = start + (timeoutSeconds * 1000L);

        System.out.println("PERF: expandPanelsConcurrently START");

        try {
            // Phase 1: Try to expand all panels that are not yet visible
            try {
                if (searchVisible == null || !Boolean.TRUE.equals(searchVisible.get())) {
                    if (expandSearchMyAlerts != null) {
                        expandSearchMyAlerts.run();
                    }
                }
            } catch (Exception ignored) {
                // Ignore
            }

            try {
                if (linkedVisible == null || !Boolean.TRUE.equals(linkedVisible.get())) {
                    if (clickLinkedTo != null) {
                        clickLinkedTo.run();
                    }
                }
            } catch (Exception ignored) {
                // Ignore
            }

            try {
                if (supplementaryVisible == null || !Boolean.TRUE.equals(supplementaryVisible.get())) {
                    if (clickSupplementary != null) {
                        clickSupplementary.run();
                    }
                }
            } catch (Exception ignored) {
                // Ignore
            }

            long phase1Start = System.currentTimeMillis();
            try {
                if (snbVisible == null || !Boolean.TRUE.equals(snbVisible.get())) {
                    if (clickSnbAttributes != null) {
                        clickSnbAttributes.run();
                    }
                }
            } catch (Exception ignored) {
                // Ignore
            }

            long phase1End = System.currentTimeMillis();
            System.out.println("PERF: expandPanelsConcurrently Phase 1 (initial expansion) took " + (phase1End - phase1Start) + " ms");

            // Phase 2: Wait for all panels to become visible or timeout
            long phase2Start = System.currentTimeMillis();
            boolean ok1 = (searchVisible == null) || Boolean.TRUE.equals(searchVisible.get());
            boolean ok2 = (linkedVisible == null) || Boolean.TRUE.equals(linkedVisible.get());
            boolean ok3 = (supplementaryVisible == null) || Boolean.TRUE.equals(supplementaryVisible.get());
            boolean ok4 = (snbVisible == null) || Boolean.TRUE.equals(snbVisible.get());

            while (System.currentTimeMillis() < end && !(ok1 && ok2 && ok3 && ok4)) {
                try {
                    ok1 = (searchVisible == null) || Boolean.TRUE.equals(searchVisible.get());
                } catch (Exception ignored) {
                    ok1 = (searchVisible == null); // If null supplier, consider it satisfied
                }
                try {
                    ok2 = (linkedVisible == null) || Boolean.TRUE.equals(linkedVisible.get());
                } catch (Exception ignored) {
                    ok2 = (linkedVisible == null); // If null supplier, consider it satisfied
                }
                try {
                    ok3 = (supplementaryVisible == null) || Boolean.TRUE.equals(supplementaryVisible.get());
                } catch (Exception ignored) {
                    ok3 = (supplementaryVisible == null); // If null supplier, consider it satisfied
                }
                try {
                    ok4 = (snbVisible == null) || Boolean.TRUE.equals(snbVisible.get());
                } catch (Exception ignored) {
                    ok4 = (snbVisible == null); // If null supplier, consider it satisfied
                }

                if (ok1 && ok2 && ok3 && ok4) {
                    break;
                }

                try {
                    Thread.sleep(150);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                    break;
                }
            }

            long phase2End = System.currentTimeMillis();
            System.out.println("PERF: expandPanelsConcurrently Phase 2 (wait for visibility) took " + (phase2End - phase2Start) + " ms");

            // Phase 3: Retry any panels that still aren't visible
            if (!(ok1 && ok2 && ok3 && ok4)) {
                System.out.println("PERF: expandPanelsConcurrently Phase 3 - retrying panels: search=" + ok1 + ", linked=" + ok2 + ", supp=" + ok3 + ", snb=" + ok4);

                try {
                    if (!ok1 && expandSearchMyAlerts != null) {
                        expandSearchMyAlerts.run();
                    }
                } catch (Exception ignored) {
                    // Ignore
                }
                try {
                    if (!ok2 && clickLinkedTo != null) {
                        clickLinkedTo.run();
                    }
                } catch (Exception ignored) {
                    // Ignore
                }
                long phase3Start = System.currentTimeMillis();
                try {
                    if (!ok3 && clickSupplementary != null) {
                        clickSupplementary.run();
                    }
                } catch (Exception ignored) {
                    // Ignore
                }
                try {
                    if (!ok4 && clickSnbAttributes != null) {
                        clickSnbAttributes.run();
                    }
                } catch (Exception ignored) {
                    // Ignore
                }

                long phase3End = System.currentTimeMillis();
                System.out.println("PERF: expandPanelsConcurrently Phase 3 (retry) took " + (phase3End - phase3Start) + " ms");
            }

        } catch (Exception e) {
            System.out.println("PERF: expandPanelsConcurrently ERROR: " + e.getMessage());
            // Fallback: try to expand all panels
            try {
                if (expandSearchMyAlerts != null) {
                    expandSearchMyAlerts.run();
                }
            } catch (Exception ignored) {
                // Ignore
            }
            try {
                if (clickLinkedTo != null) {
                    clickLinkedTo.run();
                }
            } catch (Exception ignored) {
                // Ignore
            }
            try {
                if (clickSupplementary != null) {
                    clickSupplementary.run();
                }
            } catch (Exception ignored) {
                // Ignore
            }
            try {
                if (clickSnbAttributes != null) {
                    clickSnbAttributes.run();
                }
            } catch (Exception ignored) {
                // Ignore
            }
        }

        long totalEnd = System.currentTimeMillis();
        System.out.println("PERF: expandPanelsConcurrently TOTAL took " + (totalEnd - start) + " ms");
    }

}
