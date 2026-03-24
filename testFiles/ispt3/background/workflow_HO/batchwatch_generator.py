import random
import string

template_message = """<Body>
<EimHdr xmlns="urn:norkom:xsd:EimHdr">
<CustomeValues>
<AssignedUnit>0306900000</AssignedUnit>
<CutOff>27/03/2025 14:25:25</CutOff>
<PaymentUniqueID>22381</PaymentUniqueID>
</CustomeValues>
<MessageValues>
<Direction>O</Direction>
</MessageValues>
</EimHdr>
<MTHdr xmlns="urn:norkom:xsd:MTHdr">
<Content><![CDATA[
{1:F01BCITITMMXXXX0000000000}{2:O7001234567890BCITITMMXXXX00000000001234567890N}{4:
:27:1/1
:40A:IRREVOCABLE
:20:DC123456789
:31C:231020
:35B:/%35_text%/%35_text%/%35_text%
:40E:UCPURR
:31D:231220place
:59:Jane Smith Enterprises
456 Commerce Rd.
Tradeville, 67890
Another Country
:32B:USD100000,
:39A:10/10
:41D:JOINT STOCK COMPANY ALFA-BANK
JOINT STOCK COMPANY ALFA-BANK
JOINT STOCK COMPANY ALFA-BANK
JOINT STOCK COMPANY ALFA-BANK
:42C:SIGHT
:42A:DEUTDEFFXXX
:43P:NO
:43T:NO
:44A:FOB NEW YORK
:44B:PORT OF LONDON
:44E:231020
:44F:231120
:44C:231220
:45A:1000 BOXES OF ELECTRONIC COMPONENTS AS PER PROFORMA INVOICE 12345 DATED 20 OCT 2023
:46A:1. SIGNED COMMERCIAL INVOICE IN 3 COPIES
2. PACKING LIST IN 2 COPIES
3. BILL OF LADING
:47A:LATEST SHIPMENT DATE 30 DAYS AFTER LC ISSUANCE
:49:CONFIRM
:53A:REIMBANKBICXXX
:57A:00500000XXXX
:72:/BENEFRES/BENEFICIARY REQUESTS ADVISE WHEN SHIPMENT IS MADE
-}        ]]></Content>
</MTHdr>
</Body>
"""
coded_status_line = ":57A:00500000XXXX"
template_status = "005"
template_unique_id = "22381"
number_of_messages_per_file = 31  # 0 means all messages in one file
number_of_transactions_per_status = 20
statuses = [
    "S_WLM_WL_002",  # New
    "S_WLM_WL_109",  # Match Excluded
    "S_WLM_WL_110",  # Released (ME)
    "S_WLM_WL_005",  # Assigned
    "S_WLM_WL_030",  # Pending RFI
    "S_WLM_WL_031",  # Possible True Hit
    "S_WLM_WL_032",  # False Positive
    "S_WLM_WL_004",  # Pending
    "S_WLM_WL_033",  # Released L1
    "S_WLM_WL_061",  # Released L1 (M)
    "S_WLM_WL_034",  # Under Investigation L1
    "S_WLM_WL_035",  # Released L1 (S)
    "S_WLM_WL_016",  # Linked
    "S_WLM_WL_036",  # Linked - Released L2
    "S_WLM_WL_037",  # Linked - Blocked L2
    "S_WLM_WL_081",  # QA Review (WLM TF)
    "S_WLM_WL_073",  # QA Review (WLM TF) (M)
    "S_WLM_WL_099",  # QA Review (WLM TF) (L2)
    "S_WLM_WL_063",  # Blocked L1 (M)
    "S_WLM_WL_041",  # To Be Escalated To L2
    "S_WLM_WL_042",  # To Be Escalated To L2 (S)
    "S_WLM_WL_043",  # Under Investigation L2
    "S_WLM_WL_091",  # Block Proposed L2 (M)
    "S_WLM_WL_120",  # Block Investigation L2
    "S_WLM_WL_055",  # Blocked L2
    "S_WLM_WL_044",  # Released L2
    "S_WLM_WL_079",  # Release Proposed L2 (M)
    "S_WLM_WL_089",  # Closed - Massive closure
    "S_WLM_WL_072",  # Blocked and Rejected L1 (M)
    "S_WLM_WL_121",  # Blocked and Rejected L2
    "S_WLM_WL_122"  # Blocked and Freezed L2
]
file_name_template = "batchwatch_IntesaSanpaolo!xyz!.txt"
file_name_replacement_template = "!xyz!"
# randomize also one of the strings...
string_to_randomize = "FOB NEW YORK"
current_count = 0
all_messages = []
file_count = 1


def generate_random_id(length=8):
    return ''.join(random.choices(string.digits, k=length))


def get_status_code(status):
    return status.split("_")[-1]


messages_buffer = []
for status in statuses:
    status_code = get_status_code(status)
    coded_status_line_modified = coded_status_line.replace(template_status, status_code)
    for i in range(number_of_transactions_per_status):
        unique_id = generate_random_id()
        message = (template_message
                   .replace(coded_status_line, coded_status_line_modified)
                   .replace(template_unique_id, unique_id)
                     .replace(string_to_randomize, f"FOB {unique_id}")
                   )
        all_messages.append(message)
        
if number_of_messages_per_file == 0:
    number_of_messages_per_file = len(all_messages)
    
for i, message in enumerate(all_messages):
    messages_buffer.append(message)
    current_count += 1
    if current_count >= number_of_messages_per_file:
        file_name = file_name_template.replace(file_name_replacement_template, f"{file_count:02d}")
        with open(file_name, 'w') as f:
            f.write(''.join(messages_buffer))
        print(f"Generated file: {file_name} with {len(messages_buffer)} messages.")
        file_count += 1
        current_count = 0
        messages_buffer = []