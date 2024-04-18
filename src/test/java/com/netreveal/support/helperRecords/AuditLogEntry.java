package com.netreveal.support.helperRecords;

import java.util.List;

/**
 * Params reflect each colum in the audit log
 *
 * @param key
 * @param date
 * @param Action
 * @param performedBy
 * @param fromStatus
 * @param toStatus
 * @param reason
 * @param comment
 * The record should be used in workflow tests
 */
public record AuditLogEntry(String key, String date, String Action, String performedBy, String fromStatus,
                            String toStatus, String reason, String comment) {

    public AuditLogEntry(List<String> strings) {
        this(strings.get(0), strings.get(1), strings.get(2), strings.get(3), strings.get(4), strings.get(5),
                strings.get(6), strings.get(7));
    }
}