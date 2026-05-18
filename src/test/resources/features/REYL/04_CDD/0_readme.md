## Tests for CDD description

### General description of the test cases for CDD description

Tests can be run with @REYL_CDD tag or individual tags
Tests are grouped per ISPREYLGEP ticket.
There is 00_Preparation.feature which contains all the steps to prepare the env and load the data.

### ISPREYLGEP-30 Customer categories parametrisation

For this test we have one customer file loaded in prepararation directory.



Preconditions (common to all tests)
•	LOOKUP_RANGE
◦	RANGE_TYPE = 'BO_ROLE_TYPE_PERCENT_OWNERSHIP'
◦	One row exists with:
▪	RANGE_NAME =
▪	RANGE_MIN = X
▪	RANGE_MAX = Y
•	Two customers exist:
◦	Customer A
▪	CUSTOMER_ID = A
▪	NEED_RESCORE_FLAG = 'Y'
◦	Customer B
▪	CUSTOMER_ID = B
▪	NEED_RESCORE_FLAG <> 'Y'
•	Category conditions are valid (category in config or NULL).
•	Link direction:
◦	CUSTOMER1_ID = A
◦	CUSTOMER2_ID = B
•	Only the ownership condition or link validity changes per test.

TC‑09: Ownership below RANGE_MIN
Purpose  Verify that ownership below the minimum threshold does not trigger inclusion.
Given
•	PERCENTAGE_OWNERSHIP < RANGE_MIN
•	Active link (TO_TIMESTAMP = 31‑12‑9999)
When
•	The view V_CDD_CUSTOMER_INSCOPE is queried
Then
•	Customer B is NOT included
•	Ownership link is ignored
•	Customer A remains in scope (direct flag)

TC‑10: Ownership equals RANGE_MIN
Purpose  Verify inclusive lower bound of ownership range.
Given
•	PERCENTAGE_OWNERSHIP = RANGE_MIN
•	Active link
When
•	The view is queried
Then
•	Customer B IS included
•	Link is treated as valid
•	Inclusion occurs via ownership path

TC‑11: Ownership within range
Purpose  Verify normal in‑range behaviour.
Given
•	RANGE_MIN < PERCENTAGE_OWNERSHIP < RANGE_MAX
•	Active link
When
•	The view is queried
Then
•	Customer B IS included
•	Link qualifies Customer B for rescore scope

TC‑12: Ownership equals RANGE_MAX
Purpose  Verify inclusive upper bound of ownership range.
Given
•	PERCENTAGE_OWNERSHIP = RANGE_MAX
•	Active link
When
•	The view is queried
Then
•	Customer B IS included
•	Upper boundary condition works as expected

TC‑13: Ownership above RANGE_MAX
Purpose  Ensure ownership above the defined maximum is excluded.
Given
•	PERCENTAGE_OWNERSHIP > RANGE_MAX
•	Active link
When
•	The view is queried
Then
•	Customer B is NOT included
•	Link does not qualify despite being active

TC‑14: Link type mismatch
Purpose  Ensure only lookup‑configured link types are considered.
Given
•	LINK_TYPE has no matching row in LOOKUP_RANGE
•	Ownership percentage would otherwise be in-range
•	Active link
When
•	The view is queried
Then
•	Customer B is NOT included
•	Link is ignored entirely
•	Demonstrates configuration‑driven behaviour

TC‑15: Inactive customer‑customer link
Purpose  Ensure historical or inactive links are excluded.
Given
•	Ownership percentage is within range
•	LINK_TYPE exists in LOOKUP_RANGE
•	TO_TIMESTAMP ≠ 31‑12‑9999
When
•	The view is queried
Then
•	Customer B is NOT included
•	Only active links can drive inclusion

Coverage Guarantee
Together these tests validate:
✅ Inclusive range logic (>= RANGE_MIN, <= RANGE_MAX)  ✅ Strict dependency on lookup configuration  ✅ Proper enforcement of link activity window  ✅ No accidental inclusion outside intended ownership rules

If you want next, I can:
•	Convert these into utPLSQL tests
•	Provide minimal INSERT scripts to cover all cases
