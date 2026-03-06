package com.netreveal.support.pages;

public class AllAlerts {
    private String assignedTo;
    private String typeSubType;
    private String alertSource;
    private String searchAlertId;
    private String dateFrom;
    private String customerRiskRate;
    private String branch;
    private String relationshipManager;
    private String caseStatus;
    private String caseReason;
    private String pep;
    private String rca;
    private String activeInactive;
    private String status;
    private String assignmentStatus;
    private String typeSubTypeFilter;
    private String statusFilter;
    private String createdBetweenFrom;
    private String amountBetween;

    public void setValues(String field, String value) {
        switch (field) {
            case "Assigned to":
                assignedTo = value;
                break;
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Alert Source":
                alertSource = value;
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
            case "Active/Inactive":
                activeInactive = value;
                break;
            case "Status":
                status = value;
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
            case "Assignment Status":
                assignmentStatus = value;
                break;
            case "TypeSubType Filter":
                typeSubTypeFilter = value;
                break;
            case "Status Filter":
                statusFilter = value;
                break;
            case "Created Between/From":
                createdBetweenFrom = value;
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

    public String getCreatedBetweenFrom() {
        return createdBetweenFrom;
    }

    public String getAmountBetween() {
        return amountBetween;
    }

    public String getAssignedTo() {
        return assignedTo;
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

    public String getActiveInactive() {
        return activeInactive;
    }

    public String getStatus() {
        return status;
    }

    public String getAssignmentStatus() {
        return assignmentStatus;
    }

    public String getTypeSubTypeFilter() {
        return typeSubTypeFilter;
    }

    public String getStatusFilter() {
        return statusFilter;
    }

    public static void expandPanelsConcurrently(org.openqa.selenium.WebDriver driver,
                                                org.openqa.selenium.WebElement supplementaryAttributesLabel,
                                                org.openqa.selenium.WebElement assignmentAttributesLabel,
                                                org.openqa.selenium.WebElement linkedToLabel,
                                                org.openqa.selenium.WebElement activeFlag,
                                                org.openqa.selenium.WebElement unassignedRadioButton,
                                                org.openqa.selenium.WebElement searchCaseIdInput,
                                                int timeoutSeconds) {
        if (driver == null) {
            return;
        }

        try {
            String script =
                    "var sup = arguments[0]; var ass = arguments[1]; var linked = arguments[2];\n"
                            + "function isVisible(el){ try{ return el && (el.offsetWidth>0 || el.offsetHeight>0); } catch(e){ return false; } }\n"
                            + "try{ if(!isVisible(sup)){ sup.click(); } } catch(e){}\n"
                            + "try{ if(!isVisible(ass)){ ass.click(); } } catch(e){}\n"
                            + "try{ if(!isVisible(linked)){ linked.click(); } } catch(e){}\n"
                            + "return true;";

            ((org.openqa.selenium.JavascriptExecutor) driver).executeScript(
                    script,
                    supplementaryAttributesLabel,
                    assignmentAttributesLabel,
                    linkedToLabel
            );

            long end = System.currentTimeMillis() + (timeoutSeconds * 1000L);
            boolean ok1 = false;
            boolean ok2 = false;
            boolean ok3 = false;

            while (System.currentTimeMillis() < end && !(ok1 && ok2 && ok3)) {
                try {
                    if (activeFlag != null && activeFlag.isDisplayed()) {
                        ok1 = true;
                    }
                } catch (Exception ignored) {
                }
                try {
                    if (unassignedRadioButton != null && unassignedRadioButton.isDisplayed()) {
                        ok2 = true;
                    }
                } catch (Exception ignored) {
                }
                try {
                    if (searchCaseIdInput != null && searchCaseIdInput.isDisplayed()) {
                        ok3 = true;
                    }
                } catch (Exception ignored) {
                }
                if (ok1 && ok2 && ok3) {
                    break;
                }
                try {
                    Thread.sleep(200);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                    break;
                }
            }
        } catch (Exception e) {
            // fallback sequential clicks
            try {
                if (supplementaryAttributesLabel != null) {
                    supplementaryAttributesLabel.click();
                }
            } catch (Exception ignored) {
            }
            try {
                if (assignmentAttributesLabel != null) {
                    assignmentAttributesLabel.click();
                }
            } catch (Exception ignored) {
            }
            try {
                if (linkedToLabel != null) {
                    linkedToLabel.click();
                }
            } catch (Exception ignored) {
            }
        }
    }

    public static void expandPanelsConcurrently(Runnable clickSupplementary,
                                                Runnable clickAssignment,
                                                Runnable clickLinked,
                                                java.util.function.Supplier<Boolean> supplementaryVisible,
                                                java.util.function.Supplier<Boolean> assignmentVisible,
                                                java.util.function.Supplier<Boolean> linkedVisible,
                                                int timeoutSeconds) {
        long end = System.currentTimeMillis() + (timeoutSeconds * 1000L);
        try {
            // Try quickly requesting clicks where the panel is not yet visible
            try {
                if (supplementaryVisible == null || !Boolean.TRUE.equals(supplementaryVisible.get())) {
                    if (clickSupplementary != null) {
                        clickSupplementary.run();
                    }
                }
            } catch (Exception ignored) {
            }
            try {
                if (assignmentVisible == null || !Boolean.TRUE.equals(assignmentVisible.get())) {
                    if (clickAssignment != null) {
                        clickAssignment.run();
                    }
                }
            } catch (Exception ignored) {
            }
            try {
                if (linkedVisible == null || !Boolean.TRUE.equals(linkedVisible.get())) {
                    if (clickLinked != null) {
                        clickLinked.run();
                    }
                }
            } catch (Exception ignored) {
            }

            // Wait until all expected visibility conditions are met or timeout
            boolean ok1 = (supplementaryVisible == null) ? true : Boolean.TRUE.equals(supplementaryVisible.get());
            boolean ok2 = (assignmentVisible == null) ? true : Boolean.TRUE.equals(assignmentVisible.get());
            boolean ok3 = (linkedVisible == null) ? true : Boolean.TRUE.equals(linkedVisible.get());

            while (System.currentTimeMillis() < end && !(ok1 && ok2 && ok3)) {
                try {
                    ok1 = (supplementaryVisible == null) ? true : Boolean.TRUE.equals(supplementaryVisible.get());
                } catch (Exception ignored) {
                    ok1 = false;
                }
                try {
                    ok2 = (assignmentVisible == null) ? true : Boolean.TRUE.equals(assignmentVisible.get());
                } catch (Exception ignored) {
                    ok2 = false;
                }
                try {
                    ok3 = (linkedVisible == null) ? true : Boolean.TRUE.equals(linkedVisible.get());
                } catch (Exception ignored) {
                    ok3 = false;
                }
                if (ok1 && ok2 && ok3) {
                    break;
                }
                try {
                    Thread.sleep(150);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                    break;
                }
            }

            if (!(ok1 && ok2 && ok3)) {
                try {
                    if (!ok1 && clickSupplementary != null) {
                        clickSupplementary.run();
                    }
                } catch (Exception ignored) {
                }
                try {
                    if (!ok2 && clickAssignment != null) {
                        clickAssignment.run();
                    }
                } catch (Exception ignored) {
                }
                try {
                    if (!ok3 && clickLinked != null) {
                        clickLinked.run();
                    }
                } catch (Exception ignored) {
                }
            }
        } catch (Exception e) {
            try {
                if (clickSupplementary != null) {
                    clickSupplementary.run();
                }
            } catch (Exception ignored) {
            }
            try {
                if (clickAssignment != null) {
                    clickAssignment.run();
                }
            } catch (Exception ignored) {
            }
            try {
                if (clickLinked != null) {
                    clickLinked.run();
                }
            } catch (Exception ignored) {
            }
        }
    }
}