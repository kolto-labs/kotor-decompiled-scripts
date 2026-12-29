#include "k_inc_utility"

void main() {
	object oTar02_wpdrunk3 = GetObjectByTag("tar02_wpnpcext", 0);
	object oDrunk023 = GetObjectByTag("drunk021", 0);
	oTar02_wpdrunk3 = GetObjectByTag("tar02_wpdrunk1", 0);
	SignalEvent(oDrunk023, EventUserDefined(4000));
	AssignCommand(oDrunk023, UT_PlotMoveObject(oTar02_wpdrunk3, 0));
	oDrunk023 = GetObjectByTag("drunk022", 0);
	oTar02_wpdrunk3 = GetObjectByTag("tar02_wpdrunk2", 0);
	SignalEvent(oDrunk023, EventUserDefined(4000));
	DelayCommand(1.0, AssignCommand(GetObjectByTag("drunk022", 0), UT_PlotMoveObject(oTar02_wpdrunk3, 0)));
	oDrunk023 = GetObjectByTag("drunk023", 0);
	oTar02_wpdrunk3 = GetObjectByTag("tar02_wpdrunk3", 0);
	SignalEvent(oDrunk023, EventUserDefined(4000));
	DelayCommand(2.0, AssignCommand(GetObjectByTag("drunk023", 0), UT_PlotMoveObject(oTar02_wpdrunk3, 0)));
}
