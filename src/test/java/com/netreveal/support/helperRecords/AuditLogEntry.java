package com.netreveal.support.helperRecords;

import java.util.List;

/**
 * This is a record representing a single entry in an audit log.
 * It contains the following parameters:
 * - key: a unique identifier for the log entry
 * - date: the date and time when the entry was created
 * - action: the action that was performed to generate this entry
 * - performedBy: the user who performed the action
 * - fromStatus: the status of the object before the action was performed
 * - toStatus: the status of the object after the action was performed
 * - reason: the reason for performing the action
 * - comment: an additional comment about the action
 * This record can be used in workflow tests.
 */
@SuppressWarnings("unused")
public record AuditLogEntry(String key, String date, String action, String performedBy, String fromStatus,
                            String toStatus, String reason, String comment) {

    /**
     * Constructs a new AuditLogEntry from a List of strings.
     * The list must contain the following elements in order:
     * 1. key
     * 2. date
     * 3. action
     * 4. performedBy
     * 5. fromStatus
     * 6. toStatus
     * 7. reason
     * 8. comment
     *
     * @param strings the list of strings to construct the entry from
     */
    public AuditLogEntry(List<String> strings) {
        this(strings.get(0), strings.get(1), strings.get(2), strings.get(3), strings.get(4), strings.get(5),
                strings.get(6), strings.get(7));
    }
}