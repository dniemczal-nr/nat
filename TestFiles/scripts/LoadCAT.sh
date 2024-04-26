#!/usr/bin/ksh
#-----------------------------------------------------------------------------
# Unpublished Work © 2019 BAE Systems Applied Intelligence Limited (Ireland). All rights Reserved.
# SCRIPT:	LoadCAT.sh
#
# PURPOSE:	it loads CAT (IFS) files the given OrgUnit. If the given orgunit is being processed now then the script return error
#
# Parameter: 1) CurrentDate - valid date which CAT files are going to be load for. Can be set as a paramater or loaded from the file(DNB specific for condition $DATE_FROM_FILE == "TRUE")
#			 2) Token_Type  - token type which is going to be created (DNB specific) 
#
# USAGE: ./LoadCAT.sh 20141123
#        ./LoadCAT.sh 20141123 CAT-LOAD
#
# USAGE(DATE_FROM_FILE)
#        ./LoadCAT.sh
#        ./LoadCAT.sh SHA-T1
#
#
# HISTORY:
# Ver.  Date       Author        Comment
#-----------------------------------------------------------------------------
# 1.0   18/02/2014 MM     		Initial version
# 2.0	28/05/3029 MM			DNB version
# 2.1	13/11/2019 WK			Added Token_Type parameter
# 2.2   07/01/2020 WK     		Added loading date from file
#-----------------------------------------------------------------------------
#
#
# Ensure that the correct environment is loaded
#env. parameters not set
EXIT_ERR_ENV=10 
if [ -z ${NETREVEAL_HOME} ] ; then
   echo "["`date`"] ERROR - NETREVEAL_HOME has to be setup" 
   exit ${EXIT_ERR_ENV}
fi 

. ${NETREVEAL_HOME}/PF_Scripts/SetParam.env

exec 3>&1 >> ${LOG_DIR}/ProcessingLog.log 2>&1

echo "["`date`"] PID=$$ $0 INFO - Starting with PARAM_1=$1 PARAM_2=$2"

# set variables
# -------------- input params validation ------------------
if [ $DATE_FROM_FILE == "TRUE" ] ; then
	case $# in
	0) read CURRENTDATE<$DATEFILE_PATH_DEFAULT
	   ;;
	1) read CURRENTDATE<$DATEFILE_PATH_DEFAULT
	   ;;
	*) 	echo "["`date`"] PID=$$ $0 ERROR - Incorrect number of parameters" 
		exit ${EXIT_ERR_PARAM}
	   ;;
	esac
else
	case $# in
	1) CURRENTDATE=$1
	   ;;
	2) CURRENTDATE=$1
	   ;;
	*) 	echo "["`date`"] PID=$$ $0 ERROR - Incorrect number of parameters" 
		exit ${EXIT_ERR_PARAM}
	   ;;
	esac
fi

# check a date format
#echo ${CURRENTDATE} |grep "[2][0][0-9][0-9][0-1][0-9][0-3][0-9]" >/dev/null
#if [ $? -ne 0 ]; then
# IKANO001-463: Improved date validation
CHECK_DATE=$(date -d "${CURRENTDATE}" "+%Y%m%d" 2>/dev/null)
if [ \( $? != 0 \) -o \( "${CURRENTDATE}" != "${CHECK_DATE}" \) ] ; then
   echo  "["`date`"] PID=$$ $0 ERROR - Incorrect value of parameter"
   echo "USAGE: 1) CURRENT_DATE: ${CURRENTDATE} has a wrong format, valid format is YYYYMMDD"
   exit ${EXIT_ERR_PARAM}
fi

#--- set token parameters ------
JOB_PARAMTERS="CURRENT_DATE=${CURRENTDATE}" 
#TOKEN_TYPE='CAT-LOAD'
if [ $DATE_FROM_FILE == "TRUE" ] ; then
	case $1 in
	"") TOKEN_TYPE='CAT-LOAD'
	   ;;
	"CAT-LOAD") TOKEN_TYPE='CAT-LOAD'
	   ;;
	"SHA-T1") TOKEN_TYPE='SHA-T1'
	   ;;  
	"SHA-T2") TOKEN_TYPE='SHA-T2'
	   ;;     
	*) 	echo "["`date`"] PID=$$ $0 ERROR - Incorrect parameter" 
		exit ${EXIT_ERR_PARAM}
	   ;;
	esac
else
	case $2 in
	"") TOKEN_TYPE='CAT-LOAD'
	   ;;
	"CAT-LOAD") TOKEN_TYPE='CAT-LOAD'
	   ;;
	"SHA-T1") TOKEN_TYPE='SHA-T1'
	   ;;  
	"SHA-T2") TOKEN_TYPE='SHA-T2'
	   ;;     
	*) 	echo "["`date`"] PID=$$ $0 ERROR - Incorrect parameter" 
		exit ${EXIT_ERR_PARAM}
	   ;;
	esac
fi
ORGUNIT='SHA'

TOKEN_RESULT=`sqlplus -s $ORA_CONN << EOF!
				set pause    off
  				set feedback off
  				set pagesize 0
  				whenever oserror exit FAILURE;
  				whenever sqlerror exit $EXIT_ERR_SQL;
  				set serveroutput on
				DECLARE
				  v_token_id INTEGER; 
				  v_token_result VARCHAR2(1000);
				  v_error_msg VARCHAR2(1000);
				BEGIN
				    v_token_id := pk_token_processing.f_init_token( '${ORGUNIT}', '${TOKEN_TYPE}','${JOB_PARAMTERS}', v_error_msg ); 
					IF v_token_id = -1 THEN
						dbms_output.put_line(v_error_msg);
					ELSE			
					   v_token_result := pk_token_processing.f_token_completed(v_token_id);
					   dbms_output.put_line(v_token_result); 
					END IF;   
				END;
  				/
  				exit
EOF!
`	   
if [ $? -ne 0 ]; then
	echo "["`date`"] PID=$$ $0 ERROR - Not completed for PARAM_1=$1: ${TOKEN_RESULT}  "
	exit ${EXIT_ERR_SQL}
fi

# format the exit code and the error message
RESULT=`echo ${TOKEN_RESULT} | awk -F":" '{print $1}'`
MESSAGE=`echo ${TOKEN_RESULT}`
echo "["`date`"] PID=$$ $0 INFO - ${TOKEN_RESULT}"
exit ${RESULT}	



 
