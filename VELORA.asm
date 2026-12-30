.MODEL TINY
.CODE

JUMPS
ORG 100H

ENTRY:
JMP START

; ============================================================
; DATA - BOOT
; ============================================================

TITLE1 DB 13,10,"========================================$"
TITLE2 DB 13,10,"       VELORA-X SPACECRAFT SYSTEM$"
TITLE3 DB 13,10,"        8086 SECURITY CONTROL$"

BOOT1 DB 13,10,13,10,"Initializing Security System...$"
BOOT2 DB 13,10,"CPU STATUS       : ONLINE$"
BOOT3 DB 13,10,"MEMORY STATUS    : OK$"
BOOT4 DB 13,10,"LIFE SUPPORT     : ONLINE$"
BOOT5 DB 13,10,"COMMUNICATION    : ONLINE$"
BOOT6 DB 13,10,"SECURITY         : ACTIVE$"

PRESS DB 13,10,13,10,"Press any key...$"
CRLF DB 13,10,"$"

; ============================================================
; LOGIN
; ============================================================

LOGIN_TITLE DB 13,10,13,10,"========== SECURE LOGIN ==========$"

USER1 DB 13,10,"1. CREW$"
USER2 DB 13,10,"2. ENGINEER$"
USER3 DB 13,10,"3. COMMANDER$"

CHOOSE DB 13,10,"Enter choice: $"
PIN_MSG DB 13,10,"Enter PIN: $"

WRONG DB 13,10,"ACCESS DENIED!$"
SUCCESS DB 13,10,"ACCESS GRANTED!$"
ATTEMPT_MSG DB 13,10,"Failed Attempts : $"

LOCK_TITLE DB 13,10,13,10,"!!!!!!!!!!!!!!!!!!!!!!!!!!!!$"
LOCK_MSG DB 13,10,"   AUTHENTICATION LOCKED$"
LOCK_MSG2 DB 13,10,"3 FAILED ATTEMPTS DETECTED$"
COMMANDER_REQUIRED DB 13,10,"Commander Override Required.$"

OVERRIDE_PIN DB 13,10,"Enter Commander PIN: $"
OVERRIDE_OK DB 13,10,"COMMANDER OVERRIDE ACCEPTED!$"
OVERRIDE_BAD DB 13,10,"OVERRIDE FAILED!$"

; ============================================================
; ACCESS DENIED
; ============================================================

ACCESS_TITLE DB 13,10,13,10,"========== ACCESS DENIED ==========$"
ACCESS_MSG DB 13,10,"Insufficient Clearance Level!$"
UNAUTHORIZED_MSG DB 13,10,"Unauthorized access detected!$"

; ============================================================
; CREW MENU
; ============================================================

CREW_TITLE DB 13,10,13,10,"========== CREW CONTROL ==========$"

CREW1 DB 13,10,"1. Engine Control [LOCKED]$"
CREW2 DB 13,10,"2. Navigation     [LOCKED]$"
CREW3 DB 13,10,"3. Life Support$"
CREW4 DB 13,10,"4. System Status$"
CREW5 DB 13,10,"5. Logout$"

; ============================================================
; ENGINEER MENU
; ============================================================

ENG_TITLE DB 13,10,13,10,"========== ENGINEER CONTROL ==========$"

ENG1 DB 13,10,"1. Engine Control$"
ENG2 DB 13,10,"2. Navigation$"
ENG3 DB 13,10,"3. Life Support$"
ENG4 DB 13,10,"4. System Status$"
ENG5 DB 13,10,"5. Security Log$"
ENG6 DB 13,10,"6. Secure Communication$"
ENG7 DB 13,10,"7. Logout$"

; ============================================================
; COMMANDER MENU
; ============================================================

CMD_TITLE DB 13,10,13,10,"========== COMMANDER CONTROL ==========$"

CMD1 DB 13,10,"1. Engine Control$"
CMD2 DB 13,10,"2. Navigation$"
CMD3 DB 13,10,"3. Life Support$"
CMD4 DB 13,10,"4. System Status$"
CMD5 DB 13,10,"5. Security Log$"
CMD6 DB 13,10,"6. Secure Communication$"
CMD7 DB 13,10,"7. Emergency Lockdown$"
CMD8 DB 13,10,"8. Logout$"
CMD9 DB 13,10,"9. Shutdown System$"

; ============================================================
; ENGINE
; ============================================================

ENGINE_TITLE DB 13,10,13,10,"========== ENGINE CONTROL ==========$"

ENGINE_ON DB 13,10,"Engine Status : ONLINE$"
ENGINE_OFF DB 13,10,"Engine Status : STANDBY$"

