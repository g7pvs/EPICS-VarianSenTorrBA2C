#!../../bin/linux-x86_64/senTorr

#- SPDX-FileCopyrightText: 2003 Argonne National Laboratory
#-
#- SPDX-License-Identifier: EPICS

#- You may have to change senTorr to something else
#- everywhere it appears in this file

< envPaths
epicsEnvSet "STREAM_PROTOCOL_PATH" "$(TOP)/db"

epicsEnvSet "P" "$(P=senTorr)"
epicsEnvSet "R" "$(R=Test)"
epicsEnvSet "TTY" "$(TTY=/dev/ttyUSB0)"

cd "${TOP}"
## Register all support components
dbLoadDatabase "dbd/senTorr.dbd"
senTorr_registerRecordDeviceDriver pdbbase

#drvAsynSerialPortConfigure("L0","$(TTY)",0,0,0)

drvAsynSerialPortConfigure("VARIAN1", "/dev/ttyUSB0", 100, 0, 0)
asynSetOption("VARIAN1", 0, "baud", "9600")
asynSetOption("VARIAN1", 0, "parity", "none")
asynSetOption("VARIAN1", 0, "bits", "8")
asynSetOption("VARIAN1", 0, "stop", "1")

#used for debugging
#asynSetTraceIOMask("VARIAN1", -1, 0x2)
#asynSetTraceMask("VARIAN1", -1, 0x9)

## Load record instances
#dbLoadRecords("db/senTorr.db","user=trev", "P=$(P),R=$(R),PORT=L0,A=0")
dbLoadRecords("db/devsenTorr.db", "P=$(P),R=$(R),PORT=VARIAN1,A=0")
#dbLoadRecords("db/example_senTorr.db")

cd "${TOP}/iocBoot/${IOC}"
iocInit

## Start any sequence programs
#seq sncxxx,"user=trev"
