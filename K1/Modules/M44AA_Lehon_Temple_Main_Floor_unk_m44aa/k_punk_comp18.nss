#include "k_inc_utility"

void main() {
	SetGlobalBoolean("UNK_PTO", 1);
	UT_SetPlotBooleanFlag(GetObjectByTag("TempleComp2", 0), 9, 1);
	AssignCommand(GetObjectByTag("TempleComp2", 0), ActionPlayAnimation(201, 1.0, 0.0));
	AssignCommand(GetObjectByTag("TempleComp2", 0), UT_OverloadConduit("TempleComp2", 10.0, 1));
}