ENGINE1 DB 13,10,"1. Start Engine$"
ENGINE2 DB 13,10,"2. Shutdown Engine$"
ENGINE3 DB 13,10,"3. Back$"

ENGINE_STARTED DB 13,10,"Engine started successfully.$"
ENGINE_STOPPED DB 13,10,"Engine placed in standby.$"

; ============================================================
; NAVIGATION
; ============================================================

NAV_TITLE DB 13,10,13,10,"========== NAVIGATION ==========$"
NAV1 DB 13,10,"Navigation Status : ONLINE$"
NAV2 DB 13,10,"Current Course    : ORBITAL TRANSFER$"
NAV3 DB 13,10,"Navigation Core   : STABLE$"

; ============================================================
; LIFE SUPPORT
; ============================================================

LIFE_TITLE DB 13,10,13,10,"========== LIFE SUPPORT ==========$"
OXYGEN DB 13,10,"Oxygen Level : 94%$"
TEMP DB 13,10,"Temperature  : 22 C$"
PRESSURE DB 13,10,"Pressure     : NORMAL$"

; ============================================================
; SYSTEM STATUS
; ============================================================

STATUS_TITLE DB 13,10,13,10,"========== SYSTEM STATUS ==========$"

STAT_ENGINE DB 13,10,"Engine        : $"
STAT_ENGINE_ON DB "ONLINE$"
STAT_ENGINE_OFF DB "STANDBY$"

STAT_NAV DB 13,10,"Navigation    : ONLINE$"
STAT_LIFE DB 13,10,"Life Support  : STABLE$"
STAT_COMM DB 13,10,"Communication : ONLINE$"
STAT_SECURITY DB 13,10,"Security      : ACTIVE$"
STAT_CLEARANCE DB 13,10,"Clearance     : $"
STAT_SCORE DB 13,10,"Threat Score  : $"
STAT_LEVEL DB 13,10,"Threat Level  : $"

CREW_TEXT DB "CREW$"
ENGINEER_TEXT DB "ENGINEER$"
COMMANDER_TEXT DB "COMMANDER$"

LOW_TEXT DB "LOW$"
MEDIUM_TEXT DB "MEDIUM$"
HIGH_TEXT DB "HIGH$"
CRITICAL_TEXT DB "CRITICAL$"

; ============================================================
; EMERGENCY LOCKDOWN
; ============================================================

LOCKDOWN_TITLE DB 13,10,13,10,"!!!!!!!!!!!!!!!!!!!!!!!!!!!!$"
LOCKDOWN_TITLE2 DB 13,10,"     EMERGENCY LOCKDOWN$"
LOCKDOWN_TITLE3 DB 13,10,"!!!!!!!!!!!!!!!!!!!!!!!!!!!!$"

LOCK_ENGINE DB 13,10,"ENGINE        : LOCKED$"
LOCK_NAV DB 13,10,"NAVIGATION    : LOCKED$"
LOCK_COMM DB 13,10,"COMMUNICATION : SECURED$"
LOCK_LIFE DB 13,10,"LIFE SUPPORT  : PROTECTED$"

LOCK_OVERRIDE DB 13,10,13,10,"Commander override required.$"

; ============================================================
; SECURITY LOG
; ============================================================

LOG_TITLE DB 13,10,13,10,"========== SECURITY LOG ==========$"
LOG_LINE DB 13,10,"----------------------------$"

LOG1 DB 13,10,"[01] SYSTEM BOOT$"
LOG2 DB 13,10,"[02] LOGIN SUCCESS$"
LOG3 DB 13,10,"[03] WRONG PIN$"
LOG4 DB 13,10,"[04] UNAUTHORIZED ACCESS$"
LOG5 DB 13,10,"[05] AUTHENTICATION LOCKED$"
LOG6 DB 13,10,"[06] THREAT LEVEL HIGH$"
LOG7 DB 13,10,"[07] EMERGENCY LOCKDOWN$"
LOG8 DB 13,10,"[08] COMMANDER OVERRIDE$"
LOG9 DB 13,10,"[09] FAILED OVERRIDE$"
LOG10 DB 13,10,"[10] LOGOUT$"
LOG11 DB 13,10,"[11] SECURE COMMUNICATION$"

LOG_BUFFER DB 20 DUP(0)
LOG_COUNT DB 0

; ============================================================
; XOR SECURE COMMUNICATION
; ============================================================

COMM_TITLE DB 13,10,13,10,"========== SECURE COMMUNICATION ==========$"
COMM_ORIGINAL DB 13,10,"Original Message : VELORA SECURE$"
COMM_KEY DB 13,10,"XOR Key          : 5AH$"
COMM_ENCRYPTED DB 13,10,"XOR Encrypted    : $"
COMM_DECRYPTED DB 13,10,"XOR Decrypted    : $"
COMM_STATUS DB 13,10,"Transmission     : SECURED$"

