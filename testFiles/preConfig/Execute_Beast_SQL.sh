#!/bin/bash

#####################################################
## RBG V9 Upgrade                                  ##
## Date         : 01 JUL 2024
##Description   : Middleware solution for BEAST SQL
## Author       : Maciej Kaftanski                 ##
#####################################################


db_login="${1}/${1}@rbiv92.db.fs.caws.local:1521/ORA19"


if [ "$2" = "1" ]; then
sqlplus -s $db_login << eof_disp > log_beast_file_$$.log

@/home/ec2-user/IDC_35526_INSERT_INTO_LOOKUP_BLOCK_v1.sql
@/home/ec2-user/IDC_35526_INSERT_RB_EMAIL_TEMPLATES_v1.sql

exit
eof_disp

fi

if [ "$2" = "2" ]; then
sqlplus -s $db_login << eof_disp > log_beast_file_$$.log

@/home/ec2-user/IDC_34563_update92_match_type_v1.sql

exit
eof_disp

fi

if [ "$2" = "3" ]; then
sqlplus -s $db_login << eof_disp > log_beast_file_$$.log

@/home/ec2-user/IDC_34563_cleanup92_v3.sql
@/home/ec2-user/IDC_34563_deactivate_CATP_IBLs92_v2.sql

exit
eof_disp

fi

if [ "$2" = "4" ]; then
sqlplus -s $db_login << eof_disp > log_beast_file_$$.log

@/home/ec2-user/RBIV9UPGDR-712_Insert_Data_source_Field.sql
@/home/ec2-user/01_CREATE_RBI_H_TABLES_WLM.sql

exit
eof_disp

fi

if [ "$2" = "5" ]; then
sqlplus -s $db_login << eof_disp > log_beast_file_$$.log

@/home/ec2-user/IDC_39872_preimport_cleanup92_v1.sql

exit
eof_disp

fi

if [ "$2" = "5" ]; then
sqlplus -s $db_login << eof_disp > log_beast_file_$$.log

@/home/ec2-user/IDC_39872_postimport_cleanup92_v1.sql

exit
eof_disp

fi