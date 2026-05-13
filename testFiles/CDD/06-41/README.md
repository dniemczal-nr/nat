README for ISPREYLGEP-41 Test Data

This directory contains test data files for ISPREYLGEP-41 - Manual CDD-ODD alert creation with mandate and subject enforcement.

Test Data Structure:
====================

Customers:
----------
Per org unit we generate 3 customers (all ACTIVE, RETAIL):
- Mandate: `G41M<OrgUnitCode>AAAAAAAAAAAAAAAAAAAA`
- Subject 1: `G41S1<OrgUnitCode>BBBBBBBBBBBBBBBBBBB`
- Subject 2: `G41S2<OrgUnitCode>CCCCCCCCCCCCCCCCCCC`

Org unit codes used:
- 11 (Switzerland)
- 44 (Dubai)
- 22 (HR Swiss)
- 55 (HR Dubai)
- 33 (Procurement Swiss)
- 66 (Procurement Dubai)

Customer Links:
---------------
Per org unit:
- Subject customer 1 -> Mandate customer (Connected_Party role)
- Subject customer 2 -> Mandate customer (Connected_Party role)

Test Scenario Coverage:
======================
1. Manual CDD-ODD alert creation across all REYL org units (Switzerland, Dubai, HR Swiss, HR Dubai, Procurement Swiss, Procurement Dubai)
2. Mandate customer mandatory selection in step 3
3. Subject customer selection in step 4 with AML role enforcement
4. Automatic main customer linking of selected mandate
5. Automatic linking of all mandate-connected customers to alert
6. To_Be_Reviewed flag set only for manually selected subjects
7. Alert status set to "Under Investigation"
8. Risk level tracking and updates

Data Generation:
===============
Run these scripts to generate batch data:

  python GEP-41-customers.py > CUSTOMERS_YYYYMMDD.txt
  python GEP-41-customer-customer-links.py > CUSTOMER_CUSTOMER_LINKS_YYYYMMDD.txt

where YYYYMMDD is the batch file date.

