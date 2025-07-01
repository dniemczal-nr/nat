package com.netreveal.support.helperRecords;

/**
 * This is a record representing a single entry in an audit log. It contains the following
 * parameters: date: the date and time when the entry was created action: the action that was
 * performed to generate this entry, performedBy: the user who performed the action - fromStatus:
 * the status of the object before the action was performed - toStatus: the status of the object
 * after the action was performed - reason: the reason for performing the action - comment: an
 * additional comment about the action This record can be used in workflow tests.
 */
public record AuditLogEntry(
        String date,
        String action,
        String comment,
        String performedBy,
        String fromStatus,
        String toStatus,
        String reason) {
            
    @Override
    public String toString() {
        return String.format("""
                Audit Log Entry:
                Date: %s
                Action: %s
                Performed by: %s
                Status change: %s -> %s
                Reason: %s
                Comment: %s""",
                date,
                action,
                performedBy,
                fromStatus,
                toStatus,
                reason,
                comment);
    }
}
