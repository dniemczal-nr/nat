Test Data Generator Assistant
Overview
This project is a proof of concept for a test data generator assistant, designed to enhance test and test data generation using agentic AI. The solution aims to generate comprehensive tests with sufficient test data by leveraging exemplar messages, datasource information, and custom prompts.

Project Structure
The project is organized into several components:

Master Script: A shell script that orchestrates the execution of the underlying Python scripts.
Python Scripts: Perform the data generation tasks based on the project specifications.
Resources: Contains exemplar messages, datasource information, and custom prompts.
Output Directory: Stores the generated test messages and documentation for each check.
Requirements
Shell environment to execute master scripts.
Python 3.x to run the underlying Python scripts.
Access to GenAI endpoint for data generation.
Setup
Clone the repository: bash git clone <repository-url> cd test-data-generator-assistant

Install requirements: Ensure you have Python 3.x installed and set up any necessary dependencies by running: bash pip install -r requirements.txt

Configure Environment: Ensure access to the necessary GenAI endpoint and set up any required environment variables.

Usage
Prepare Resources:

Place the exemplar messages and datasource information in ./resources/common_resources/.
Ensure the specification is parsed to .txt format.
Execute the Master Script: Run the master shell script to start the test data generation process: bash ./run.sh This script executes the sequence of Python scripts which process data and generate tests.

Check Output:

Navigate to the ./output/ directory to find individual directories for each check.
Each directory contains:
Generated test messages (test data files).
A markdown file describing the test cases.
A record of expected screenings on the watchlist.
Customization
Modify the prompt/information in ./resources/common_resources/ to tailor the data generation prompts according to specific requirements.
Update Python scripts to adjust specifications, checks, or logic as needed.