COMM_MESSAGE DB "VELORA SECURE"
COMM_BUFFER DB 13 DUP(0)

; ============================================================
; SHUTDOWN
; ============================================================

GOODBYE DB 13,10,"Logging out...$"

SHUTDOWN_MSG DB 13,10,13,10,"VELORA-X SYSTEM SHUTDOWN COMPLETE.$"

; ============================================================
; VARIABLES
; ============================================================

USER_LEVEL DB 0
LOGIN_ATTEMPTS DB 0

THREAT_SCORE DB 0

; 0 = LOW/MEDIUM
; 1 = HIGH
; 2 = CRITICAL

THREAT_STAGE DB 0

; 0 = normal
; 1 = lockdown

LOCKDOWN_FLAG DB 0

; 0 = standby
; 1 = online

ENGINE_STATE DB 1

PINBUF DB 4 DUP(0)

; ============================================================
; START
; ============================================================

START:

CALL CLEAR_SCREEN

LEA DX,TITLE1
CALL PRINT

LEA DX,TITLE2
CALL PRINT

LEA DX,TITLE3
CALL PRINT

LEA DX,BOOT1
CALL PRINT

LEA DX,BOOT2
CALL PRINT

LEA DX,BOOT3
CALL PRINT

LEA DX,BOOT4
CALL PRINT

LEA DX,BOOT5
CALL PRINT

LEA DX,BOOT6
CALL PRINT

MOV AL,1
CALL ADD_LOG

LEA DX,PRESS
CALL PRINT

CALL WAIT_KEY

; ============================================================
; MAIN LOOP
; ============================================================

MAIN_LOOP:

CALL LOGIN

CMP USER_LEVEL,1
JNE MAIN_CHECK_ENGINEER

CALL CREW_MENU
JMP MAIN_LOOP

MAIN_CHECK_ENGINEER:

CMP USER_LEVEL,2
JNE MAIN_COMMANDER

CALL ENGINEER_MENU
JMP MAIN_LOOP

MAIN_COMMANDER:

CALL COMMANDER_MENU
JMP MAIN_LOOP

; ============================================================
; LOGIN
; ============================================================

LOGIN:

MOV LOGIN_ATTEMPTS,0

LOGIN_START:

CALL CLEAR_SCREEN

LEA DX,LOGIN_TITLE
CALL PRINT

LEA DX,USER1
CALL PRINT

LEA DX,USER2
CALL PRINT

LEA DX,USER3
CALL PRINT

LEA DX,CHOOSE
CALL PRINT

CALL READ_CHAR

CMP AL,'1'
JE LOGIN_CREW

CMP AL,'2'
JE LOGIN_ENGINEER

CMP AL,'3'
JE LOGIN_COMMANDER

JMP LOGIN_START

; ============================================================
; CREW LOGIN
; ============================================================

LOGIN_CREW:

MOV USER_LEVEL,1

LEA DX,PIN_MSG
CALL PRINT

CALL READ_PIN
CALL CHECK_CREW_PIN

CMP AL,1
JE LOGIN_OK

JMP LOGIN_FAILED

; ============================================================
; ENGINEER LOGIN
; ============================================================

LOGIN_ENGINEER:

MOV USER_LEVEL,2

LEA DX,PIN_MSG
CALL PRINT

CALL READ_PIN
CALL CHECK_ENGINEER_PIN

CMP AL,1
JE LOGIN_OK

JMP LOGIN_FAILED

; ============================================================
; COMMANDER LOGIN
; ============================================================

LOGIN_COMMANDER:

MOV USER_LEVEL,3

LEA DX,PIN_MSG
CALL PRINT

CALL READ_PIN
CALL CHECK_COMMANDER_PIN

CMP AL,1
JE LOGIN_OK

JMP LOGIN_FAILED

; ============================================================
; LOGIN SUCCESS
; ============================================================

LOGIN_OK:

MOV LOGIN_ATTEMPTS,0

MOV AL,2
CALL ADD_LOG

LEA DX,SUCCESS
CALL PRINT

CALL WAIT_KEY

RET

; ============================================================
; LOGIN FAILED
; ============================================================

LOGIN_FAILED:

INC LOGIN_ATTEMPTS

MOV AL,3
CALL ADD_LOG

MOV AL,2
CALL ADD_THREAT

CALL CLEAR_SCREEN

LEA DX,LOGIN_TITLE
CALL PRINT

LEA DX,WRONG
CALL PRINT

LEA DX,ATTEMPT_MSG
CALL PRINT

MOV AL,LOGIN_ATTEMPTS
CALL PRINT_NUM

CMP LOGIN_ATTEMPTS,3
JB LOGIN_TRY_AGAIN

