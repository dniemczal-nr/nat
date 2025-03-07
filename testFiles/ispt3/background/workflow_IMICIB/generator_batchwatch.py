status_codes = ["005",
    "080",
    "092",
    "046",
    "071",
    "091",
    "095",
    "085",
    "047",
    "103",
    "072",
    "102",
    "032",
    "070",
    "094",
    "016",
    "101",
    "054",
    "077",
    "036",
    "093",
    "002",
    "004",
    "084",
    "030",
    "090",
    "031",
    "096",
    "083",
    "081",
    "086",
    "099",
    "087",
    "098",
    "073",
    "079",
    "100",
    "033",
    "075",
    "035",
    "044",
    "078",
    "082",
    "051",
    "041",
    "042",
    "048",
    "088",
    "076",
    "034",
    "043",
    "074",
    "097"]
status_code_from_template = ":57A:00000001XXXX" 
with open("batchwatch_ISP-Madrid.txt") as f:
    messageTemplate = f.read()
    with open("batchwatch_ISP-Madrid_output.txt", "w") as w:
        for i in range(30):
            for status_code in status_codes:
                status_code_row = f":57A:{status_code}{i:05}XXXX"
                w.write(messageTemplate.replace(status_code_from_template, status_code_row))
                


