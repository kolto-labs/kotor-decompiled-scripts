#include "k_inc_utility"

void main() {
	SetGlobalBoolean("UNK_SCO", 1);
	UT_SetPlotBooleanFlag(GetObjectByTag("TempleComp1", 0), 9, 1);
	AssignCommand(GetObjectByTag("TempleComp1", 0), ActionPlayAnimation(201, 1.0, 0.0));
	AssignCommand(GetObjectByTag("TempleComp1", 0), UT_OverloadConduit("TempleComp1", 10.0, 1));
}
