# SPDX-FileCopyrightText: 2003 Argonne National Laboratory
#
# SPDX-License-Identifier: EPICS

TOP=../..

include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE
#=============================

#=============================
# Build the IOC application

PROD_IOC = senTorr
# EdwardsNextTurbo.dbd will be created and installed
DBD += senTorr.dbd

# EdwardsNextTurbo.dbd will be made up from these files:
senTorr_DBD += base.dbd
senTorr_DBD += asyn.dbd
senTorr_DBD += stream.dbd
senTorr_DBD += drvAsynSerialPort.dbd
senTorr_DBD += calcSupport.dbd
senTorr_DBD += PVAServerRegister.dbd
senTorr_DBD += qsrv.dbd

# Include dbd files from all support applications:
#senTorr_DBD += xxx.dbd

# Add all the support libraries needed by this IOC
#senTorr_LIBS += xxx
senTorr_LIBS += qsrv
senTorr_LIBS += $(EPICS_BASE_PVA_CORE_LIBS)

# senTorr_registerRecordDeviceDriver.cpp derives from senTorr.dbd
senTorr_SRCS += senTorr_registerRecordDeviceDriver.cpp

# Build the main IOC entry point on workstation OSs.
senTorr_SRCS_DEFAULT += senTorrMain.cpp
senTorr_SRCS_vxWorks += -nil-

# Add support from base/src/vxWorks if needed
#senTorr_OBJS_vxWorks += $(EPICS_BASE_BIN)/vxComLibrary

# Finally link to the EPICS Base libraries
senTorr_LIBS += $(EPICS_BASE_IOC_LIBS)
senTorr_LIBS += stream asyn calc

#===========================

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE

