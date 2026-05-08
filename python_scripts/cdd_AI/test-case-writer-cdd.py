import requests
import json

def query_workbench(payload):
    """Query the API with retries and error handling."""
    
    base_url = "https://apim-fsbu-llm-api.azure-api.net/llms/openai/v1"
    api_key = "73ffaa82f00a415d968faf3da1e4cf7d"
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

custom_prompt_01 = open("common_resources/prompt_1.md", "r").read()

attachments = [
    "specification_chapters/1__Introduction.md",
    "specification_chapters/2__Introduction.md",
    "specification_chapters/3__Risk_Scoring_Overview_in_Customer_Due_Diligence_Know_Your.md",
    "specification_chapters/4__Detection_Configuration_for_CDD_KYC_Customer_Scoring_Overview.md",
    "specification_chapters/5__Risk_Model_Configuration.md",
    "specification_chapters/6__Alerting_Rules.md",
    "specification_chapters/7__Detection_Configuration.md",
    "specification_chapters/Appendix_A_KYC_Risk_Infolists.md",
    "specification_chapters/Appendix_B_Batch_ODD_Scoring_Triggers.md",
]

output_list = ["output/" + att + "_output.txt" for att in attachments]

for att, out in zip(attachments, output_list):
    with open(att, "r") as file:
        content = file.read()
        question = custom_prompt_01 + "\n\n" + content + "\n\n"
        payload = {"question": question}
        output = query_workbench(payload)
        with open(out, "w") as output_file:
            output_file.write(output)