CALL AUTH_LOCK

LOGIN_TRY_AGAIN:

CALL WAIT_KEY

JMP LOGIN_START

; ============================================================
; AUTHENTICATION LOCK
; ============================================================

AUTH_LOCK:

MOV AL,5
CALL ADD_LOG

CALL CLEAR_SCREEN

LEA DX,LOCK_TITLE
CALL PRINT

LEA DX,LOCK_MSG
CALL PRINT

LEA DX,LOCK_TITLE
CALL PRINT

LEA DX,LOCK_MSG2
CALL PRINT

LEA DX,COMMANDER_REQUIRED
CALL PRINT

CALL WAIT_KEY

AUTH_LOCK_LOOP:

CALL CLEAR_SCREEN

LEA DX,LOCK_TITLE
CALL PRINT

LEA DX,LOCK_MSG
CALL PRINT

LEA DX,COMMANDER_REQUIRED
CALL PRINT

LEA DX,OVERRIDE_PIN
CALL PRINT

CALL READ_PIN
CALL CHECK_COMMANDER_PIN

CMP AL,1
JE AUTH_UNLOCK

MOV AL,9
CALL ADD_LOG

LEA DX,OVERRIDE_BAD
CALL PRINT

CALL WAIT_KEY

JMP AUTH_LOCK_LOOP

AUTH_UNLOCK:

MOV LOGIN_ATTEMPTS,0
MOV USER_LEVEL,3

MOV AL,8
CALL ADD_LOG

LEA DX,OVERRIDE_OK
CALL PRINT

CALL WAIT_KEY

RET

; ============================================================
; CHECK CREW PIN = 1111
; ============================================================

CHECK_CREW_PIN:

MOV AL,PINBUF
CMP AL,'1'
JNE CREW_BAD

MOV AL,PINBUF+1
CMP AL,'1'
JNE CREW_BAD

MOV AL,PINBUF+2
CMP AL,'1'
JNE CREW_BAD

MOV AL,PINBUF+3
CMP AL,'1'
JNE CREW_BAD

MOV AL,1
RET

CREW_BAD:

MOV AL,0
RET

; ============================================================
; CHECK ENGINEER PIN = 2222
; ============================================================

CHECK_ENGINEER_PIN:

MOV AL,PINBUF
CMP AL,'2'
JNE ENGINEER_BAD

MOV AL,PINBUF+1
CMP AL,'2'
JNE ENGINEER_BAD

MOV AL,PINBUF+2
CMP AL,'2'
JNE ENGINEER_BAD

MOV AL,PINBUF+3
CMP AL,'2'
JNE ENGINEER_BAD

MOV AL,1
RET

ENGINEER_BAD:

MOV AL,0
RET

; ============================================================
; CHECK COMMANDER PIN = 3333
; ============================================================

CHECK_COMMANDER_PIN:

MOV AL,PINBUF
CMP AL,'3'
JNE COMMANDER_BAD

MOV AL,PINBUF+1
CMP AL,'3'
JNE COMMANDER_BAD

MOV AL,PINBUF+2
CMP AL,'3'
JNE COMMANDER_BAD

MOV AL,PINBUF+3
CMP AL,'3'
JNE COMMANDER_BAD

MOV AL,1
RET

COMMANDER_BAD:

MOV AL,0
RET

; ============================================================
; CREW MENU
; ============================================================

CREW_MENU:

CALL CLEAR_SCREEN

LEA DX,CREW_TITLE
CALL PRINT

LEA DX,CREW1
CALL PRINT

LEA DX,CREW2
CALL PRINT

LEA DX,CREW3
CALL PRINT

LEA DX,CREW4
CALL PRINT

LEA DX,CREW5
CALL PRINT

LEA DX,CHOOSE
CALL PRINT

CALL READ_CHAR

CMP AL,'1'
JE CREW_ENGINE

CMP AL,'2'
JE CREW_NAV

CMP AL,'3'
JE CREW_LIFE

CMP AL,'4'
JE CREW_STATUS

CMP AL,'5'
JE CREW_LOGOUT

JMP CREW_MENU

CREW_ENGINE:

CALL ACCESS_DENIED
JMP CREW_MENU

CREW_NAV:

CALL ACCESS_DENIED
JMP CREW_MENU

CREW_LIFE:

CALL LIFE_SUPPORT
JMP CREW_MENU

CREW_STATUS:

CALL SYSTEM_STATUS
JMP CREW_MENU

CREW_LOGOUT:

CALL LOGOUT
RET

; ============================================================
; ENGINEER MENU
; ============================================================

ENGINEER_MENU:

CALL CLEAR_SCREEN

LEA DX,ENG_TITLE
CALL PRINT

LEA DX,ENG1
CALL PRINT

