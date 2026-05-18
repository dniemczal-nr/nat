📘 Feature File Plans – CDD / KYC Scoring & Alerting
￼
Feature: Customer and Mandate Scoping for CDD Scoring
Ticket Reference: ISPREYLGEP‑30, ISPREYLGEP‑31, ISPREYLGEP‑33
Description:
Validate that customers and mandates are correctly included or excluded from scoring, aggregation, and alerting based on configuration, status, and AML linkage.
Scenarios
• Scoring respects customer category inclusion and exclusion parameters
• Inactive, rejected, and closed customers are excluded from scoring and alerting
• Initial data load calculates scores and NRD without raising CDD alerts
• Initial load ignores WLM outcomes
• Classic customers without AML roles are scored independently
• No mandate risk propagation occurs for non‑AML classic customers
• Connected parties are excluded from alerting where configured
￼
Feature: CDD Data Sources and Label Governance
Ticket Reference: ISPREYLGEP‑42, ISPREYLGEP‑43, ISPREYLGEP‑44
Description:
Ensure that all CDD data inputs, labels, and reference lists are correctly populated, interpreted, and governed during scoring and scenario execution.
Scenarios
• All required CDD source fields are present and populated
• Latest value is selected for multi-source fields using timestamp logic
• Calculated fields such as SAR indicators are derived correctly
• Multi-value fields are parsed and processed correctly
• Missing or null data does not cause scoring failures
• Customers receive correct personal or corporate labels
• Mandate and connected party labels are assigned correctly
• Scenarios execute only when label conditions are met
• Info lists exist with correct structure and lookup logic
• OrgUnit-specific info lists override SHA defaults
• Highest risk value is selected for multi-value info list lookups
• Deactivated or on-hold contributors are excluded from execution
￼
Feature: Individual Risk Factor Scoring
Ticket Reference: ISPREYLGEP‑45 to ISPREYLGEP‑67
Description:
Validate that individual risk factors are sourced, weighted, and applied correctly across all customer types and risk dimensions.
Scenarios
• Risk factors use the correct source data fields
• Info list lookups apply OrgUnit with SHA fallback
• Score weights are applied as configured
• Multi-value risk factors use the highest risk value
• Risk factors apply to correct customer types (personal, corporate, both)
• Risk factors are assigned to the correct risk dimension
• Score contribution text is generated correctly
• Missing or unknown risk factor values are handled gracefully
• Bad news mitigation logic is applied correctly
• SAR age thresholds (<36 / >36 months) affect scoring correctly
• Country risk works across multiple country list types
• Bearer shares and armaments flags score correctly
• Criminal proceedings affect risk as configured
• Rejected internal subjects trigger re‑scoring on lifecycle changes
￼
Feature: Mandate Risk Aggregation
Ticket Reference: ISPREYLGEP‑68
Description:
Ensure that mandate risk is correctly aggregated from connected parties using AML‑relevant roles and defined propagation rules.
Scenarios
• Mandate risk score equals the worst connected party score
• Only AML‑relevant link roles contribute to mandate risk
• Risk does not propagate between separate mandates
• Risk does not propagate between classic customers
• Mandate risk is not reduced if its existing score is higher
• Multiple parties with equal highest risk are handled correctly
• Worst connected party risk is stored in the contribution table
• Mandate risk level is derived correctly from the aggregated score
￼
Feature: Risk Model and Risk Level Transitions
Ticket Reference: ISPREYLGEP‑32
Description:
Validate risk level determination, transition logic, and alerting behaviour across all score changes and entry points.
Scenarios
• Risk levels are assigned correctly for all score ranges
• Boundary score values resolve to the correct risk level
• Review periods are assigned correctly based on risk
• Due diligence flag is set correctly per risk level
• Risk transitions trigger alerts according to the matrix
• Risk downgrades follow correct alerting rules
• Risk upgrades follow correct alerting rules
• Connected parties are excluded from transition-based alerts
• Active alerts update the considered risk level on change
• Onboarding always triggers an alert regardless of transition
• Periodic and EDR events always generate alerts
￼
Feature: Next Review Date Calculation
Ticket Reference: ISPREYLGEP‑35
Description:
Ensure NRD calculation, recalculation, and override rules function correctly across all customer lifecycle events.
Scenarios
• NRD is calculated during onboarding
• NRD is recalculated after rescore
• NRD is recalculated after alert closure
• Manual NRD override is supported
• Batch NRD updates are supported
• NRD remains unchanged when risk does not change
• NRD is recalculated when risk decreases
• NRD is set to tomorrow when risk increases and NRD is expired
• Mandate NRD equals the earliest linked customer NRD
• NRD does not update while a WLM alert is active
￼
Feature: Periodic Review Execution
Ticket Reference: ISPREYLGEP‑38
Description:
Validate periodic review triggering, re-scoring, alerting, and review flag behaviour at NRD expiry.
Scenarios
• Periodic review is triggered when NRD expires
• Customer is rescored during periodic review
• Alerts are generated for linked mandates with AML roles
• Mandate adopts the worst connected party risk
• To_be_reviewed flag is set for expired customers
• To_be_reviewed flag is set for customers expiring within 12 months
• No alert is generated when no relevant AML link exists
￼
Feature: To_be_reviewed Flag and Due Diligence Handling
Ticket Reference: ISPREYLGEP‑33
Description:
Ensure due diligence flags are set, enforced, cleared, and propagated correctly across workflows and alerts.
Scenarios
• To_be_reviewed flag is set during onboarding
• To_be_reviewed flag is set during periodic review
• To_be_reviewed flag is set for EDR events requiring due diligence
• Flag is visible on all linked alerts
• Workflow is blocked until all flagged customers are reviewed
• Due diligence action clears the flag
• Last review user is updated after review
• Review affects all alerts and mandates for the customer
• Optional re-review is supported
• NRD is recalculated after alert closure for reviewed customers
￼
Feature: WLM and CDD Alert Interaction
Ticket Reference: ISPREYLGEP‑34
Description:
Validate deferred CDD behaviour during WLM alerts and correct reconciliation after WLM closure.
Scenarios
• CDD and ODD alerts are postponed while WLM alert is active
• CRR calculation is still returned during WLM
• True positive WLM outcome triggers rescore and CDD alert
• False positive WLM outcome does not rescore if risk unchanged
• Duplicate CDD alerts are not created
• Existing CDD alert is updated instead of recreated
￼
Feature: Event Driven Alerts (EDR)
Ticket Reference: ISPREYLGEP‑39
Description:
Ensure alerts are triggered correctly by non‑scoring events and combined change scenarios.
Scenarios
• EDR alerts are generated without rescore
• Corporate structure addition triggers due diligence
• Corporate structure removal does not trigger due diligence
• Updated KYC triggers alerts on all relevant mandates
• Combined CCS and KYC changes behave correctly
• Correct customers are flagged To_be_reviewed
• Alert header text combines EDR and other triggers
• Link role is visible within the alert UI
￼
Feature: Manual Risk and Alert Actions
Ticket Reference: ISPREYLGEP‑40, ISPREYLGEP‑41
Description:
Validate investigator-driven manual adjustments and alerts and their impact on risk, NRD, and workflow.
Scenarios
• Manual risk adjustment is allowed only for classic customers
• Manual adjustment triggers immediate rescore
• Manual adjustment recalculates NRD
• Impacted mandates are rescored
• Alert generation follows transition matrix rules
• Manual adjustment does not set To_be_reviewed flag
• Adjustment history is logged
• Manual adjustments can be reversed
• Manual alert requires mandate selection
• Duplicate main customers are prevented
• At least one linked classic customer is required
• Relevant AML roles are enforced
• Manual alert sets To_be_reviewed flag correctly
• Link roles are visible to investigators
