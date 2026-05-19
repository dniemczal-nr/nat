import requests
import time
import json

def query_workbench(payload):
    """Query the API with retries and error handling."""
    base_url = ""
    api_key = ""
    model = "gpt4-advanced"

    headers = {
        "Content-Type": "application/json",
        "api-key": api_key
    }

    data = {
        "model": model,
        "messages": [
            {"role": "user", "content": payload["question"]}
        ],
        "stream": True  # Enable streaming, as expected
    }

    response = requests.post(f"{base_url}/chat/completions", headers=headers, json=data, stream=True)

    if response.status_code == 200:
        full_response = ""

        for line in response.iter_lines():
            if line:  # Ensure the line is not empty
                try:
                    json_data = line.decode("utf-8").strip()
                    if json_data.startswith("data: "):
                        json_data = json_data[len("data: "):]
                        chunk_data = json.loads(json_data)

                        if 'choices' in chunk_data:
                            for choice in chunk_data['choices']:
                                if 'delta' in choice and 'content' in choice['delta']:
                                    full_response += choice['delta']['content']
                except json.JSONDecodeError:
                    pass
    else:
        pass

    return full_response

def query(api_url, payload):
    """Send a POST request to the provided API with the given payload."""
    try:
        response = requests.post(api_url, json=payload)
        response.raise_for_status()
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error querying API: {e}")
        return {}

def extract_text(message):
    """Extract and nicely format the 'text' content from API response."""
    text_response = message.get('text', '')
    if not text_response:
        return message

    # Convert markdown to plain text for readability
    formatted_text = (
        text_response
        .replace('**', '') # Remove markdown bold
        .replace('  \n', '\n') # Normalize line breaks
        .strip()
    )
    return formatted_text

custom_prompt_01 = open("resources/common_resources/custom_prompt_01.txt", "r").read()
custom_prompt_02 = open("resources/common_resources/custom_prompt_02.txt", "r").read()
eu_frozen_list = open("resources/common_resources/eu_frozen_list.txt", "r").read()
exemplar_messages = open("resources/common_resources/exemplar_messages.xml", "r").read()
orgunit_codes = open("resources/common_resources/orgunit_codes.txt", "r").read()

API_URL = "http://aiassistant.ispds.fs.caws.local:3000/api/v1/prediction/19aa0735-9a4c-4920-800e-ccf0ec7c6f4f"
MAX_RETRIES = 5
RETRY_DELAY = 30  # seconds

check_list = [
    "resources/checks/14_9_1_delta.txt",
    "resources/checks/14_9_1_full.txt",
    "resources/checks/14_9_10_delta.txt",
    "resources/checks/14_9_10_full.txt",
    "resources/checks/14_9_2_delta.txt",
    "resources/checks/14_9_2_full.txt",
    "resources/checks/14_9_3_delta.txt",
    "resources/checks/14_9_3_full.txt",
    "resources/checks/14_9_4_delta.txt",
    "resources/checks/14_9_4_full.txt",
    "resources/checks/14_9_5_delta.txt",
    "resources/checks/14_9_5_full.txt",
    "resources/checks/14_9_6_delta.txt",
    "resources/checks/14_9_6_full.txt",
    "resources/checks/14_9_7_delta.txt",
    "resources/checks/14_9_7_full.txt",
    "resources/checks/14_9_8_delta.txt",
    "resources/checks/14_9_8_full.txt",
    "resources/checks/14_9_9_delta.txt",
    "resources/checks/14_9_9_full.txt",
]

check_output_list = [check + "_output.txt" for check in check_list]

for check in check_list:
    with open(check, "r") as file:
        content = file.read()
        question = custom_prompt_01 + "\n\n" + content + "\n\n"
        question += eu_frozen_list + "\n\n" + exemplar_messages + "\n\n" + orgunit_codes + "\n\n"
        payload = {"question": question}
        output = query_workbench(payload)
        with open(check + "_output.txt", "w") as output_file:
            output_file.write(output)


for output_file in check_output_list:
    with open(output_file, "r") as file:
        for line in file:
            if "{" in line and "}" in line:
                test_name = line[line.find("{")+1:line.find("}")]
                question = custom_prompt_02
                question += f"\n\nTest name: {test_name}\n\n"
                question += line.strip() + "\n\n"
                question += eu_frozen_list + "\n\n" + exemplar_messages + "\n\n" + orgunit_codes + "\n\n"
                payload = {"question": question}
                print(payload)

                for attempt in range(MAX_RETRIES):
                    try:
                        output = query_workbench(payload)

                        with open(test_name + "_output.txt", "w") as test_output_file:
                            test_output_file.write(output)
                        break  # Exit the retry loop if successful
                    except Exception as e:
                        print(f"Error processing test {test_name} on attempt {attempt + 1}: {e}")
                        if attempt < MAX_RETRIES - 1:
                            print(f"Retrying in {RETRY_DELAY} seconds...")
                            time.sleep(RETRY_DELAY)
                        else:
                            print(f"Failed to process test {test_name} after {MAX_RETRIES} attempts.")