LEA DX,ENG2
CALL PRINT

LEA DX,ENG3
CALL PRINT

LEA DX,ENG4
CALL PRINT

LEA DX,ENG5
CALL PRINT

LEA DX,ENG6
CALL PRINT

LEA DX,ENG7
CALL PRINT

LEA DX,CHOOSE
CALL PRINT

CALL READ_CHAR

CMP AL,'1'
JE ENG_ENGINE

CMP AL,'2'
JE ENG_NAV

CMP AL,'3'
JE ENG_LIFE

CMP AL,'4'
JE ENG_STATUS

CMP AL,'5'
JE ENG_LOG

CMP AL,'6'
JE ENG_COMM

CMP AL,'7'
JE ENG_LOGOUT

JMP ENGINEER_MENU

ENG_ENGINE:

CALL ENGINE
JMP ENGINEER_MENU

ENG_NAV:

CALL NAVIGATION
JMP ENGINEER_MENU

ENG_LIFE:

CALL LIFE_SUPPORT
JMP ENGINEER_MENU

ENG_STATUS:

CALL SYSTEM_STATUS
JMP ENGINEER_MENU

ENG_LOG:

CALL SECURITY_LOG
JMP ENGINEER_MENU

ENG_COMM:

CALL SECURE_COMM
JMP ENGINEER_MENU

ENG_LOGOUT:

CALL LOGOUT
RET

; ============================================================
; COMMANDER MENU
; ============================================================

COMMANDER_MENU:

CALL CLEAR_SCREEN

LEA DX,CMD_TITLE
CALL PRINT

LEA DX,CMD1
CALL PRINT

LEA DX,CMD2
CALL PRINT

LEA DX,CMD3
CALL PRINT

LEA DX,CMD4
CALL PRINT

LEA DX,CMD5
CALL PRINT

LEA DX,CMD6
CALL PRINT

LEA DX,CMD7
CALL PRINT

LEA DX,CMD8
CALL PRINT

LEA DX,CMD9
CALL PRINT

LEA DX,CHOOSE
CALL PRINT

CALL READ_CHAR

CMP AL,'1'
JE CMD_ENGINE

CMP AL,'2'
JE CMD_NAV

CMP AL,'3'
JE CMD_LIFE

CMP AL,'4'
JE CMD_STATUS

CMP AL,'5'
JE CMD_LOG

CMP AL,'6'
JE CMD_COMM

CMP AL,'7'
JE CMD_LOCK

CMP AL,'8'
JE CMD_LOGOUT

CMP AL,'9'
JE CMD_SHUTDOWN

JMP COMMANDER_MENU

CMD_ENGINE:

CALL ENGINE
JMP COMMANDER_MENU

CMD_NAV:

CALL NAVIGATION
JMP COMMANDER_MENU

CMD_LIFE:

CALL LIFE_SUPPORT
JMP COMMANDER_MENU

CMD_STATUS:

CALL SYSTEM_STATUS
JMP COMMANDER_MENU

CMD_LOG:

CALL SECURITY_LOG
JMP COMMANDER_MENU

CMD_COMM:

CALL SECURE_COMM
JMP COMMANDER_MENU

CMD_LOCK:

CALL MANUAL_LOCKDOWN
JMP COMMANDER_MENU

CMD_LOGOUT:

CALL LOGOUT
RET

CMD_SHUTDOWN:

CALL SHUTDOWN
RET

; ============================================================
; ACCESS DENIED
; ============================================================

ACCESS_DENIED:

CALL CLEAR_SCREEN

LEA DX,ACCESS_TITLE
CALL PRINT

LEA DX,ACCESS_MSG
CALL PRINT

LEA DX,UNAUTHORIZED_MSG
CALL PRINT

MOV AL,4
CALL ADD_LOG

MOV AL,3
CALL ADD_THREAT

CALL WAIT_KEY

RET

; ============================================================
; ENGINE
; ============================================================

ENGINE:

CALL CLEAR_SCREEN

LEA DX,ENGINE_TITLE
CALL PRINT

CMP ENGINE_STATE,1
JNE ENGINE_STANDBY

LEA DX,ENGINE_ON
CALL PRINT

JMP ENGINE_OPTIONS

ENGINE_STANDBY:

LEA DX,ENGINE_OFF
CALL PRINT

ENGINE_OPTIONS:

LEA DX,ENGINE1
CALL PRINT

LEA DX,ENGINE2
CALL PRINT

LEA DX,ENGINE3
CALL PRINT

LEA DX,CHOOSE
CALL PRINT

CALL READ_CHAR

CMP AL,'1'
JE ENGINE_START

CMP AL,'2'
JE ENGINE_STOP

CMP AL,'3'
JE ENGINE_BACK

JMP ENGINE_OPTIONS

ENGINE_START:

MOV ENGINE_STATE,1

LEA DX,ENGINE_STARTED
CALL PRINT

CALL WAIT_KEY

JMP ENGINE

ENGINE_STOP:

MOV ENGINE_STATE,0

LEA DX,ENGINE_STOPPED
CALL PRINT

CALL WAIT_KEY

JMP ENGINE

ENGINE_BACK:

RET

; ============================================================
; NAVIGATION
; ============================================================

NAVIGATION:

CALL CLEAR_SCREEN

LEA DX,NAV_TITLE
CALL PRINT

LEA DX,NAV1
CALL PRINT

LEA DX,NAV2
CALL PRINT

LEA DX,NAV3
CALL PRINT

CALL WAIT_KEY

RET

; ============================================================
; LIFE SUPPORT
; ============================================================

LIFE_SUPPORT:

CALL CLEAR_SCREEN

LEA DX,LIFE_TITLE
CALL PRINT

LEA DX,OXYGEN
CALL PRINT

LEA DX,TEMP
CALL PRINT

LEA DX,PRESSURE
CALL PRINT

CALL WAIT_KEY

RET

; ============================================================
; SYSTEM STATUS
; ============================================================

SYSTEM_STATUS:

CALL CLEAR_SCREEN

LEA DX,STATUS_TITLE
CALL PRINT

LEA DX,STAT_ENGINE
CALL PRINT

CMP ENGINE_STATE,1
JNE STATUS_ENGINE_OFF

LEA DX,STAT_ENGINE_ON
CALL PRINT

JMP STATUS_NEXT

STATUS_ENGINE_OFF:

LEA DX,STAT_ENGINE_OFF
CALL PRINT

STATUS_NEXT:

LEA DX,STAT_NAV
CALL PRINT

LEA DX,STAT_LIFE
CALL PRINT

LEA DX,STAT_COMM
CALL PRINT

LEA DX,STAT_SECURITY
CALL PRINT

LEA DX,STAT_CLEARANCE
CALL PRINT

CMP USER_LEVEL,1
JE STATUS_CREW

CMP USER_LEVEL,2
JE STATUS_ENGINEER

LEA DX,COMMANDER_TEXT
CALL PRINT

JMP STATUS_SCORE

STATUS_CREW:

LEA DX,CREW_TEXT
CALL PRINT

JMP STATUS_SCORE

STATUS_ENGINEER:

LEA DX,ENGINEER_TEXT
CALL PRINT

STATUS_SCORE:

LEA DX,STAT_SCORE
CALL PRINT

MOV AL,THREAT_SCORE
CALL PRINT_NUM

LEA DX,STAT_LEVEL
CALL PRINT

CALL DISPLAY_THREAT

CALL WAIT_KEY

RET

; ============================================================
; DISPLAY THREAT LEVEL
; ============================================================

DISPLAY_THREAT:

CMP THREAT_SCORE,10
JAE DISPLAY_CRITICAL

CMP THREAT_SCORE,7
JAE DISPLAY_HIGH

CMP THREAT_SCORE,4
JAE DISPLAY_MEDIUM

LEA DX,LOW_TEXT
CALL PRINT
RET

DISPLAY_MEDIUM:

LEA DX,MEDIUM_TEXT
CALL PRINT
RET

DISPLAY_HIGH:

LEA DX,HIGH_TEXT
CALL PRINT
RET

DISPLAY_CRITICAL:

LEA DX,CRITICAL_TEXT
CALL PRINT
RET

; ============================================================
; ADD THREAT
; AL = POINTS
; ============================================================

ADD_THREAT:

ADD THREAT_SCORE,AL

CMP LOCKDOWN_FLAG,1
JE THREAT_SKIP_UPDATE

CALL UPDATE_THREAT

THREAT_SKIP_UPDATE:

RET

; ============================================================
; UPDATE THREAT
; ============================================================

UPDATE_THREAT:

CMP THREAT_SCORE,7
JB THREAT_DONE

CMP THREAT_STAGE,1
JAE CHECK_CRITICAL

MOV THREAT_STAGE,1

MOV AL,6
CALL ADD_LOG

CHECK_CRITICAL:

CMP THREAT_SCORE,10
JB THREAT_DONE

CMP THREAT_STAGE,2
JAE THREAT_DONE

MOV THREAT_STAGE,2
MOV LOCKDOWN_FLAG,1

MOV AL,7
CALL ADD_LOG

CALL LOCKDOWN

THREAT_DONE:

RET

; ============================================================
; MANUAL LOCKDOWN
; ============================================================

MANUAL_LOCKDOWN:

MOV THREAT_SCORE,10
MOV THREAT_STAGE,2
MOV LOCKDOWN_FLAG,1

