#include "k_inc_tar"

void main() {
	object oExitWaypoint = GetObjectByTag("tar02_wpnpcext", 0);
	object oDrunk = GetObjectByTag("drunk021", 0);
	oExitWaypoint = GetObjectByTag("tar02_wpdrunk1", 0);
	SignalEvent(oDrunk, EventUserDefined(4000));
	AssignCommand(oDrunk, TAR_PlotMoveObject(oExitWaypoint, 0));
	oDrunk = GetObjectByTag("drunk022", 0);
	oExitWaypoint = GetObjectByTag("tar02_wpdrunk2", 0);
	SignalEvent(oDrunk, EventUserDefined(4000));
	DelayCommand(1.0, AssignCommand(GetObjectByTag("drunk022", 0), TAR_PlotMoveObject(oExitWaypoint, 0)));
	oDrunk = GetObjectByTag("drunk023", 0);
	oExitWaypoint = GetObjectByTag("tar02_wpdrunk3", 0);
	SignalEvent(oDrunk, EventUserDefined(4000));
	DelayCommand(2.0, AssignCommand(GetObjectByTag("drunk023", 0), TAR_PlotMoveObject(oExitWaypoint, 0)));
}
