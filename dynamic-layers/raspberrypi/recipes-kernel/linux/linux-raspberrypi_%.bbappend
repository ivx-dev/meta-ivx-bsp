# TIPC for Theia's process-to-process transport (IVX-PLT-002 PLT-COM-01,
# test PLT-COM-T01); the AGL raspberrypi kernel leaves it unset.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI += "file://tipc.cfg"