MOV AL,7
CALL ADD_LOG

CALL LOCKDOWN

RET

; ============================================================
; LOCKDOWN
; ============================================================

LOCKDOWN:

CALL CLEAR_SCREEN

LEA DX,LOCKDOWN_TITLE
CALL PRINT

LEA DX,LOCKDOWN_TITLE2
CALL PRINT

LEA DX,LOCKDOWN_TITLE3
CALL PRINT

LEA DX,LOCK_ENGINE
CALL PRINT

LEA DX,LOCK_NAV
CALL PRINT

LEA DX,LOCK_COMM
CALL PRINT

LEA DX,LOCK_LIFE
CALL PRINT

CALL WAIT_KEY

LOCKDOWN_WAIT:

CALL CLEAR_SCREEN

LEA DX,LOCKDOWN_TITLE
CALL PRINT

LEA DX,LOCKDOWN_TITLE2
CALL PRINT

LEA DX,LOCK_ENGINE
CALL PRINT

LEA DX,LOCK_NAV
CALL PRINT

LEA DX,LOCK_COMM
CALL PRINT

LEA DX,LOCK_LIFE
CALL PRINT

LEA DX,LOCK_OVERRIDE
CALL PRINT

LEA DX,OVERRIDE_PIN
CALL PRINT

CALL READ_PIN
CALL CHECK_COMMANDER_PIN

CMP AL,1
JE LOCKDOWN_SUCCESS

MOV AL,9
CALL ADD_LOG

MOV AL,5
ADD THREAT_SCORE,AL

LEA DX,OVERRIDE_BAD
CALL PRINT

CALL WAIT_KEY

JMP LOCKDOWN_WAIT

LOCKDOWN_SUCCESS:

MOV LOCKDOWN_FLAG,0
MOV THREAT_SCORE,0
MOV THREAT_STAGE,0
MOV USER_LEVEL,3

MOV AL,8
CALL ADD_LOG

LEA DX,OVERRIDE_OK
CALL PRINT

CALL WAIT_KEY

RET

; ============================================================
; SECURITY LOG
; ============================================================

SECURITY_LOG:

CALL CLEAR_SCREEN

LEA DX,LOG_TITLE
CALL PRINT

LEA DX,LOG_LINE
CALL PRINT

CMP LOG_COUNT,0
JE LOG_EMPTY

MOV BX,0

LOG_LOOP:

CMP BL,LOG_COUNT
JAE LOG_DONE

MOV AL,LOG_BUFFER[BX]
CALL PRINT_EVENT

INC BL

JMP LOG_LOOP

LOG_EMPTY:

LEA DX,CRLF
CALL PRINT

LOG_DONE:

CALL WAIT_KEY

RET

; ============================================================
; ADD LOG
; AL = EVENT NUMBER
; ============================================================

ADD_LOG:

PUSH AX
PUSH BX

MOV BL,LOG_COUNT
MOV BH,0

CMP BL,20
JAE LOG_FULL

MOV LOG_BUFFER[BX],AL
INC LOG_COUNT

LOG_FULL:

POP BX
POP AX

RET

; ============================================================
; PRINT EVENT
; ============================================================

PRINT_EVENT:

CMP AL,1
JE EVENT1

CMP AL,2
JE EVENT2

CMP AL,3
JE EVENT3

CMP AL,4
JE EVENT4

CMP AL,5
JE EVENT5

CMP AL,6
JE EVENT6

CMP AL,7
JE EVENT7

CMP AL,8
JE EVENT8

CMP AL,9
JE EVENT9

CMP AL,10
JE EVENT10

CMP AL,11
JE EVENT11

RET

EVENT1:

LEA DX,LOG1
CALL PRINT
RET

EVENT2:

LEA DX,LOG2
CALL PRINT
RET

EVENT3:

LEA DX,LOG3
CALL PRINT
RET

EVENT4:

LEA DX,LOG4
CALL PRINT
RET

EVENT5:

LEA DX,LOG5
CALL PRINT
RET

EVENT6:

LEA DX,LOG6
CALL PRINT
RET

EVENT7:

LEA DX,LOG7
CALL PRINT
RET

EVENT8:

LEA DX,LOG8
CALL PRINT
RET

EVENT9:

LEA DX,LOG9
CALL PRINT
RET

EVENT10:

LEA DX,LOG10
CALL PRINT
RET

EVENT11:

LEA DX,LOG11
CALL PRINT
RET

; ============================================================
; SECURE COMMUNICATION - XOR
; ============================================================

SECURE_COMM:

CALL CLEAR_SCREEN

LEA DX,COMM_TITLE
CALL PRINT

LEA DX,COMM_ORIGINAL
CALL PRINT

LEA DX,COMM_KEY
CALL PRINT

LEA SI,COMM_MESSAGE
LEA DI,COMM_BUFFER

MOV CX,13

COPY_MESSAGE:

MOV AL,[SI]
MOV [DI],AL

INC SI
INC DI

LOOP COPY_MESSAGE

LEA SI,COMM_BUFFER
MOV CX,13

ENCRYPT_MESSAGE:

MOV AL,[SI]
XOR AL,5AH
MOV [SI],AL

INC SI

LOOP ENCRYPT_MESSAGE

LEA DX,COMM_ENCRYPTED
CALL PRINT

LEA SI,COMM_BUFFER
MOV CX,13

DISPLAY_ENCRYPTED:

MOV AL,[SI]
CALL PRINT_HEX

MOV DL,' '
MOV AH,02H
INT 21H

INC SI

LOOP DISPLAY_ENCRYPTED

LEA SI,COMM_BUFFER
MOV CX,13

DECRYPT_MESSAGE:

MOV AL,[SI]
XOR AL,5AH
MOV [SI],AL

INC SI

LOOP DECRYPT_MESSAGE

LEA DX,COMM_DECRYPTED
CALL PRINT

LEA SI,COMM_BUFFER
MOV CX,13

DISPLAY_DECRYPTED:

MOV DL,[SI]
MOV AH,02H
INT 21H

INC SI

LOOP DISPLAY_DECRYPTED

LEA DX,COMM_STATUS
CALL PRINT

MOV AL,11
CALL ADD_LOG

CALL WAIT_KEY

RET

; ============================================================
; PRINT HEX
; ============================================================

PRINT_HEX:

PUSH AX
PUSH BX
PUSH CX

MOV BL,AL

MOV AL,BL
AND AL,0F0H

MOV CL,4
SHR AL,CL

CALL PRINT_HEX_DIGIT

MOV AL,BL
AND AL,0FH

CALL PRINT_HEX_DIGIT

POP CX
POP BX
POP AX

RET

; ============================================================
; PRINT HEX DIGIT
; ============================================================

PRINT_HEX_DIGIT:

CMP AL,9
JBE HEX_NUMBER

ADD AL,7

HEX_NUMBER:

ADD AL,'0'

MOV DL,AL
MOV AH,02H
INT 21H

RET

; ============================================================
; LOGOUT
; ============================================================

LOGOUT:

CALL CLEAR_SCREEN

LEA DX,GOODBYE
CALL PRINT

MOV AL,10
CALL ADD_LOG

MOV USER_LEVEL,0
MOV LOGIN_ATTEMPTS,0

CALL WAIT_KEY

RET

; ============================================================
; SHUTDOWN
; ============================================================

SHUTDOWN:

CALL CLEAR_SCREEN

LEA DX,TITLE1
CALL PRINT

LEA DX,SHUTDOWN_MSG
CALL PRINT

CALL WAIT_KEY

MOV AH,4CH
MOV AL,00H
INT 21H

; ============================================================
; READ PIN
; ============================================================

READ_PIN:

LEA SI,PINBUF
MOV CX,4

PIN_LOOP:

MOV AH,08H
INT 21H

MOV [SI],AL
INC SI

MOV DL,'*'
MOV AH,02H
INT 21H

LOOP PIN_LOOP

LEA DX,CRLF
CALL PRINT

RET

; ============================================================
; READ CHARACTER
; ============================================================

READ_CHAR:

MOV AH,01H
INT 21H

RET

; ============================================================
; WAIT KEY
; ============================================================

WAIT_KEY:

MOV AH,01H
INT 21H

RET

; ============================================================
; PRINT STRING
; ============================================================

PRINT:

MOV AH,09H
INT 21H

RET

; ============================================================
; PRINT NUMBER
; AL = 0-255
; ============================================================

PRINT_NUM:

PUSH AX
PUSH BX
PUSH CX
PUSH DX

XOR AH,AH

MOV BX,10
XOR CX,CX

NUMBER_DIVIDE:

XOR DX,DX
DIV BX

PUSH DX
INC CX

CMP AX,0
JNE NUMBER_DIVIDE

NUMBER_PRINT:

POP DX

ADD DL,'0'

MOV AH,02H
INT 21H

LOOP NUMBER_PRINT

POP DX
POP CX
POP BX
POP AX

RET

; ============================================================
; CLEAR SCREEN
; ============================================================

CLEAR_SCREEN:

MOV AX,0600H
MOV BH,07H
MOV CX,0000H
MOV DX,184FH

INT 10H

MOV AH,02H
MOV BH,00H
MOV DH,00H
MOV DL,00H

INT 10H

RET

; ============================================================
; END
; ============================================================

END ENTRY