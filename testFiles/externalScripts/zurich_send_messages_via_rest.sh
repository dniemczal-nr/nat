#!/bin/bash

if [ $# -ne 2 ]; then
  echo -e "Error: Two arguments required (SERVERS_GROUP (e.g. dev1, dev2, qa1, qa2...), MESSAGES_FILE)!"
  exit 1
fi

SERVERS_GROUP=$1
MESSAGES_FILE=$2

# Colors

# Reset
Color_Off='\033[0m'       # Text Reset
Red='\033[0;31m'          # Red
Green='\033[0;32m'        # Green
Yellow='\033[0;33m'       # Yellow

# Loading URLs
source zurich_rest.properties

# [TBD] Forcing admin since something is wrong with USER=admin comming from source file
USER=admin

# Lowercase SERVERS_GROUP
SERVERS_GROUP=${SERVERS_GROUP,,}

# Remove newlines
URL_TOKEN=${URL_TOKEN%$'\r'}
URL_REST=${URL_REST%$'\r'}
TEMP_SUMMARY_FILE=temp_summary.txt

# Output file
CURRENT_TS=$(date "+%Y-%m-%d_%H%M%S")
DIFF_CNT=0
REC_CNT=1
HIT_CNT=0
NOHIT_CNT=0
ERR_CNT=0
EXPHIT_CNT=0
EXPNOHIT_CNT=0
EXPUNKOWN_CNT=0

if [ -f "$MESSAGES_FILE" ]; then
  OUTPUT_FILE=$MESSAGES_FILE"-results-"$CURRENT_TS".xml"
  echo -e "Asking for token as "$USER"/"$PASSWORD" at: "$URL_TOKEN
  TOKEN=$(curl -s --user $USER:$PASSWORD -X POST $URL_TOKEN | grep -o '"access_token":"[^"]*"' | awk -F':' '{print $2}' | tr -d '"')
  if [ -z "$TOKEN" ]; then
    echo -e "No token!"
    echo -e "ERROR details:"
    curl -v --user $USER:$PASSWORD -X POST $URL_TOKEN
    echo -e ""
    exit 1
  else
    # Initializing output file
    echo -e "Token received: "$TOKEN
    echo -e "Processing: "$MESSAGES_FILE
    echo -e "<result>" > $OUTPUT_FILE 
    echo -e "<timestamp>"$CURRENT_TS"</timestamp>" >> $OUTPUT_FILE 
    echo -e "<input_file>"$MESSAGES_FILE"</input_file>" >> $OUTPUT_FILE 
    echo -e "<token>"$TOKEN"</token>" >> $OUTPUT_FILE  
    echo -e "<url_token>"$URL_TOKEN"</url_token>" >> $OUTPUT_FILE 
    echo -e "<url_rest>"$URL_REST"</url_rest>" >> $OUTPUT_FILE 
    echo -e "<messages>" >> $OUTPUT_FILE 
    while read LINE; do
      # Replacing & with %26
      if [[ $LINE = *"&"* ]]; then
        echo -e ${Yellow}"Message "$REC_CNT": Replacing & with %26 to send the message via cURL"${Color_Off}
        LINE="${LINE//&/%26}"
      fi
      LINE="${LINE//&/%26}"
      # Sending message
      CURL_OUTPUT=$(curl -s -L -X POST ''$URL_REST'' -H 'Content-Type: application/xml' -H 'Authorization: Bearer '$TOKEN'' --data ''"$LINE"'')
      # Actual results
      if [[ "$CURL_OUTPUT" == *"<value><![CDATA[NOHIT]]></value>"* ]]; then
        RESPONSE="NOHIT"
        NOHIT_CNT=$((NOHIT_CNT+1))
      elif [[ "$CURL_OUTPUT" == *"<value><![CDATA[HIT]]></value>"* ]]; then
        RESPONSE="HIT"
        HIT_CNT=$((HIT_CNT+1))
      else
        RESPONSE="ERROR"
        ERR_CNT=$((ERR_CNT+1))
      fi
      # Expected results
      if [[ "$LINE" == *"<expected_response>NOHIT</expected_response>"* ]]; then
        EXPECTED_RESPONSE="NOHIT"
        EXPNOHIT_CNT=$((EXPNOHIT_CNT+1))
      elif [[ "$LINE" == *"<expected_response>HIT</expected_response>"* ]]; then
        EXPECTED_RESPONSE="HIT"
        EXPHIT_CNT=$((EXPHIT_CNT+1))
      else
        EXPECTED_RESPONSE="N/A"
        EXPUNKOWN_CNT=$((EXPUNKOWN_CNT+1))
      fi
      # Finalizing output file for given message
      echo -e "<message>" >> $OUTPUT_FILE
      echo -e "<response>"$RESPONSE"</response>" >> $OUTPUT_FILE
      echo -e "<expected_response>"$EXPECTED_RESPONSE"</expected_response>" >> $OUTPUT_FILE
      echo -e "<input_message>"$LINE"</input_message>" >> $OUTPUT_FILE
      echo -e "<output_message>"$CURL_OUTPUT"</output_message>" >> $OUTPUT_FILE
      echo -e "</message>" >> $OUTPUT_FILE
      if [[ $RESPONSE != $EXPECTED_RESPONSE ]]; then
        DIFF_CNT=$((DIFF_CNT+1))
        if [[ $RESPONSE == "ERROR" ]]; then
          echo -e ${Red}"Message "$REC_CNT": Response: "$RESPONSE" Expected: "$EXPECTED_RESPONSE${Color_Off}
        else
          echo -e ${Yellow}"Message "$REC_CNT": Response: "$RESPONSE" Expected: "$EXPECTED_RESPONSE${Color_Off}
        fi
      else
        echo -e ${Green}"Message "$REC_CNT": Response: "$RESPONSE" Expected: "$EXPECTED_RESPONSE${Color_Off}
      fi
      REC_CNT=$((REC_CNT+1))
    done < "$MESSAGES_FILE"
    # Finanalizing script and displaying results summary
    echo -e "</messages>" >> $OUTPUT_FILE 
    echo -e "</result>" >> $OUTPUT_FILE
    echo -e ${Green}"Done!"${Color_Off}
    echo -e "Summary:"
    echo -e "Response|Actual|Expected" > $TEMP_SUMMARY_FILE
    echo -e "HIT|"$HIT_CNT"|"$EXPHIT_CNT >> $TEMP_SUMMARY_FILE
    echo -e "NOHIT|"$NOHIT_CNT"|"$EXPNOHIT_CNT >> $TEMP_SUMMARY_FILE
    echo -e "ERROR/UNKNOWN|"$ERR_CNT"|"$EXPUNKOWN_CNT >> $TEMP_SUMMARY_FILE
    column $TEMP_SUMMARY_FILE -t -s "|" 
    if [ -f "$TEMP_SUMMARY_FILE" ]; then
      rm -f $TEMP_SUMMARY_FILE
    fi
    if [[ $DIFF_CNT != 0 ]]; then
      echo -e ${Yellow}"WARN! Responses not matching expectations: "$DIFF_CNT${Color_Off}
    fi
    echo -e "Detailed results and in/out messages stored at: "$OUTPUT_FILE
  fi
else
  echo -e "File $MESSAGES_FILE does not exist!"
  exit 1
fi